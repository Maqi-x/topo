.PHONY: run clean rebuild rr

BUILDDIR := build
SRCDIR   := src

TARGET   := $(BUILDDIR)/main
MAIN     := $(SRCDIR)/main.pas

$(TARGET): $(MAIN)
	mkdir -p $(dir $@)
	fpc $< -o$@

run: $(TARGET)
	$(TARGET)

clean:
	rm -f $(BUILDDIR)

rebuild: clean main
rr: rebuild run
