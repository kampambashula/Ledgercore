#!/bin/bash

PROJECT_NAME="ledger_core"

echo "Initializing $PROJECT_NAME structure..."

# Root folders
mkdir -p app/api app/services
mkdir -p ledger
mkdir -p infrastructure/migrations
mkdir -p scripts
mkdir -p tests

# Root files
touch README.md
touch requirements.txt
touch pyproject.toml
touch .env.example

# App layer
touch app/__init__.py
touch app/main.py
touch app/settings.py

touch app/api/__init__.py
touch app/api/routes.py
touch app/api/schemas.py

touch app/services/__init__.py
touch app/services/transactions.py

# Ledger domain (pure)
touch ledger/__init__.py
touch ledger/accounts.py
touch ledger/journal.py
touch ledger/postings.py
touch ledger/rules.py
touch ledger/exceptions.py

# Infrastructure
touch infrastructure/__init__.py
touch infrastructure/db.py
touch infrastructure/models.py
touch infrastructure/repositories.py

# Scripts
touch scripts/init_db.sh
touch scripts/run_dev.sh

# Tests
touch tests/test_ledger_rules.py
touch tests/test_idempotency.py
touch tests/test_balances.py

echo "Folder and file structure created successfully."
