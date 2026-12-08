# Resolve this module relative to itself; no exported path is required.
GITAWAREPROMPT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
. "$GITAWAREPROMPT/colors.sh"
. "$GITAWAREPROMPT/prompt.sh"
