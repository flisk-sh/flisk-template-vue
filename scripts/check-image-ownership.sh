#!/bin/sh
set -eu

image=${1:?usage: check-image-ownership.sh IMAGE}
history=$(docker history --no-trunc --format '{{.CreatedBy}}' "$image")
if printf '%s\n' "$history" | grep -Eq '^(RUN[[:space:]]+)?(/bin/sh -c[[:space:]]+)?chown[[:space:]]+-R([[:space:]]|$)'; then
  echo "Image contains a recursive chown layer." >&2
  exit 1
fi

docker run --rm --network none --entrypoint sh "$image" -ec '
  uid=$(id -u)
  gid=$(id -g)
  test "$uid" -ne 0
  for folder in /work/app /work/app/node_modules; do
    test "$(stat -c %u:%g "$folder")" = "$uid:$gid"
    test -w "$folder"
  done
  printf "Runtime UID and app ownership: %s:%s\n" "$uid" "$gid"
'
