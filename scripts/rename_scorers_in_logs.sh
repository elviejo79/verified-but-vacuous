#!/bin/bash
# Rename two scorers in Inspect logs that were written before the scorers were renamed:
#   verified -> surface_a,  contracts_kept -> surface_b
# so that the analysis reads one set of names.
#
# Usage: scripts/rename_scorers_in_logs.sh <log.eval>...
#
# An .eval file is a zip archive of JSON files. Each JSON file is rewritten with jsonata-cli, and only where
# a scorer is named: the keys of `scores`, the `name` and `scorer` of the scorer lists, and the two transcript
# events of a scorer. Nothing else changes: the store of a sample also has keys named "verified" (the result
# of AutoProof for a round), and those stay.
# The archive is read with bsdtar, because Inspect compresses with zstd, which unzip does not read,
# and it is written again with zip (deflate), which Inspect also reads.
# A log that has no old name is left as it is. Needs jsonata-cli, bsdtar and zip.
set -o errexit -o nounset -o pipefail

# the two functions that every pattern uses: the new name of a scorer, and an object with its keys renamed
prelude='$n := function($s){ $s = "verified" ? "surface_a" : ($s = "contracts_kept" ? "surface_b" : $s) };
$r := function($o){ $merge([$each($o, function($v, $k){ { $n($k): $v } })]) };'

pattern_for() {
    case "$1" in
        header.json)
            echo '$ ~> |eval.scorers|{"name": $n(name)}| ~> |results.scores|{"name": $n(name), "scorer": $n(scorer)}|' ;;
        _journal/start.json)
            echo '$ ~> |eval.scorers|{"name": $n(name)}|' ;;
        summaries.json | _journal/summaries/*.json)
            echo '[$.($ ~> |$|($exists(scores) ? {"scores": $r(scores)} : {})|)]' ;;
        reductions.json)
            echo '[$.($ ~> |$|{"scorer": $n(scorer)}|)]' ;;
        samples/*.json)
            echo '$ ~> |$|($exists(scores) ? {"scores": $r(scores)} : {})|
                    ~> |events[event="span_begin" and type="scorer"]|{"name": $n(name)}|
                    ~> |events[event="score"]|{"scorer": $n(scorer)}|' ;;
        *)
            echo "" ;;
    esac
}

for log in "$@"; do
    work="$(mktemp --directory)"
    bsdtar --extract --file "$log" --directory "$work"
    if ! grep --recursive --quiet --extended-regexp '"(name|scorer)":[[:space:]]*"(verified|contracts_kept)"' "$work"; then
        echo "no old name: $log"
        rm --recursive "$work"
        continue
    fi
    # the members in the order of the archive, so that the new archive has the same order
    bsdtar --list --file "$log" > "$work.members"
    while read -r member; do
        pattern="$(pattern_for "$member")"
        if [ -z "$pattern" ]; then
            echo "rename_scorers_in_logs.sh: no pattern for $member in $log" >&2
            exit 1
        fi
        # $string writes JSON; without it jsonata-cli prints a JavaScript object
        jsonata-cli "($prelude ($pattern) ~> \$string)" --file "$work/$member" > "$work/$member.new"
        mv "$work/$member.new" "$work/$member"
    done < "$work.members"
    rm "$log"
    (cd "$work" && zip --quiet "$OLDPWD/$log" --names-stdin < "$work.members")
    rm --recursive "$work" "$work.members"
    echo "renamed: $log"
done
