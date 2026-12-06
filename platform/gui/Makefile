CXX ?= g++
ROOT := ../..
RMLUI := vendor/RmlUi

TARGET ?= native

BUILD := build
OBJ := $(BUILD)/obj/$(TARGET)
BIN := sharpvox-gui
PYTHON ?= python3

ifeq ($(TARGET),windows)
CXX := x86_64-w64-mingw32-g++
WIN_DEPS ?= build/win-deps
BIN := sharpvox-gui.exe
DEPS_CFLAGS := -I$(WIN_DEPS)/include -I$(WIN_DEPS)/include/freetype2
LDLIBS := -L$(WIN_DEPS)/lib -lglfw3 -lfreetype -lopengl32 -lgdi32 -luser32 -lshell32 \
	-static -static-libgcc -static-libstdc++ -pthread -mwindows
else
PKG_CFLAGS := $(shell pkg-config --cflags-only-I glfw3 freetype2)
PKG_LIBS := $(shell pkg-config --libs glfw3 freetype2 gl)
DEPS_CFLAGS := $(PKG_CFLAGS)
LDLIBS := $(PKG_LIBS) -pthread -ldl -lm
endif

CXXFLAGS := -std=c++17 -O2 -Wall -Wextra -pthread -MMD -MP \
	-DRMLUI_STATIC_LIB -DRMLUI_FONT_ENGINE_FREETYPE \
	-I$(ROOT)/include -I$(RMLUI)/Include -I$(RMLUI)/Backends \
	$(DEPS_CFLAGS)

ENGINE_SRCS := $(ROOT)/platform/lib/SharpVox.cpp $(wildcard $(ROOT)/src/*.cpp)
# Upstream ships a backend per platform; only the GLFW/GL3 sample is built here.
RMLUI_BACKEND_SRCS := $(RMLUI)/Backends/RmlUi_Backend_GLFW_GL3.cpp \
	$(RMLUI)/Backends/RmlUi_Renderer_GL3.cpp \
	$(RMLUI)/Backends/RmlUi_Platform_GLFW.cpp
RMLUI_SRCS := $(shell find $(RMLUI)/Source/Core -name '*.cpp' | sort) \
	$(RMLUI_BACKEND_SRCS)

ENGINE_OBJS := $(patsubst $(ROOT)/%.cpp,$(OBJ)/engine/%.o,$(ENGINE_SRCS))
RMLUI_OBJS := $(patsubst $(RMLUI)/%.cpp,$(OBJ)/rmlui/%.o,$(RMLUI_SRCS))
GUI_OBJS := $(OBJ)/Main.o

ASSETS := $(wildcard $(ROOT)/data/assets/*)
ASSETS_TAR := $(BUILD)/sharpvox_assets.tar
ASSETS_OBJ := $(OBJ)/assets.o
ifeq ($(TARGET),windows)
ASSETS_DEF := -DSHARPVOX_ASSETS_PATH='"$(ASSETS_TAR)"'
else
ASSETS_DEF := -DSHARPVOX_ASSETS_PATH='"$(abspath $(ASSETS_TAR))"'
endif

OBJS := $(GUI_OBJS) $(ENGINE_OBJS) $(RMLUI_OBJS) $(ASSETS_OBJ)

.PHONY: all clean
.DELETE_ON_ERROR:

all: $(BIN)

$(BIN): $(OBJS)
	$(CXX) $(LDFLAGS) $^ $(LDLIBS) -o $@

$(OBJ)/Main.o: Main.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJ)/engine/%.o: $(ROOT)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(OBJ)/rmlui/%.o: $(RMLUI)/%.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(ASSETS_TAR): $(ASSETS) $(ROOT)/data/pack.py
	@mkdir -p $(dir $@)
	$(PYTHON) $(ROOT)/data/pack.py $@ $(ASSETS)

$(ASSETS_OBJ): $(ROOT)/data/assets.S $(ASSETS_TAR)
	@mkdir -p $(dir $@)
	$(CXX) -c $< $(ASSETS_DEF) -o $@

clean:
	rm -rf $(BUILD) $(BIN)

-include $(OBJS:.o=.d)
