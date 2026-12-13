# The launcher passes this script to Bash inside a newly created Debian VM.
set -eu
[ -f /etc/debian_version ] && [ "$(id -u)" = 0 ] || exit 1
mkdir -p /work
cd /work
apt-get update
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    git ca-certificates curl openssh-client
npm install --global @openai/codex
codex --version

if [ -n "${1-}" ]; then
    git clone "https://github.com/$1" .
else
    git init -b main
    cat > .gitignore <<'IGNORE'
.env
.env.*
!.env.example
*.pem
*.key
node_modules/
.venv/
__pycache__/
IGNORE
    cat > AGENTS.md <<'RULES'
Work inside this VM. Install only what the project needs. Keep secrets out of Git.
Test the requested behavior and a realistic failure. Document the commands to run it.
Review the diff and report untested behavior. Get a second review for major changes.
Ask before pushing or deploying. Never use a personal signing key here.
RULES
fi
printf '\nProject in /work. Run "codex login --device-auth", then "codex".\n'
exec bash -i
