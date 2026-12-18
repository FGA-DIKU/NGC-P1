# NGC-P1

How to use the NGC-P1 compute cluster (CLD076): getting access, setting up, running jobs and moving data.

**Clinician, or new to the command line?** Start with [Easy mode](./EASY_MODE.md).

This repository is also on the cluster, at `/storage/archive/software/NGC-P1`.

## How it fits together

You can't reach the cluster straight from your own computer. You first log in to a virtual desktop (VDI) inside NGC, then open a terminal there.

```
Your computer
   │  Omnissa Horizon Client
   ▼
VDI (Linux virtual desktop)            open a terminal here
   │  ssh login
   ▼
login node                             install environments, submit jobs (nothing heavy)
   ├── ssh worker01 ──▶ worker01        test and debug, no queue
   └── qsub job.sh ───▶ compute nodes   GPU jobs, up to 7 days
```

Details: [Nodes and data](./guides/server_overview.md).

## New user checklist

1. Get your accounts: [Access and passwords](./guides/access.md)
2. Set up a Python environment: [Environments](./guides/environments.md)
3. Get your code onto the cluster: [Git repositories](./guides/git_repos.md)
4. Test your code on `worker01`: [Nodes and data](./guides/server_overview.md)
5. Submit a job: [Running jobs](./guides/jobs.md)

## Guides

| I want to… | Guide |
|---|---|
| Get an account or reset a password | [Access and passwords](./guides/access.md) |
| Know which node to use, or where the data is | [Nodes and data](./guides/server_overview.md) |
| Install Python packages | [Environments](./guides/environments.md) |
| Clone or update a Git repository | [Git repositories](./guides/git_repos.md) |
| Run a job, on a GPU or interactively | [Running jobs](./guides/jobs.md) |
| Use RStudio, VS Code or a file browser | [Graphical applications](./guides/graphical_applications.md) |
| Use Jupyter notebooks | [Jupyter](./guides/jupyter_notebook.md) |
| Follow training in TensorBoard | [TensorBoard](./guides/tensorboard.md) |
| Move files in or out of NGC | [Transferring data](./guides/transfer_data.md) |
| Look at DICOM files | [show_dicoms.py](./src/show_dicoms.py) |
| Run one job across several nodes (advanced) | [MPI on CLD076](./guides/MPI%20on%20CLD076.docx) (Word file) |

## Cheat sheet

| Command | What it does |
|---|---|
| `ssh login` | Go to the login node (from the VDI) |
| `ssh worker01` | Go to the interactive node (from `login`) |
| `module avail` / `ml load NAME/VERSION` | List / load software |
| `qsub job.sh` | Submit a job |
| `qsub -I -l nodes=1:gpus=1:ppn=5 -l walltime=00:15:00` | Get a shell on a GPU node |
| `showq` | Show the queue |
| `qstat -f JOBID` / `tracejob JOBID` | Details of one job |
| `qdel JOBID` | Cancel a job |

## Internal web pages

Open these in the browser **inside the VDI**.

| Page | Address |
|---|---|
| Git mirror | https://cld076-0006.cld076.vmc |
| Change your HPC password (IPA) | https://cld076-0000.cld076.vmc/ipa/ui |
| Change your SFTP password | https://sftp.cld076.vmc |
| Console | https://console.cld076.vmc |

## Help

Ask Sebastian Llambias (snl@di.ku.dk).
