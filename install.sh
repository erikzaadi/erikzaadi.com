#!/bin/bash
set -x
set -e

SCRIPT_BASE="$( cd -P "$( dirname "$0" )" && pwd )"
BIN_DIR="${SCRIPT_BASE}/bin"

if [[ -d ${BIN_DIR} && "${COMMIT_MESSAGE}" == *"clean"* ]]; then
    rm -rf ${BIN_DIR}
fi

# Keep in sync with the local Hugo version (hugo version)
HUGO_VERSION=0.171.0
# From hugo_${HUGO_VERSION}_checksums.txt on the release page
HUGO_SHA256=9496cf422f39c8911fc983857f3b98f643e6e21c29f4d89cde2fbe53cf96c821

if [[ ! -d ${BIN_DIR} ]]; then
    mkdir ${BIN_DIR}
fi

cd ${BIN_DIR}

if [[ ! -e ./hugo ]]; then
    HUGO_TARBALL=hugo_withdeploy_${HUGO_VERSION}_linux-amd64.tar.gz
    curl -sfL -o ${HUGO_TARBALL} https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/${HUGO_TARBALL}
    echo "${HUGO_SHA256}  ${HUGO_TARBALL}" | sha256sum -c -
    tar xvzf ${HUGO_TARBALL}
    rm ${HUGO_TARBALL}
fi

cd ${SCRIPT_BASE}
