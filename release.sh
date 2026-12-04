#!/bin/bash
# Сборка, подпись и публикация новой версии IRON в ветку dist.
# Использование: ./release.sh   (версия берётся из APP_VERSION в www/app.js)
set -e
cd "$(dirname "$0")"
# пароль ключа хранится только локально в .signing.env (в git не попадает)
source ./.signing.env
VER=$(grep -oP "const APP_VERSION = '\K[^']+" www/app.js)
rm -rf apk-src/assets/www && cp -r www apk-src/assets/www
java -jar ~/tools/apktool.jar b apk-src -o /tmp/IRON-u.apk
rm -rf /tmp/sig && java -jar ~/tools/signer.jar -a /tmp/IRON-u.apk -o /tmp/sig --ks iron.keystore --ksAlias iron --ksPass "$KS_PASS" --ksKeyPass "$KS_PASS"
APK=$(ls /tmp/sig/*.apk)
D=$(mktemp -d); cp "$APK" "$D/IRON-$VER.apk"; cp "$APK" "$D/IRON.apk"  # старые ссылки из закэшированных уведомлений тоже ведут на свежую версию
NOTES=$(node -e "
const s=require('fs').readFileSync('www/app.js','utf8');const m=s.match(/const CHANGELOG = (\{[\s\S]*?\n\});/);
const C=eval('('+m[1]+')');process.stdout.write(JSON.stringify(C['$VER']||[]))")
SIZE=$(stat -c %s "$D/IRON-$VER.apk")
echo "{\"ver\":\"$VER\",\"notes\":$NOTES,\"url\":\"https://raw.githubusercontent.com/BaxmypkaVlad/iron-app/dist/IRON-$VER.apk\",\"size\":$SIZE}" > "$D/version.json"
cd "$D" && git init -q -b dist && git add -A && git -c user.name=Claude -c user.email=noreply@anthropic.com commit -qm "IRON $VER" \
  && git push -f https://github.com/BaxmypkaVlad/iron-app dist && cat version.json
cp IRON-$VER.apk /mnt/user-data/outputs/IRON-$VER.apk 2>/dev/null || true
