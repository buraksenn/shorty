#!/usr/bin/env bash
# Creates the self-signed code-signing identity Shorty is signed with, so the
# app keeps one signature across rebuilds and macOS keeps its Accessibility
# approval.
#
# Usage:
#   Packaging/make-signing-identity.sh                  # local builds: login keychain
#   Packaging/make-signing-identity.sh --github-secret  # releases: repo secrets
#
# Local mode is safe to rerun: it does nothing when the identity exists.
# --github-secret makes a fresh "Shorty Release Signing" identity and stores it
# as the SHORTY_SIGNING_P12 and SHORTY_SIGNING_P12_PASSWORD secrets of this
# repo (needs the gh CLI). Run it once: replacing the secret changes the
# release signature, and every user then has to approve Accessibility again.
set -euo pipefail

MODE=local
case "${1:-}" in
  "") ;;
  --github-secret) MODE=github ;;
  *)
    echo "Usage: $0 [--github-secret]" >&2
    exit 2
    ;;
esac

if [[ "${MODE}" == github ]]; then
  NAME="${SHORTY_SIGN_IDENTITY:-Shorty Release Signing}"
  PASSWORD="$(/usr/bin/openssl rand -hex 24)"
else
  NAME="${SHORTY_SIGN_IDENTITY:-Shorty Local Signing}"
  PASSWORD=shorty
  KEYCHAIN="${HOME}/Library/Keychains/login.keychain-db"
  if security find-identity "${KEYCHAIN}" | grep -Fq "\"${NAME}\""; then
    echo "Identity '${NAME}' already exists."
    exit 0
  fi
fi

WORK_DIR="$(mktemp -d)"
trap 'rm -rf "${WORK_DIR}"' EXIT

cat > "${WORK_DIR}/req.cnf" <<EOF
[req]
distinguished_name = dn
prompt = no
x509_extensions = ext
[dn]
CN = ${NAME}
[ext]
basicConstraints = critical, CA:false
keyUsage = critical, digitalSignature
extendedKeyUsage = critical, codeSigning
EOF

# The system LibreSSL writes a PKCS#12 that `security import` accepts; newer
# OpenSSL defaults to ciphers the keychain cannot read.
OPENSSL=/usr/bin/openssl
"${OPENSSL}" req -x509 -newkey rsa:2048 -nodes -days 3650 \
  -config "${WORK_DIR}/req.cnf" \
  -keyout "${WORK_DIR}/key.pem" -out "${WORK_DIR}/cert.pem" 2>/dev/null
"${OPENSSL}" pkcs12 -export -name "${NAME}" -passout "pass:${PASSWORD}" \
  -inkey "${WORK_DIR}/key.pem" -in "${WORK_DIR}/cert.pem" \
  -out "${WORK_DIR}/identity.p12"

if [[ "${MODE}" == github ]]; then
  base64 -i "${WORK_DIR}/identity.p12" | gh secret set SHORTY_SIGNING_P12
  printf '%s' "${PASSWORD}" | gh secret set SHORTY_SIGNING_P12_PASSWORD
  echo "Stored identity '${NAME}' in the SHORTY_SIGNING_P12 repo secrets."
  exit 0
fi

# -T lets codesign use the key without a keychain prompt on every build.
security import "${WORK_DIR}/identity.p12" -k "${KEYCHAIN}" -P "${PASSWORD}" \
  -T /usr/bin/codesign >/dev/null

echo "Created identity '${NAME}' in ${KEYCHAIN}."
