#!/bin/bash
# Kullanım: araclar/yayinla.sh "1.2" "Değişiklik notları"   (kaynak/assets/index.html düzenlendikten sonra)
set -e; cd "$(dirname "$0")/.."
B=$(grep -o 'APP_BUILD=[0-9]*' kaynak/assets/index.html | head -1 | cut -d= -f2)
NB=$((B+1)); sed -i "s/APP_BUILD=$B,APP_VNAME='[^']*'/APP_BUILD=$NB,APP_VNAME='$1'/" kaynak/assets/index.html
cp kaynak/assets/index.html index.html
H=$(sha256sum index.html | cut -d' ' -f1)
MN=$(python3 -c "import json;print(json.load(open('version.json')).get('minNative',3))")
python3 - "$NB" "$1" "$2" "$H" "$MN" <<'PY'
import json,sys
b,n,notes,h,mn=sys.argv[1:]
json.dump({"build":int(b),"name":n,"notes":notes,"sha256":h,"minNative":int(mn),"apk":"https://github.com/kmustafa433-alt/sifre-kaydedici/raw/main/apk/Sifre-Kaydedici.apk"},open('version.json','w'),ensure_ascii=False)
PY
echo "build $NB hazır"
