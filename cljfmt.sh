#!/bin/bash
# Run cljfmt on all tracked Clojure files and the clj-kondo config.
# Only git-tracked files, so build caches (target/, .shadow-cljs/, node_modules/)
# are never scanned. .clj-kondo/imports/ are configs imported from libraries,
# which are kept as they are. tests.edn starts with a top-level #kaocha/v1 tag,
# which cljfmt would indent the whole map under.
#
# Usage: ./cljfmt.sh check|fix

set -euo pipefail

cd "$(dirname "$0")"

if [[ $# -ne 1 || ( $1 != check && $1 != fix ) ]]; then
    echo "Usage: $0 check|fix" >&2
    exit 1
fi

git ls-files -z '*.clj' '*.cljs' '*.cljc' '*.edn' ':!.clj-kondo/imports/' ':!tests.edn' | xargs -0 cljfmt "$1"
