set -e
# Build the EiffelStudio + AutoProof image. Run from apptainer_imgs/, like the other setup scripts.
# Usage: eiffel.sh [--force-base]
# eiffel-base.sif is slow (~20 min) and only rebuilt when missing or with --force-base; eiffel.sif on top takes seconds.
d="$(dirname "$0")"
if [ ! -f eiffel-base.sif ] || [ "${1:-}" = "--force-base" ]; then
    apptainer build --force --fakeroot eiffel-base.sif "$d/eiffel-base.def"
fi
apptainer build --force --fakeroot eiffel.sif "$d/eiffel.def"
