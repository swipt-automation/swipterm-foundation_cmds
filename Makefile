# SPDX-FileCopyrightText: Copyright (c) 2026 Torrekie
# SPDX-License-Identifier: BSD-2-Clause

SUBDIRS=	defaults pl plutil

.PHONY: all check clean show-config

all check clean show-config:
	@for subdir in ${SUBDIRS}; do \
		${MAKE} -C "$$subdir" $@ || exit $$?; \
	done
