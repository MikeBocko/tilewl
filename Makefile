PKG_CONFIG?=pkg-config

PKGS="wlroots-0.20" wayland-server xkbcommon
CFLAGS_PKG_CONFIG!=$(PKG_CONFIG) --cflags $(PKGS)
CFLAGS+=$(CFLAGS_PKG_CONFIG)
LIBS!=$(PKG_CONFIG) --libs $(PKGS)

tilewl: tilewl.c
	$(CC) $< -O3 -march=native -Werror $(CFLAGS) -DWLR_USE_UNSTABLE $(LDFLAGS) $(LIBS) -o $@

clean:
	rm -f tilewl

.PHONY: clean
