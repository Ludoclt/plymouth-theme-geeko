PREFIX   ?= /usr
SBINDIR  ?= $(PREFIX)/sbin
THEMEDIR ?= $(PREFIX)/share/plymouth/themes/geeko

.PHONY: install check

install:
	install -Dm644 src/geeko.plymouth $(DESTDIR)$(THEMEDIR)/geeko.plymouth
	install -Dm644 src/geeko.script $(DESTDIR)$(THEMEDIR)/geeko.script
	install -Dm755 src/plymouth-theme-geeko-setup $(DESTDIR)$(SBINDIR)/plymouth-theme-geeko-setup

check:
	bash -n src/plymouth-theme-geeko-setup
