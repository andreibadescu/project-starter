# Runs once inside the new Debian VM.
set -eu
[ -f /etc/debian_version ] && [ "$(id -u)" = 0 ] || exit 1
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    git ca-certificates curl openssh-client
npm install --global @openai/codex
codex --version
if [ -n "${1-}" ]; then
    git clone "https://github.com/$1" /work
    echo 'Existing repo preserved. The optional workflow is in /opt/starter/template.'
else
    sh /opt/starter/start /work
fi
cd /work
printf '\nProject in /work. Run "codex login --device-auth", then "codex".\n'
exec bash -i
