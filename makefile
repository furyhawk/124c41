
deploy:
	@echo "Deploying..."
	uv run python scripts/update_pages.py
	uv run mkdocs gh-deploy
	uv run mkdocs build
	rsync -avuzP --delete ./site/ -e "ssh" user@192.168.50.220:/mnt/data/site
	@echo "Deployed!"