#!/bin/sh
set -eu

# Vast.ai provides the instance ID directly. VAST_CONTAINERLABEL is a fallback
# and includes a C. prefix, which is removed to get the same numeric ID.
worker_id=${CONTAINER_ID:-}
if [ -z "$worker_id" ] && [ -n "${VAST_CONTAINERLABEL:-}" ]; then
    worker_id=${VAST_CONTAINERLABEL#C.}
fi

if [ -n "$worker_id" ]; then
    set -- "$@"
    while [ "$#" -gt 0 ]; do
        case "$1" in
            --user)
                if [ "$#" -ge 2 ]; then
                    shift
                    user_value=$1
                    case "$user_value" in
                        */*) wallet=${user_value%/*} ;;
                        *) wallet=$user_value ;;
                    esac
                    set -- "${@:1}"
                    # Rebuild arguments below using a temporary positional list.
                    break
                fi
                ;;
            --user=*)
                user_value=${1#--user=}
                case "$user_value" in
                    */*) wallet=${user_value%/*} ;;
                    *) wallet=$user_value ;;
                esac
                break
                ;;
        esac
        shift
    done
fi

exec /opt/krig-miner/krig-miner "$@"
