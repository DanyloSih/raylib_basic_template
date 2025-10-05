NAME      = mygame
SRC_DIR   = src
SRC       := $(shell find $(SRC_DIR) -name '*.c')
INCLUDE   = -Icommon/includes

# Build output dirs
BUILD_DIR = build
LINUX_OUT = $(BUILD_DIR)/$(NAME)
WEB_OUT   = $(BUILD_DIR)/index.html

# Linux-specific settings
LINUX_CC     = gcc
LINUX_CFLAGS = -Wall -std=c99 $(INCLUDE)
LINUX_LIBS   = \
    linux_x64_wayland/libs/libraylib.a \
    linux_x64_wayland/libs/libglfw3.a \
    -lm -ldl -lpthread -lGL -lrt \
    -lwayland-client -lwayland-cursor -lwayland-egl -lxkbcommon

# Web-specific settings
EMCC       = emcc
WEB_CFLAGS = -Wall -std=c99 $(INCLUDE) -DPLATFORM_WEB
WEB_LIBS   = \
    web/libs/libraylib.web.a \
    -s USE_GLFW=3 \
    -s ASYNCIFY \
    -s FORCE_FILESYSTEM=1 \
    -s FULL_ES2=1 \
    -s ALLOW_MEMORY_GROWTH=1

# Targets
.PHONY: all linux web clean

auto: web

linux:
	@mkdir -p $(BUILD_DIR)
	$(LINUX_CC) $(LINUX_CFLAGS) -o $(LINUX_OUT) $(SRC) $(LINUX_LIBS)
	@echo "Built: $(LINUX_OUT)"
	./$(LINUX_OUT) 

web:
	@mkdir -p $(BUILD_DIR)
	$(EMCC) $(WEB_CFLAGS) -o $(WEB_OUT) $(SRC) $(WEB_LIBS)
	@echo "Built: $(WEB_OUT) (HTML + JS + WASM)"
	@if lsof -i :6931 >/dev/null 2>&1; then \
		echo "Port 6931 busy, killing processes..."; \
		lsof -t -i :6931 | xargs -r kill -9; \
		sleep 2; \
	fi
	emrun --port 6931 $(WEB_OUT)

clean:
	rm -rf $(BUILD_DIR)

