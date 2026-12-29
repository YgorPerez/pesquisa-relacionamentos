#!/usr/bin/env bash
# Builds the app's image from `.output`, checks it and writes the file the
# deploy loads on the VPS (#966). `deploy.yml` and `pr.yml` run it on GitHub
# Actions after `pnpm build`, so the VPS builds nothing:
#
#   bash frontend/scripts/image.sh <sha> <image.tar.gz>
#
# The check runs the image read back from that file, with the swap's
# restrictions (`deploy-plan.ts`) and an empty volume, until `/` answers.
# The repository is public, and so is this file: the image carries only the
# build and the two database scripts, never a variable or a secret.
set -euo pipefail

if [ $# != 2 ] || ! [[ $1 =~ ^[0-9a-f]{7,40}$ ]]; then
  echo "Usage: image.sh <sha> <image.tar.gz>" >&2
  exit 1
fi
IMAGE="temestudo-app:sha-$1"
FILE=$(realpath -m "$2")
CHECK="temestudo-app-check-$$"
cd "$(dirname "$0")/.."

CONTEXT=$(mktemp -d)
clean_up() {
  docker rm -f "$CHECK" >/dev/null 2>&1 || true
  docker volume rm "$CHECK" >/dev/null 2>&1 || true
  rm -rf "$CONTEXT"
}
trap clean_up EXIT

cp -R .output/. "$CONTEXT"
cp scripts/database-maintenance.ts src/platform/database.ts "$CONTEXT"
# Without provenance, the file holds one image and nothing beside it.
docker build --pull --platform linux/amd64 --provenance=false \
  -f Dockerfile -t "$IMAGE" "$CONTEXT"
docker save "$IMAGE" | gzip > "$FILE"
docker rmi "$IMAGE" >/dev/null
docker load -q -i "$FILE"

docker run -d --name "$CHECK" --init \
  --read-only --tmpfs /tmp --cap-drop ALL --security-opt no-new-privileges \
  -v "$CHECK:/data" -p 127.0.0.1::3000 "$IMAGE" >/dev/null
PORT=$(docker port "$CHECK" 3000/tcp | cut -d: -f2)
for _ in $(seq 1 30); do
  if curl -fs -o /dev/null -H 'Host: temestudo.cloud' -H 'X-Forwarded-Proto: https' "http://127.0.0.1:$PORT/"; then
    echo "$IMAGE answers on /. File: $(du -h "$FILE" | cut -f1)."
    exit 0
  fi
  sleep 1
done
echo "$IMAGE did not answer on /. Last logs:" >&2
docker logs --tail 50 "$CHECK" >&2
exit 1
