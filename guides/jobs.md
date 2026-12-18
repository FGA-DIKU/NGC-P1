# Running jobs

Jobs reach the compute nodes through the scheduler (Moab/TORQUE, which uses PBS commands). Submit them from `login`.

## Batch jobs

1. Copy the template [GPUJob.sh](../templates/GPUJob.sh), `cp /storage/archive/software/NGC-P1/templates/GPUJob.sh .`, and edit the lines its comments point to.
2. Submit it: `qsub GPUJob.sh`
3. Follow it with the commands below.

| Command | What it does |
|---|---|
| `showq` | Show the whole queue |
| `qstat -f JOBID` | Details of one job |
| `tracejob JOBID` | History of one job |
| `qdel JOBID` | Cancel a job |

A job can run for at most 7 days.

## Interactive jobs

These go through the queue like batch jobs, but give you a shell on a compute node. Leave with Ctrl+D.

```
# CPU
qsub -I -l nodes=1:ppn=5 -l walltime=00:15:00
# GPU
qsub -I -l nodes=1:gpus=1:ppn=5 -l walltime=00:15:00
```

For programs with windows, such as RStudio, add `-X`: see [Graphical applications](./graphical_applications.md).

## Array jobs

To run the same script many times with a different index, use [ArrayJob.sh](../templates/ArrayJob.sh). `#PBS -t 1-3` starts 3 jobs, and each reads its index from `$PBS_ARRAYID`. See also [Using PBS Job Arrays](https://centers.hpc.mil/users/docs/advancedTopics/Job_Arrays.html).

## Multi-node jobs (MPI)

See [MPI on CLD076](./MPI%20on%20CLD076.docx) (Word file). Running one job across several nodes is hard to get right.
