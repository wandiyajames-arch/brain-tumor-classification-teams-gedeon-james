# -------------------------
# ROOT FILES
# -------------------------

New-Item README.md -ItemType File
New-Item requirements.txt -ItemType File
New-Item environment.yml -ItemType File
New-Item .gitignore -ItemType File

# -------------------------
# DATA
# -------------------------

New-Item -ItemType Directory data
New-Item -ItemType Directory data/raw
New-Item -ItemType Directory data/external
New-Item -ItemType Directory data/processed
New-Item -ItemType Directory data/features

# -------------------------
# NOTEBOOKS
# -------------------------

New-Item -ItemType Directory notebooks

New-Item notebooks/01_data_exploration.ipynb -ItemType File
New-Item notebooks/02_data_preprocessing.ipynb -ItemType File
New-Item notebooks/03_feature_engineering.ipynb -ItemType File
New-Item notebooks/04_baseline_model.ipynb -ItemType File
New-Item notebooks/05_model_experiments.ipynb -ItemType File
New-Item notebooks/06_submission.ipynb -ItemType File

# -------------------------
# SRC
# -------------------------

New-Item -ItemType Directory src
New-Item -ItemType Directory src/config
New-Item -ItemType Directory src/data
New-Item -ItemType Directory src/features
New-Item -ItemType Directory src/models
New-Item -ItemType Directory src/utils
New-Item -ItemType Directory src/inference

# CONFIG
New-Item src/config/config.py -ItemType File

# DATA
New-Item src/data/load_data.py -ItemType File
New-Item src/data/preprocess.py -ItemType File
New-Item src/data/dataset.py -ItemType File

# FEATURES
New-Item src/features/build_features.py -ItemType File

# MODELS
New-Item src/models/model.py -ItemType File
New-Item src/models/train.py -ItemType File
New-Item src/models/evaluate.py -ItemType File
New-Item src/models/predict.py -ItemType File

# UTILS
New-Item src/utils/metrics.py -ItemType File
New-Item src/utils/logger.py -ItemType File
New-Item src/utils/seed.py -ItemType File

# INFERENCE
New-Item src/inference/submission.py -ItemType File

# -------------------------
# MODELS
# -------------------------

New-Item -ItemType Directory models
New-Item -ItemType Directory models/baseline
New-Item -ItemType Directory models/experiment_01
New-Item -ItemType Directory models/experiment_02

# -------------------------
# OUTPUTS
# -------------------------

New-Item -ItemType Directory outputs
New-Item -ItemType Directory outputs/predictions
New-Item -ItemType Directory outputs/submissions
New-Item -ItemType Directory outputs/logs

# -------------------------
# CONFIGS
# -------------------------

New-Item -ItemType Directory configs

New-Item configs/baseline.yaml -ItemType File
New-Item configs/experiment_01.yaml -ItemType File
New-Item configs/experiment_02.yaml -ItemType File

# -------------------------
# SCRIPTS
# -------------------------

New-Item -ItemType Directory scripts

New-Item scripts/train.sh -ItemType File
New-Item scripts/inference.sh -ItemType File
New-Item scripts/prepare_data.sh -ItemType File

Write-Host "Structure du projet créée avec succès !"