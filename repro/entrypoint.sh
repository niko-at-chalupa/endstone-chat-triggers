#!/bin/sh
set -eu
. /opt/env/etc/endstone-env.sh

server=/server
workflows="$server/plugins/chat_triggers/workflows"
mkdir -p "$workflows"
cp /repro/workflows/*.yaml "$workflows/"

# A dummy token gets the plugin past its startup check. The Streamlabs
# connection fails and is logged, which does not matter for this repro.
export STREAMLABS_SOCKET_TOKEN=dummy

exec /opt/venv/bin/endstone --yes --no-interactive --server-folder "$server"
