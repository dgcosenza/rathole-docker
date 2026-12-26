#!/usr/bin/env bash
# Smoke test for dgcosenza/rathole.
# Verifies rootless + read-only + cap_drop ALL execution (uid/gid 10001):
#   1. Default ENTRYPOINT/CMD (--help) under --network none --read-only --cap-drop ALL.
#   2. Non-root UID/GID 10001, WORKDIR /etc/rathole, rathole --version and -V matching
#      EXPECTED_VERSION, offline Noise X25519 keypair generation via rathole --genkey,
#      and bundled upstream Apache-2.0 LICENSE notice.
#   3. Live rathole --server startup on localhost with a minimal valid TOML config under
#      --network none --read-only --cap-drop ALL and Docker HEALTHCHECK passing.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/rathole:latest}}"
EXPECTED_VERSION="${EXPECTED_VERSION:-}"
NAME="${NAME:-rathole-smoke}"
TMPDIR_CFG="$(mktemp -d)"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
  rm -rf "$TMPDIR_CFG"
}
trap cleanup EXIT

echo "== 1. Verify default ENTRYPOINT/CMD under --network none --read-only --cap-drop ALL"
HELP_OUT="$(docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  "$IMAGE")"
grep -qF "rathole" <<< "$HELP_OUT"
grep -qF -- "--genkey" <<< "$HELP_OUT"
grep -qF -- "--server" <<< "$HELP_OUT"
grep -qF -- "--client" <<< "$HELP_OUT"

echo "== 2. Verify rootless UID/GID 10001, version, offline --genkey, and upstream LICENSE"
docker run --rm \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -e EXPECTED_VERSION="$EXPECTED_VERSION" \
  --entrypoint bash \
  "$IMAGE" -euxc '
    test "$(id -u)" = "10001"
    test "$(id -g)" = "10001"
    test "$(pwd)" = "/etc/rathole"

    SHORT_VER="$(rathole -V)"
    LONG_VER="$(rathole --version)"
    echo "$SHORT_VER"
    echo "$LONG_VER"
    if [ -n "${EXPECTED_VERSION}" ]; then
      printf "%s\n" "$SHORT_VER" | grep -qF "rathole ${EXPECTED_VERSION#v}"
      printf "%s\n" "$LONG_VER" | grep -qE "Build Version:[[:space:]]+${EXPECTED_VERSION#v}"
    else
      printf "%s\n" "$SHORT_VER" | grep -qE "rathole [0-9]+\.[0-9]+\.[0-9]+"
    fi

    KEY_OUT="$(rathole --genkey)"
    printf "%s\n" "$KEY_OUT" | grep -qF "Private Key:"
    printf "%s\n" "$KEY_OUT" | grep -qF "Public Key:"
    PRIV_KEY="$(printf "%s\n" "$KEY_OUT" | awk "/Private Key:/{getline; print; exit}")"
    PUB_KEY="$(printf "%s\n" "$KEY_OUT" | awk "/Public Key:/{getline; print; exit}")"
    printf "%s\n" "$PRIV_KEY" | grep -qE "^[A-Za-z0-9+/]{43}=$"
    printf "%s\n" "$PUB_KEY" | grep -qE "^[A-Za-z0-9+/]{43}=$"
    test "$PRIV_KEY" != "$PUB_KEY"

    test -r /usr/share/doc/rathole-notices/LICENSE
    grep -qF "Apache License" /usr/share/doc/rathole-notices/LICENSE
  '

echo "== 3. Verify rathole --server startup and Docker HEALTHCHECK under hardened flags"
cat > "${TMPDIR_CFG}/server.toml" <<'EOF'
[server]
bind_addr = "127.0.0.1:2333"
default_token = "smoke-test-token"

[server.services.smoke]
bind_addr = "127.0.0.1:5202"
EOF
chmod 0755 "$TMPDIR_CFG"
chmod 0644 "${TMPDIR_CFG}/server.toml"

docker run -d --name "$NAME" \
  --network none \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  -v "${TMPDIR_CFG}/server.toml:/etc/rathole/server.toml:ro" \
  "$IMAGE" --server /etc/rathole/server.toml >/dev/null

started=false
for _ in $(seq 1 15); do
  LOGS="$(docker logs "$NAME" 2>&1 || true)"
  if grep -qF "Listening at 127.0.0.1:2333" <<< "$LOGS"; then
    started=true
    break
  fi
  if [ "$(docker inspect -f '{{.State.Running}}' "$NAME")" != "true" ]; then
    docker logs "$NAME" >&2 || true
    exit 1
  fi
  sleep 1
done
if [ "$started" != "true" ]; then
  echo "ERROR: rathole --server did not report listening on 127.0.0.1:2333" >&2
  docker logs "$NAME" >&2 || true
  exit 1
fi

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME" >&2 || true; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker inspect -f '{{.State.Running}}' "$NAME")" = "true"
test "$(docker exec "$NAME" id -u)" = "10001"
test "$(docker exec "$NAME" id -g)" = "10001"
echo "Smoke test passed."
