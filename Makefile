PKG_CONFIG?=pkg-config

PKGS="wlroots-0.20" wayland-server xkbcommon
CFLAGS_PKG_CONFIG!=$(PKG_CONFIG) --cflags $(PKGS)
CFLAGS+=$(CFLAGS_PKG_CONFIG)
LIBS!=$(PKG_CONFIG) --libs $(PKGS)

all: mossywm

mossywm.o: mossywm.c mossywm.h
	$(CC) -c $< -g -Werror $(CFLAGS) -fsanitize=address,undefined -I. -DWLR_USE_UNSTABLE -o $@
mossywm: mossywm.o
	$(CC) $^ -g -Werror $(CFLAGS) -fsanitize=address,undefined $(LDFLAGS) $(LIBS) -o $@

clean:
	rm -f mossywm mossywm.o

.PHONY: all clean
