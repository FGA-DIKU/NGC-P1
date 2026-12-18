#!/bin/bash
# Submit with: qsub GPUJob.sh
# Edit the job name, resources, log path, environment and command.

#PBS -A MyName
# Job name, shown in showq
#PBS -N TestJob
# 1 node, 6 CPU cores, 1 GPU
#PBS -l nodes=1:ppn=6:gpus=1
# RAM
#PBS -l mem=5gb
# Maximum run time, hours:minutes:seconds (at most 7 days)
#PBS -l walltime=3:00:00
# Log file: put your username in the path
#PBS -o /users/people/YOURNAMEHERE/$PBS_JOBID.log
# Errors go to the same log
#PBS -j oe

cd $PBS_O_WORKDIR

module load cmake/3.22.2
module load miniconda3/4.12.0
conda activate MyEnv

python3 myscript.py
