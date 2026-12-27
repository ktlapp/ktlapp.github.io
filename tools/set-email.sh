#!/usr/bin/env bash
# 一次替換全站的聯絡信箱。
# 用法：tools/set-email.sh 新信箱
# 會自動找出網站目前使用的信箱（全站必須只有一個），換成新信箱，最後確認沒有殘留舊值。
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "用法：$0 新信箱" >&2
  exit 2
fi

new="$1"
email_re='[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}'

if ! printf '%s\n' "$new" | grep -Eqx "$email_re"; then
  echo "錯誤：「$new」不是有效的信箱格式。" >&2
  exit 2
fi

# 切到網站根目錄（本腳本在 tools/ 底下）
cd "$(dirname "$0")/.."

# 要處理的檔案：網站頁面與說明文件（不含 .git 與 tools/）
files=()
while IFS= read -r f; do files+=("$f"); done < <(
  find . -path ./.git -prune -o -path ./tools -prune -o \
    -type f \( -name '*.html' -o -name '*.md' -o -name '*.txt' -o -name '*.css' \) -print | sort
)

if [ ${#files[@]} -eq 0 ]; then
  echo "錯誤：找不到任何網站檔案。" >&2
  exit 1
fi

current=$(grep -Eoh "$email_re" "${files[@]}" | sort -u || true)
count=$(printf '%s' "$current" | grep -c . || true)

if [ "$count" -eq 0 ]; then
  echo "錯誤：網站裡找不到目前的信箱。" >&2
  exit 1
fi
if [ "$count" -gt 1 ]; then
  echo "錯誤：網站裡有不只一個信箱，請先手動統一：" >&2
  printf '  %s\n' $current >&2
  exit 1
fi

old="$current"
if [ "$old" = "$new" ]; then
  echo "信箱已經是 $new，不需要修改。"
  exit 0
fi

changed=0
for f in "${files[@]}"; do
  if grep -qF "$old" "$f"; then
    OLD="$old" NEW="$new" perl -pi -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$f"
    echo "已更新：${f#./}"
    changed=$((changed + 1))
  fi
done

# 確認沒有殘留舊值：全站找到的信箱只能剩下新信箱
after=$(grep -Eoh "$email_re" "${files[@]}" | sort -u || true)
if [ "$after" != "$new" ]; then
  echo "錯誤：替換後全站信箱不是只有 $new，請檢查：" >&2
  grep -EoH "$email_re" "${files[@]}" | awk -F: -v n="$new" '$NF != n' | sort -u >&2 || true
  exit 1
fi

echo "完成：$old → $new（共 $changed 個檔案），已確認沒有殘留舊信箱。"
