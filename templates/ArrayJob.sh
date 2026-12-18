#!/bin/bash
# Submit with: qsub ArrayJob.sh
# Runs the same script once per index; see GPUJob.sh for the other lines.

#PBS -A MyName
#PBS -N TestJob
#PBS -l nodes=1:ppn=6:gpus=1
#PBS -l mem=5gb
#PBS -l walltime=3:00:00
#PBS -o $PBS_JOBID.log
#PBS -j oe
# Indexes 1, 2 and 3: three jobs
#PBS -t 1-3

cd $PBS_O_WORKDIR
ARRAY_JOB_ID=$PBS_ARRAYID

module load cmake/3.22.2
module load miniconda3/4.12.0
conda activate MyEnv

python3 myscript.py --index $ARRAY_JOB_ID
