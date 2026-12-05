#!/bin/sh
# 시트의 최신 일정으로 인쇄용 PDF(haksaryeok-2027-1-2.pdf)를 다시 만든다. 저장소 폴더에서: sh tools/make_pdf.sh → git commit·push
cd "$(dirname "$0")/.." || exit 1
CH="/c/Program Files/Google/Chrome/Application/chrome.exe"
[ -f "$CH" ] || CH="/c/Program Files (x86)/Microsoft/Edge/Application/msedge.exe"
"$CH" --headless=new --disable-gpu --virtual-time-budget=20000 --no-pdf-header-footer \
  --print-to-pdf="$(cygpath -w "$PWD")\haksaryeok-2027-1-2.pdf" "file:///$(cygpath -m "$PWD")/print.html" 2>/dev/null
ls -la haksaryeok-2027-1-2.pdf
