PKG_CONFIG?=pkg-config

PKGS="wlroots-0.20" wayland-server xkbcommon
CFLAGS_PKG_CONFIG!=$(PKG_CONFIG) --cflags $(PKGS)
CFLAGS+=$(CFLAGS_PKG_CONFIG)
LIBS!=$(PKG_CONFIG) --libs $(PKGS)

OBJ = mossywm.o output.o toplevel.o input.o

all: mossywm

%.o: %.c mossywm.h
	$(CC) -c $< -g -Werror $(CFLAGS) -fsanitize=address,undefined -I. -DWLR_USE_UNSTABLE -o $@
mossywm: $(OBJ)
	$(CC) $^ -g -Werror $(CFLAGS) -fsanitize=address,undefined $(LDFLAGS) $(LIBS) -o $@

clean:
	rm -f mossywm $(OBJ)

.PHONY: all clean
