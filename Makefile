# --- 設定変数 ---
MARP		= marp
SRC_DIR		= ./
OUT_DIR		= ./
SOURCES		= $(wildcard $(SRC_DIR)/*.md)
# 出力ファイル名の生成（.md -> .html / .pdf）
HTML_TARGETS	= $(patsubst $(SRC_DIR)/%.md, $(OUT_DIR)/%.html, $(SOURCES))
PDF_TARGETS	= $(patsubst $(SRC_DIR)/%.md, $(OUT_DIR)/%.pdf, $(SOURCES))

# --- メインタスク ---
.PHONY: all html pdf watch clean

all: html pdf

# HTMLへのコンパイル
html: $(HTML_TARGETS)

$(OUT_DIR)/%.html: $(SRC_DIR)/%.md
	@mkdir -p $(OUT_DIR)
	$(MARP) $< --theme ./mybeam.css $@

# PDFへのコンパイル
pdf: $(PDF_TARGETS)

$(OUT_DIR)/%.pdf: $(SRC_DIR)/%.md
	@mkdir -p $(OUT_DIR)
	$(MARP) --pdf $<  --theme ./mybeam.css --allow-local-files $@

watch:
	$(MARP) -w $(SOURCES) --theme ./mybeam.css --allow-local-files

# --- ユーティリティ ---
# 生成された成果物を全て削除
clean:
	rm -rf $(OUT_DIR)
