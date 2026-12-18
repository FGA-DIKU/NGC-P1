#!/bin/bash
# Make a conda environment called "starter" with common packages for data analysis.
#
# Run it once, on the login node (ssh login):
#     bash setup_starter_env.sh
# To give the environment another name:
#     bash setup_starter_env.sh MY_ENV
#
# Then, in every new terminal or job:
#     module load miniconda3/4.12.0
#     conda activate starter
#
# Running it again is safe: it keeps the environment and installs anything missing.

set -e

ENV_NAME="${1:-starter}"
PYTHON_VERSION="3.11"
CONDA_MODULE="miniconda3/4.12.0"
LOGIN_HOSTS=(
    cld076-0001
    CLD076-0001
)
NGC_CHANNEL="https://nexus.mgmt.cld/repository/ngc-cloud-conda/main"
NGC_CERTIFICATE="/etc/pki/ca-trust/source/anchors/ngc-ca-cld.pem"
PACKAGES=(
    numpy
    pandas
    polars
    pyarrow
    scipy
    statsmodels
    scikit-learn
    matplotlib
    seaborn
    openpyxl
    pydicom
    pillow
    tqdm
    notebook
)

stop() {
    echo "ERROR: $1" >&2
    exit 1
}

on_login_node() {
    for host in "${LOGIN_HOSTS[@]}"; do
        if [[ "$(hostname)" == "$host"* ]]; then
            return 0
        fi
    done
    return 1
}

if ! on_login_node; then
    stop "Run this on the login node. Type 'ssh login', then run the script again."
fi
if [ ! -f "$NGC_CERTIFICATE" ]; then
    stop "Can't find NGC's certificate $NGC_CERTIFICATE. Ask a server admin."
fi

# Scripts don't always get the module command from the login shell
if ! type module > /dev/null 2>&1; then
    source /usr/share/Modules/init/bash
fi
module load "$CONDA_MODULE"

echo "Pointing conda at NGC's package mirror..."
conda config --add channels "$NGC_CHANNEL"
if conda config --get channels | grep -q "'defaults'"; then
    conda config --remove channels defaults
fi
conda config --set ssl_verify "$NGC_CERTIFICATE"

source "$(conda info --base)/etc/profile.d/conda.sh"
if conda env list | awk '{print $1}' | grep -qx "$ENV_NAME"; then
    echo "Environment $ENV_NAME exists already. Installing anything missing."
else
    echo "Making environment $ENV_NAME with Python $PYTHON_VERSION..."
    conda create --yes --name "$ENV_NAME" "python=$PYTHON_VERSION"
fi
conda activate "$ENV_NAME"

echo "Installing packages. This takes a few minutes..."
python -m pip install --upgrade pip
python -m pip install "${PACKAGES[@]}"
python -c "import numpy, pandas, polars, scipy, statsmodels, sklearn, matplotlib, seaborn, pydicom, notebook"

echo
echo "Done. To use the environment, run:"
echo "    module load $CONDA_MODULE"
echo "    conda activate $ENV_NAME"
