.PHONY: new-project modify-project
.SILENT: tree


new-project:
	@echo "Creating new project structure in current directory..."
	@mkdir -p data src queries docs plots
	@touch README.md main.ipynb
	@touch src/__init__.py
	@echo "Project created successfully."
	@echo "Directory structure:"
	@ls -F


modify-project:
	@echo "==> 開始整理當前目錄檔案..."
	@echo "    -> 確保目標資料夾存在..."
	@mkdir -p data src queries docs plots
	@echo "    -> 當前目錄內容（整理前）:"
	@ls -a
	@echo "    -> 移動檔案..."
	@find . -maxdepth 1 -type f -name "*.csv"   -exec mv {} data/ \;
	@find . -maxdepth 1 -type f -name "*.xlsx"  -exec mv {} data/ \;
	@find . -maxdepth 1 -type f -name "*.sql"   -exec mv {} queries/ \;
	@find . -maxdepth 1 -type f -name "*.pdf"   -exec mv {} docs/ \;
	@find . -maxdepth 1 -type f -name "*.pptx"  -exec mv {} docs/ \;
	@find . -maxdepth 1 -type f -name "*.docx"  -exec mv {} docs/ \;
	@find . -maxdepth 1 -type f -name "*.py"    -exec mv {} src/ \;
	@find . -maxdepth 1 -type f -name "*.png"   -exec mv {} plots/ \;
	@find data src queries docs plots -type d -empty -delete
	@echo "    -> 移動完成後目錄內容:"
	@ls -a
	@echo "==> 檔案整理完畢。"


venv:
	[ -d .git ] || git init && git branch -M main
	[ -d .venv ] || uv venv
	uv sync
	uv run nbstripout --install


reset:
	rm -rf .venv && make venv


tree:
	tree -L 2 -a --dirsfirst -I '.DS_Store|__pycache__|.archive/|.git|.ruff_cache|.venv|.gitkeep'
