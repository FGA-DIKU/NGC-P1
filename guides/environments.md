# Environments

Set up environments on the login node (`ssh login`).

## Starter environment

The quickest start. This script makes a conda environment called `starter`, with pandas, polars, matplotlib, scikit-learn, pydicom, Jupyter and other common packages ([full list](../scripts/setup_starter_env.sh)):

<!-- TODO: replace /TODO with the shared folder the script is copied to -->
```
bash /TODO/setup_starter_env.sh
```

Then, in every new terminal or job:

```
module load miniconda3/4.12.0
conda activate starter
```

To add packages: `pip install PACKAGE` while `starter` is active.

## Your own conda environment

Once, to point conda at NGC's package mirror:

```
module load miniconda3/4.12.0
conda config --add channels https://nexus.mgmt.cld/repository/ngc-cloud-conda/main
conda config --remove channels defaults
conda config --set ssl_verify /etc/pki/ca-trust/source/anchors/ngc-ca-cld.pem
```

Then, for each environment:

```
module load miniconda3/4.12.0
conda create -n MY_ENV python=3.11
conda activate MY_ENV
pip install MY_PACKAGE
```

## pip and venv, without conda

```
module load anaconda3/2024.02
python3.11 -m venv ~/envs/MY_ENV
source ~/envs/MY_ENV/bin/activate
pip install -U pip setuptools
pip install MY_PACKAGE
```

## Modules

Software such as R, RStudio, VS Code and CUDA comes as modules. `ml` is short for `module`.

```
module avail             # list everything
module load R/4.2.3      # load one
module list              # show what is loaded
```

[available_modules.png](../available_modules.png) is a snapshot of `module avail`.
