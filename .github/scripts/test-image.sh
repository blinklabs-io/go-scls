#!/usr/bin/env bash
set -euo pipefail

docker run --rm --pull=never "$IMAGE_ID" version
for command in verify info ls get proof diff; do
  docker run --rm --pull=never "$IMAGE_ID" "${command}" --help
done
