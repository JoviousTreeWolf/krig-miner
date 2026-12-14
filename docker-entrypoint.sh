#!/bin/bash
set -euo pipefail

# Vast.ai provides the instance ID directly. VAST_CONTAINERLABEL is a fallback
# and includes a C. prefix, which is removed to get the same instance ID.
worker_id=${CONTAINER_ID:-}
if [[ -z "$worker_id" && -n "${VAST_CONTAINERLABEL:-}" ]]; then
    worker_id=${VAST_CONTAINERLABEL#C.}
fi

args=("$@")
if [[ -n "$worker_id" ]]; then
    for i in "${!args[@]}"; do
        case "${args[$i]}" in
            --user)
                if (( i + 1 < ${#args[@]} )); then
                    user_value=${args[$((i + 1))]}
                    wallet=${user_value%/*}
                    if [[ "$wallet" == "$user_value" ]]; then
                        wallet=$user_value
                    fi
                    args[$((i + 1))]="$wallet/$worker_id"
                fi
                ;;
            --user=*)
                user_value=${args[$i]#--user=}
                wallet=${user_value%/*}
                if [[ "$wallet" == "$user_value" ]]; then
                    wallet=$user_value
                fi
                args[$i]="--user=$wallet/$worker_id"
                ;;
        esac
    done
fi

exec /opt/krig-miner/krig-miner "${args[@]}"
