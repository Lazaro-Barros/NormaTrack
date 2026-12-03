#!/usr/bin/env bash
# Publica uma versão do NormaTrack como release do GitHub (task 022, RNF-07).
#
#   tool/release.sh [-n "notas da versão"] [-y]
#
# Lê a versão do pubspec.yaml (X.Y.Z+N), confere que é maior que a do último
# release, testa, gera o APK arm64 assinado e cria o release vX.Y.Z com o APK e
# o arquivo .sha256, mais o update.json que o app lê para saber da versão nova
# (github.com/<repo>/releases/latest/download/update.json). Veja
# docs/08-distribuicao.md.
set -euo pipefail

REPO="Lazaro-Barros/NormaTrack"
NOTES=""
ASSUME_YES=0

while getopts "n:yh" opt; do
  case "$opt" in
    n) NOTES="$OPTARG" ;;
    y) ASSUME_YES=1 ;;
    *) sed -n '2,8p' "$0"; exit 1 ;;
  esac
done

cd "$(dirname "$0")/.."
die() { echo "Erro: $*" >&2; exit 1; }

command -v gh >/dev/null || die "gh não instalado (brew install gh)."
gh auth status >/dev/null 2>&1 || die "gh sem login (gh auth login)."
[ -f android/key.properties ] || die "falta android/key.properties (docs/08-distribuicao.md)."

# Versão do pubspec: version: X.Y.Z+N
line=$(grep -E '^version:' pubspec.yaml | head -1)
full=${line#version:}; full=${full//[[:space:]]/}
name=${full%%+*}
code=${full#*+}
[[ "$name" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || die "versão inválida no pubspec.yaml: '$full' (use X.Y.Z+N)."
[[ "$full" == *+* && "$code" =~ ^[0-9]+$ ]] || die "faltou o +N (versionCode) no pubspec.yaml."
tag="v$name"

# Git: main, limpa e publicada.
[ "$(git rev-parse --abbrev-ref HEAD)" = "main" ] || die "rode na main."
# Só o que entra no APK precisa estar comitado (docs de outras tasks não).
[ -z "$(git status --porcelain --untracked-files=no -- lib android test pubspec.yaml pubspec.lock analysis_options.yaml)" ] || die "há alterações não comitadas no código."
git fetch -q origin main
[ "$(git rev-parse HEAD)" = "$(git rev-parse origin/main)" ] || die "faça git push origin main antes."

# A versão precisa subir em relação ao último release.
prev_tag=$(gh release view --repo "$REPO" --json tagName --jq .tagName 2>/dev/null || true)
if [ -n "$prev_tag" ]; then
  prev=${prev_tag#v}
  [ "$prev" != "$name" ] || die "o release $tag já existe; suba a versão no pubspec.yaml."
  newest=$(printf '%s\n%s\n' "$prev" "$name" | sort -V | tail -1)
  [ "$newest" = "$name" ] || die "$name é menor que o último release ($prev)."
  prev_code=$(git show "$prev_tag:pubspec.yaml" 2>/dev/null | grep -E '^version:' | head -1 | sed 's/.*+//' | tr -d '[:space:]' || true)
  if [[ "$prev_code" =~ ^[0-9]+$ ]] && [ "$code" -le "$prev_code" ]; then
    die "o +N (versionCode) precisa ser maior que o do release anterior ($prev_code)."
  fi
fi

echo "==> Conferindo código (format, analyze, test)"
dart format --set-exit-if-changed . >/dev/null || die "rode dart format ."
flutter analyze
flutter test

echo "==> Gerando o APK $name ($code)"
flutter build apk --release --target-platform android-arm64 --split-per-abi
# O ota_update trava ao instalar sem o FileProvider no manifest do APK.
aapt2=$(ls -d "${ANDROID_HOME:-${ANDROID_SDK_ROOT:-$HOME/Library/Android/sdk}}"/build-tools/*/aapt2 2>/dev/null | sort -V | tail -1 || true)
if [ -n "$aapt2" ]; then
  manifest=$("$aapt2" dump xmltree build/app/outputs/flutter-apk/app-arm64-v8a-release.apk --file AndroidManifest.xml)
  grep -q "ota_update_provider" <<<"$manifest" \
    || die "o APK não tem o FileProvider do ota_update (AndroidManifest.xml)."
fi
out="build/release"
rm -rf "$out"; mkdir -p "$out"
apk="$out/NormaTrack-$name.apk"
cp build/app/outputs/flutter-apk/app-arm64-v8a-release.apk "$apk"
(cd "$out" && shasum -a 256 "NormaTrack-$name.apk" | cut -d' ' -f1 > "NormaTrack-$name.apk.sha256")
size=$(wc -c < "$apk" | tr -d '[:space:]')
printf '{"version": "%s", "apk": "%s", "size": %s, "sha256": "%s"}\n' \
  "$name" "NormaTrack-$name.apk" "$size" "$(cat "$apk.sha256")" > "$out/update.json"

echo "    $(du -h "$apk" | cut -f1)  sha256 $(cat "$apk.sha256")"
[ -n "$NOTES" ] || NOTES="NormaTrack $name"

if [ "$ASSUME_YES" -ne 1 ]; then
  read -r -p "Publicar o release $tag em $REPO? [s/N] " answer
  [[ "$answer" =~ ^[sS]$ ]] || die "cancelado."
fi

gh release create "$tag" "$apk" "$apk.sha256" "$out/update.json" \
  --repo "$REPO" --target main --title "NormaTrack $name" --notes "$NOTES"
# O app só enxerga a versão se o link do update.json chegar a ela.
latest_json=$(curl -fsSL "https://github.com/$REPO/releases/latest/download/update.json" || true)
grep -q "\"version\": \"$name\"" <<<"$latest_json" \
  || die "o release saiu, mas releases/latest/download/update.json não aponta para $name."
echo "==> Publicado: https://github.com/$REPO/releases/tag/$tag"
