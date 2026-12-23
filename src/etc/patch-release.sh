#!/bin/bash

# Resolve one published patch release for both the build and scheduled check.
patch_release() (
    set -o pipefail
    case "$1" in
        https://codeberg.org/*)
            local repo=${1#https://codeberg.org/}
            curl -fsSL --retry 3 --max-time 60 "https://codeberg.org/api/v1/repos/$repo/releases/latest" |
                jq -e 'select(.draft == false and .prerelease == false and .published_at != null)
                    | .assets |= map(select(.name | endswith(".mpp"))
                        | select((.browser_download_url // "") | startswith("https://")))'
            ;;
        *)
            gh api --paginate "repos/$1/releases?per_page=100" | jq -cs 'add // []' | select_patch_release
            ;;
    esac
)

# Also used by the scheduled checker with its cached release list.
select_patch_release() {
    jq -e '
        map(select(.draft == false and .published_at != null and .prerelease == false))
        | sort_by(.published_at, (.prerelease | not), .id) | last
        | select(. != null)
    '
}

# Only patch formats consumed by utils.sh; exclude development assets.
patch_assets() {
    jq -c '[.assets[]
        | select(.name | test("\\.(mpp|reseam)$"))
        | select(.name | contains("dev") | not)]'
}
