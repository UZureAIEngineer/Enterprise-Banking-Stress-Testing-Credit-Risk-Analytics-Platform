
# ============================================================

# Enterprise Banking Stress Testing & Credit Risk Platform

# Git Ignore Rules

# ============================================================


# -----------------------------
# Python
# -----------------------------
__pycache__/
*.py[cod]
*$py.class
.pytest_cache/
.mypy_cache/
.ruff_cache/
.coverage
htmlcov/

# -----------------------------
# Python Virtual Environments
# -----------------------------
.venv/
venv/
env/
ENV/

# -----------------------------
# Jupyter temporary files
# -----------------------------
.ipynb_checkpoints/

# -----------------------------
# IDE / OS files
# -----------------------------
.vscode/
.idea/
.DS_Store
Thumbs.db
desktop.ini

# -----------------------------
# Environment variables / secrets
# NEVER COMMIT CREDENTIALS
# -----------------------------
.env
.env.*
!.env.example

*.pem
*.key
*.pfx
*.p12

# -----------------------------
# Logs and temporary files
# -----------------------------
*.log
logs/
tmp/
temp/
cache/
.cache/

# -----------------------------
# Generated large datasets
# Keep only deliberately selected
# small sample datasets in GitHub
# -----------------------------
data/raw/
data/interim/
data/processed/
data/generated/
data/bronze/
data/silver/
data/gold/

datasets/raw/
datasets/generated/
datasets/processed/

# Common large analytical formats
*.parquet
*.feather
*.arrow
*.avro

# -----------------------------
# Database artifacts
# -----------------------------
*.db
*.sqlite
*.sqlite3

# PostgreSQL backups / exports
*.dump
*.backup

# -----------------------------
# ML / Statistical model artifacts
# -----------------------------
models/
model_artifacts/

*.pkl
*.pickle
*.joblib

# -----------------------------
# RAG / Vector / Embedding artifacts
# -----------------------------
vector_store/
vectorstores/
embeddings/
chroma/
chroma_db/
faiss_index/

# -----------------------------
# Databricks / Spark generated data
# -----------------------------
spark-warehouse/
metastore_db/
derby.log

# -----------------------------
# Azure / Fabric local artifacts
# -----------------------------
.fabric/
.azure/

# -----------------------------
# Generated outputs
# -----------------------------
outputs/generated/
reports/generated/
results/generated/

# -----------------------------
# Temporary Office files
# -----------------------------
~$*.docx
~$*.xlsx
~$*.pptx
