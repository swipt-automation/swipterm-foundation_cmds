#!/bin/sh
# SPDX-FileCopyrightText: Copyright (c) 2026 Torrekie
# SPDX-License-Identifier: BSD-2-Clause

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

SOURCE=${SOURCE:-/usr/bin/plutil}
REFERENCE_DIR=${REFERENCE_DIR:-${SCRIPT_DIR}/reference}

GENERATE_REFERENCE=1 \
SOURCE="${SOURCE}" \
REFERENCE_DIR="${REFERENCE_DIR}" \
sh "${SCRIPT_DIR}/regression.sh"
