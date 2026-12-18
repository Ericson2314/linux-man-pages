# Copyright, the authors of the Linux man-pages project
# SPDX-License-Identifier: LGPL-3.0-only WITH LGPL-3.0-linking-exception


ifndef MAKEFILE_DIST_FILES_INCLUDED
MAKEFILE_DIST_FILES_INCLUDED ::= 1


include $(MAKEFILEDIR)/configure/build-depends/coreutils/cp.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/echo.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/install.mk
include $(MAKEFILEDIR)/configure/build-depends/coreutils/test.mk
include $(MAKEFILEDIR)/configure/build-depends/git/git.mk
include $(MAKEFILEDIR)/configure/build-depends/grep/grep.mk
include $(MAKEFILEDIR)/configure/build-depends/sed/sed.mk
include $(MAKEFILEDIR)/configure/verbose.mk
include $(MAKEFILEDIR)/configure/version.mk
include $(MAKEFILEDIR)/dist/_.mk


DISTFILES    ::= $(shell $(DISTFILESCMD) | $(SED) 's,:,\\:,g')
_DISTFILES   ::= $(patsubst $(srcdir)/%, $(_DISTFILESDIR)/%, $(DISTFILES))
_DISTPAGES   ::= $(filter $(_DISTFILESDIR)/man/%, $(_DISTFILES))
_DISTVERSION ::= $(_DISTFILESDIR)/share/mk/configure/version.mk
_DISTOTHERS  ::= $(filter-out $(_DISTPAGES) $(_DISTVERSION), $(_DISTFILES))


FORCE_DISTVERSION ::= \
	$(shell \
		if $(TEST) -f $(_DISTVERSION); then \
			<$(_DISTVERSION) \
			$(GREP) \
				-e '^VERSION ::=' \
				-e '^DISTDATE ::=' \
			| $(SED) '/^VERSION ::= $(VERSION)$$/d' \
			| $(SED) '/^DISTDATE ::= $(DISTDATE)$$/d' \
			| $(GREP) ^ $(HIDE_ERR) >&2 \
			&& $(ECHO) FORCE; \
		fi; \
	)


$(_DISTPAGES): $(_DISTFILESDIR)/man/%: $(srcdir)/man/% $(MK) | $$(@D)/
	$(info	$(INFO_)SED		$@)
	$(SED) "/^\.TH/s/(date)/$$($(MANPAGEDATECMD))/" <$< >$@

$(_DISTVERSION): $(MAKEFILEDIR)/configure/version.mk $(MK) $(FORCE_DISTVERSION) | $$(@D)/
	$(info	$(INFO_)SED		$@)
	<$< \
	$(SED) 's/^VERSION *::=.*/VERSION ::= $(VERSION)/' \
	| $(SED) 's/^DISTDATE *::=.*/DISTDATE ::= $(DISTDATE)/' \
	| $(INSTALL_DATA) -T /dev/stdin $@

$(_DISTOTHERS): $(_DISTFILESDIR)/%: $(srcdir)/% $(MK) | $$(@D)/
	$(info	$(INFO_)CP		$@)
	$(CP) -dT $< $@


endif  # include guard
