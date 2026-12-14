# Copyright, the authors of the Linux man-pages project
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_DIST_SIGN_INCLUDED
MAKEFILE_DIST_SIGN_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/gpg/gpg.mk
include $(MAKEFILEDIR)/dist/tar.mk


$(_DISTFILE).asc: %.asc: % $(MK) | $$(@D)/
	$(info	$(INFO_)GPG		$@)
	$(GPG) --detach-sign --armor $<
	$(GPG) --verify $@


.PHONY: dist-sign
dist-sign: $(_DISTFILE).asc;


endif  # include guard
