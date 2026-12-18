# Graphical applications

Programs with windows, such as RStudio and VS Code, run on the cluster and show up on your VDI desktop.

Always log in with `-Y`, or no windows will open:

```
ssh -Y login
```

## Option 1 (preferred): through the queue

This reserves CPUs for you on a compute node. For 4 CPUs for 1 hour:

```
qsub -I -X -l walltime=01:00:00 -l nodes=1:ppn=4
```

Wait until the prompt changes from the login node, `[USERNAME@cld076-0001 ~]$`, to a compute node, such as `[USERNAME@worker06 ~]$`. Then start the program (see below).

When you finish before the time is up, close the program and press Ctrl+D.

## Option 2: on worker01

No reservation; you share the node with everyone else.

```
ssh -Y worker01
```

Then start the program.

## Start a program

| Program | Commands |
|---|---|
| RStudio | `ml load R/4.0.0`, then `ml load rstudio/1.4.1106`, then `rstudio` |
| VS Code | `ml load vscode/1.61.2`, then `code` |

## Browse cluster files from the VDI

1. Click **Activities**, then **Files** <img width="35" alt="Files icon" src="https://github.com/user-attachments/assets/bd7744a8-27f3-4d58-ab40-f65babdbba00" />
2. Click **Other Locations**.
3. In **Connect to Server**, type `sftp://USERNAME@worker01/`, with your NGC username.
4. Enter your HPC password.
