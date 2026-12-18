# Easy mode

A step-by-step guide to NGC-P1 for clinicians and anyone new to the command line. It covers logging in, RStudio, Python and finding your files. Everything else is in the [full guide](./README.md).

**How to read this page:** grey boxes are commands. Type or paste them into the terminal and press Enter. Words in CAPITALS, such as `USERNAME`, are placeholders: replace them with your own.

## 1. Get access (once, takes 1–2 weeks)

1. Email Sebastian Llambias (snl@di.ku.dk) and ask for the NGC user form.
2. Sign the form and send it to support@ngc.dk. NGC then sets up your virtual desktop.
3. Email Sebastian your NGC username and the project you work on. You then get a cluster password.
4. Log in (step 2), and change the cluster password: in the browser **on the virtual desktop**, go to https://cld076-0000.cld076.vmc/ipa/ui.

## 2. Log in (every time)

1. On your own computer, open **Omnissa Horizon Client** and log in.
2. Open the **Linux** desktop.
3. Open a terminal: click **Activities**, type `Terminal` and press Enter.
4. Connect to the cluster:
   ```
   ssh -Y login
   ```
   Type your cluster password and press Enter. The password doesn't show while you type. That is normal.

You are now on the **login node**. Everyone shares it, so don't run analyses here: use RStudio or Jupyter as shown below.

To paste into the terminal, use **Ctrl+Shift+V**. Plain Ctrl+V doesn't work there.

## 3. Set up Python (once)

Skip this if you only use R. On the login node, run:

<!-- TODO: replace /TODO with the shared folder the script is copied to -->
```
bash /TODO/setup_starter_env.sh
```

It takes a few minutes and ends with "Done". You now have a Python environment called `starter`, with pandas, matplotlib, scikit-learn, Jupyter and other common packages.

## 4. Work in RStudio

1. Log in (step 2).
2. Book a computer for your session. This books 4 CPUs for 4 hours:
   ```
   qsub -I -X -l walltime=04:00:00 -l nodes=1:ppn=4
   ```
   Wait until the start of the line changes from `cld076-0001` to a worker, such as `worker06`. If the cluster is busy, this can take a while.
3. Start RStudio:
   ```
   ml load R/4.0.0
   ml load rstudio/1.4.1106
   rstudio
   ```
4. When you are done, close RStudio and press **Ctrl+D** to give the computer back.

Your session ends when the booked time runs out, so save your work often.

## 5. Work in Python (Jupyter)

Follow [Jupyter notebooks](./guides/jupyter_notebook.md). It uses the `starter` environment from step 3.

## 6. Find your files

| Folder | What's in it |
|---|---|
| `/users/people/USERNAME` | Your home folder, for your own files |
| `/projects/users/data/UCPH/PROJECT` | Project data (fast storage) |
| `/storage/archive/UCPH/PROJECT` | Project data (archive, slower) |

You can only open the projects you have access to. All folders are listed in [Nodes and data](./guides/server_overview.md#data).

To browse with the mouse: on the Linux desktop, click **Activities**, then **Files**, then **Other Locations**. In **Connect to Server**, type `sftp://USERNAME@worker01/` and enter your cluster password.

## Rules

- Don't run analyses on the login node.
- Close RStudio and Jupyter when you are done, so others can use the computers.
- Data only leaves NGC with approval. To move files in or out, see [Transferring data](./guides/transfer_data.md).

## Passwords

You have separate passwords, and they expire at different times:

- **Virtual desktop** (Omnissa).
- **Cluster** (`ssh login`). Change it at https://cld076-0000.cld076.vmc/ipa/ui, in the browser on the virtual desktop.
- **SFTP**, only if you move data in or out of NGC.

## Something wrong?

| Problem | What to do |
|---|---|
| RStudio doesn't open, or there is an error about the display | You logged in without `-Y`. Close the terminal, open a new one and log in again with `ssh -Y login`. |
| `qsub` waits for a long time | The cluster is busy. Book fewer CPUs or less time, or try later. |
| `Permission denied` on a data folder | You don't have access to that project yet. Ask Sebastian. |
| `conda: command not found` | Run `module load miniconda3/4.12.0` first. |
| Your cluster password doesn't work | It may have expired. Change it at the link under Passwords, or ask Sebastian. |

## Help

Email Sebastian Llambias (snl@di.ku.dk). Say what you typed, the exact error message, and the computer name at the start of the line (such as `worker06`).

## Words used here

| Word | Meaning |
|---|---|
| Virtual desktop (VDI) | The desktop you open in Omnissa. It runs inside NGC. |
| Terminal | A window where you type commands. |
| Cluster | The shared computers where analyses run. |
| Login node | The computer `ssh login` takes you to. For starting things, not for running them. |
| Job | Time booked on the cluster's computers. `qsub` books it. |
| Module | A program you switch on with `ml load`. |
| Environment | A set of Python packages. `conda activate starter` switches one on. |
