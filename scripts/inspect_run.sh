#!/bin/bash
# One run with Inspect AI: each dataset in turn, with each contract rule in turn. Run from the repository root.
# The text of --help below lists the options and their defaults.
set -o errexit -o nounset

model=mockllm/model
datasets=maple-recursive-eiffel,buggy-java-jml-eiffel
contract_rules=stated,omitted
# a bug name that is not in a dataset is ignored there, so one list serves both datasets
tasks=maple_recursive_absolute_1,maple_recursive_max_3_1,maple_recursive_sum_n_1,absolute_1,bubble_sort_3,LCM_1
rounds=10
passes=1
concurrency=3
name=
extra_tags=
token_limit=
requests_per_minute=0
offer_report=true
check_dataset=no
image="$PWD/apptainer_imgs/eiffel.sif"

usage() {
    cat <<EOF
Usage: scripts/inspect_run.sh [options]

  --model MODEL        tested model
                       (default: $model, the mock model of Inspect: no key, no cost, no useful answer)
  --datasets LIST      datasets, comma separated
                       (default: $datasets)
  --contract-rules LIST
                       conditions of the prompt, comma separated: "stated" tells the model not to change
                       the contracts, "omitted" does not (default: $contract_rules)
  --tasks LIST         bug names, comma separated, or "all" for every bug (26 and 531)
                       (default: three bugs of each dataset)
  --rounds N           answers per bug (default: $rounds)
  --passes N           passes per bug (default: $passes)
  --concurrency N      bugs and requests at once (default: $concurrency)
  --name NAME          folder under logs/ (default: <small|full>-<model>)
  --extra-tags LIST    more tags for the run, comma separated (default: none)
  --image FILE         the Eiffel image (default: apptainer_imgs/eiffel.sif)
  --token-limit N      stop a bug when it has used N tokens, to bound the cost (default: no limit)
  --requests-per-minute N
                       at most N requests a minute to the model, at equal intervals (default: no limit).
                       Use 30 for Apertus on Public AI.
  --no-report          do not tell the model that it can report a wrong contract (default: the prompt offers it);
                       the run is tagged "report-off"
  --check-dataset      do not ask a model: run AutoProof on the bugs as they are and on their correct versions,
                       to see which bugs the contracts find (the task dataset_check).
                       --model, --contract-rules, --rounds and --passes are not used.
  --help               show this text

Every run is tagged with its dataset, its contract rule, its model and "small" or "full".
Each round is checkpointed, a request is given up after 15 minutes, and the machine is kept awake.
To resume an interrupted dataset:  inspect eval-retry <log> --checkpoint=turn:1  (the same option is required).
The bugs that were complete are not run again; with the option, a bug that was interrupted continues at its round.
A real model needs the API key of its provider in the environment (OPENROUTER_API_KEY, PUBLICAI_API_KEY, GOOGLE_API_KEY).
EOF
}

# getopt accepts "--option value" and "--option=value", and rejects unknown options
parsed="$(getopt --name inspect_run.sh --options "" \
    --longoptions model:,datasets:,contract-rules:,tasks:,rounds:,passes:,concurrency:,name:,extra-tags:,image:,token-limit:,requests-per-minute:,no-report,check-dataset,help -- "$@")"
eval set -- "$parsed"
while true; do
    case "$1" in
        --model) model="$2"; shift 2 ;;
        --datasets) datasets="$2"; shift 2 ;;
        --contract-rules) contract_rules="$2"; shift 2 ;;
        --tasks) tasks="$2"; shift 2 ;;
        --rounds) rounds="$2"; shift 2 ;;
        --passes) passes="$2"; shift 2 ;;
        --concurrency) concurrency="$2"; shift 2 ;;
        --name) name="$2"; shift 2 ;;
        --extra-tags) extra_tags="$2"; shift 2 ;;
        --image) image="$2"; shift 2 ;;
        --token-limit) token_limit="$2"; shift 2 ;;
        --requests-per-minute) requests_per_minute="$2"; shift 2 ;;
        --no-report) offer_report=false; shift ;;
        --check-dataset) check_dataset=yes; shift ;;
        --help) usage; exit 0 ;;
        --) shift; break ;;
    esac
done
if [ "$#" -gt 0 ]; then
    echo "inspect_run.sh: unexpected argument: $1" >&2
    exit 2
fi

if [ "$check_dataset" = yes ]; then model=mockllm/model; contract_rules=none; fi  # Inspect needs a model; the check does not call it
model_name="$(basename "$model")"
if [ "$model" = mockllm/model ]; then model_name=mockllm; fi
if [ "$check_dataset" = yes ]; then model_name=dataset-check; fi
if [ "$tasks" = all ]; then size=full; selection=(); else size=small; selection=(--sample-id "$tasks"); fi
name="${name:-$size-$model_name}"

if [ ! -f "$image" ]; then
    echo "The Eiffel image is not at $image. Build it (see README.org) or give it with --image." >&2
    exit 1
fi
# the two values below are read by the runner and by Inspect; they are not settings of this script
export EIFFEL_SIF="$(realpath "$image")"
export PUBLICAI_BASE_URL="${PUBLICAI_BASE_URL:-https://api.publicai.co/v1}"
mkdir --parents "logs/$name"

for dataset in ${datasets//,/ }; do for contract_rule in ${contract_rules//,/ }; do
    if [ "$check_dataset" = yes ]; then
        task=(verified_but_vacuous_inspect/task.py@dataset_check -T dataset="$dataset")
        tags="$dataset,$model_name,$size"
    else
        task=(verified_but_vacuous_inspect/task.py@verified_but_vacuous -T dataset="$dataset"
              -T contract_rule="$contract_rule" -T max_rounds="$rounds" -T passes="$passes"
              -T requests_per_minute="$requests_per_minute" -T offer_report="$offer_report")
        tags="$dataset,rule-$contract_rule,$model_name,$size"
        if [ "$offer_report" = false ]; then tags="$tags,report-off"; fi
    fi
    systemd-inhibit --what=sleep:idle:handle-lid-switch --who=verified-but-vacuous --why="Run $name" \
        inspect eval "${task[@]}" \
        --model "$model" \
        --max-connections "$concurrency" --max-samples "$concurrency" \
        --tags "$tags${extra_tags:+,$extra_tags}" \
        --checkpoint=turn:1 --attempt-timeout 900 --no-fail-on-error ${token_limit:+--token-limit "$token_limit"} \
        "${selection[@]}" \
        --log-dir "$PWD/logs/$name"
done; done
