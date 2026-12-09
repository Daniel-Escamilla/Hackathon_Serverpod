#!/usr/bin/env bash
# Builds the backend with the web app inside and publishes it on the Contabo VPS,
# at https://karmahome.144-91-68-150.sslip.io. With --apk it also builds the Android
# app against that server and serves it at https://karmahome.144-91-68-150.sslip.io/app.apk.
#
#   ./deploy.sh                         # what is on origin/develop
#   ./deploy.sh --apk                   # the same, plus the APK
#   ./deploy.sh fix/foo feat/bar        # develop with those branches merged in,
#                                       # to try them before their pull requests merge
#
# Builds from a clean checkout in a temporary folder, so uncommitted changes
# here are never published. The database and .env on the VPS are left as
# they are; migrations apply on boot.
set -euo pipefail

host=whoshuman-vps
remote_dir=/opt/karmahome
api_url=https://karmahome-api.144-91-68-150.sslip.io/
web_url=https://karmahome.144-91-68-150.sslip.io
# The Google web client of the KarmaHome project in volmer394's Google Cloud, not the team's.
google_client=374412836541-v98rokmi3vdaq380sncsoju3k1eimoff.apps.googleusercontent.com

apk=false
branches=()
for arg in "$@"; do
  case "$arg" in
    --apk) apk=true ;;
    -h|--help) sed -n 2,14p "$0"; exit 0 ;;
    *) branches+=("$arg") ;;
  esac
done

# The pinned toolchain when fvm has it, as everywhere else in the repo.
if [ -x "$HOME/fvm/versions/3.44.4/bin/flutter" ]; then
  export PATH="$HOME/fvm/versions/3.44.4/bin:$PATH"
fi

repo="$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
work="$(mktemp -d)"
cleanup() { git -C "$repo" worktree remove --force "$work" >/dev/null 2>&1 || rm -rf "$work"; }
trap cleanup EXIT

echo "==> Checkout de origin/develop${branches[*]:+ + ${branches[*]}}"
git -C "$repo" fetch -q origin
git -C "$repo" worktree add -q --detach "$work" origin/develop
for branch in "${branches[@]}"; do
  git -C "$work" -c user.name=deploy -c user.email=deploy@local \
    merge -q --no-edit "origin/$branch"
done
echo "    $(git -C "$work" log --oneline -1)"

cd "$work/hackathon_serverpod"
flutter pub get >/dev/null

echo "==> Web"
# Built in place and copied: Flutter's --output is broken on Windows.
(cd hackathon_serverpod_flutter &&
  MSYS_NO_PATHCONV=1 flutter build web --base-href / --dart-define=GOOGLE_WEB_CLIENT_ID="$google_client" >/dev/null)
rm -rf hackathon_serverpod_server/web/app
cp -r hackathon_serverpod_flutter/build/web hackathon_serverpod_server/web/app

if $apk; then
  echo "==> APK (contra $api_url)"
  (cd hackathon_serverpod_flutter &&
    flutter build apk --release --dart-define=SERVER_URL="$api_url" --dart-define=GOOGLE_WEB_CLIENT_ID="$google_client" >/dev/null)
  cp hackathon_serverpod_flutter/build/app/outputs/flutter-apk/app-release.apk \
    hackathon_serverpod_server/web/app/app.apk
fi

echo "==> Imagen Docker, construida en el VPS"
# Only what the Dockerfile copies goes over the wire, from the clean checkout,
# so no local secret or build cache is ever sent. No Docker needed here.
tar czf - pubspec.lock hackathon_serverpod_server |
  ssh "$host" 'docker build -q -f hackathon_serverpod_server/Dockerfile -t hackathon-serverpod:contabo -' >/dev/null

echo "==> Arrancando"
ssh "$host" "cd $remote_dir && docker compose up -d" 2>&1 | grep -v "Running$" || true

echo "==> Comprobando"
# Straight to the VPS, so a stale DNS cache on this network cannot fool it.
ip=144.91.68.150
pin=(--resolve "karmahome.144-91-68-150.sslip.io:443:$ip" --resolve "karmahome-api.144-91-68-150.sslip.io:443:$ip")
for _ in $(seq 1 30); do
  if [ "$(curl -s "${pin[@]}" -o /dev/null -w '%{http_code}' "$web_url/")" = 200 ] &&
     [ "$(curl -s "${pin[@]}" -o /dev/null -w '%{http_code}' "$api_url")" = 200 ]; then
    echo "Publicado: $web_url"
    $apk && echo "APK: $web_url/app.apk"
    exit 0
  fi
  sleep 2
done
echo "No responde tras 60 s. Logs: ssh $host 'docker logs --tail 50 karmahome-server-1'"
exit 1
