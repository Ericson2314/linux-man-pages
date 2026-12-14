# Copyright, the authors of the Linux man-pages project
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_DIST_PUSH_INCLUDED
MAKEFILE_DIST_PUSH_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/kup-client/kup.mk
include $(MAKEFILEDIR)/dist/sign.mk
include $(MAKEFILEDIR)/dist/z.mk


.PHONY: dist-push
dist-push: $(_DISTFILE).xz $(_DISTFILE).asc;
	$(info	$(INFO_)KUP PUT		$<)
	$(GPG) --verify $(_DISTFILE).asc
	$(KUP) put $^ /pub/linux/docs/man-pages/


endif  # include guard
