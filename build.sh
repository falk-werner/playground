#!/usr/bin/env bash

set -e

function build() {
    local PROJECT="$1"

    echo ""
    echo "################################"
    echo "Build ${PROJECT}"
    echo "################################"
    echo ""

    pushd "${PROJECT}"
    rm -rf build
    cmake -B build
    cmake --build build
    popd
}

function clean() {
    local PROJECT="$1"

    echo "clean ${PROJECT}"
    rm -rf "${PROJECT}/build"
}


COMMAND="build"
if [[ "$1" == "clean" ]] ; then
    COMMAND="clean"
fi

PROJECTS=$(find . -mindepth 1 -maxdepth 1 -type d -not -name '.*' -printf '%P\n')
for project in $PROJECTS ; do
    "${COMMAND}" "$project"
done
