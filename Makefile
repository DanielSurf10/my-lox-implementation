

setup:
	@echo "Checking dependencies..."
	@command -v gcc >/dev/null 2>&1 || { echo "Missing: gcc (install build-essential)"; exit 1; }
	@command -v javac >/dev/null 2>&1 || { echo "Missing: javac (install default-jdk)"; exit 1; }
	@command -v make >/dev/null 2>&1 || { echo "Missing: make (install build-essential)"; exit 1; }
	@command -v git >/dev/null 2>&1 || { echo "Missing: git"; exit 1; }
	@command -v java >/dev/null 2>&1 || { echo "Missing: java runtime (install default-jdk)"; exit 1; }
	@command -v dart >/dev/null 2>&1 || { echo "Missing: Dart SDK"; exit 1; }

	@DART_VER=$$(dart --version 2>&1 | grep -oP '\d+\.\d+' | head -1); \
	if [ "$$DART_VER" != "2.19" ]; then \
		echo "Required Dart 2.19, found $$DART_VER"; \
		exit 1; \
	fi

# 	@echo "All dependencies found."

	@if [ ! -d craftinginterpreters ]; then \
		echo "Cloning craftinginterpreters..."; \
		git clone https://github.com/munificent/craftinginterpreters.git craftinginterpreters; \
		cd craftinginterpreters && \
		git checkout 4a840f70f69c6ddd17cfef4f6964f8e1bcd8c3d4; \
	fi

	$(MAKE) -C craftinginterpreters get
