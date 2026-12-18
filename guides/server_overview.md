# Nodes and data

## Nodes

| Node | How to get there | Use it for |
|---|---|---|
| `login` | `ssh login`, from the VDI | Installing environments and submitting jobs. **Nothing heavy**: it is made of paper. |
| `worker01` | `ssh worker01`, from `login` | Debugging, testing and short jobs. Shared, no queue, no rules. |
| Compute nodes (6) | Only through the queue, see [Running jobs](./jobs.md) | Real work, up to 7 days per job. |

Each compute node has 2 H100 GPUs (80 GB), ~750 GB RAM and 64 CPU cores.

## Data

Your home folder is `/users/people/USERNAME`. Project data is in the two places below.

### Fast storage

```
/projects/users/data/
├── UCPH/
|   ├── CoBra/ (empty)
|   ├── DeepFetal/
|   |   ├── ultrasound/
|   |   ├── projects/
|   ├── FOMO26/
|   ├── ICP/
|   |   ├── organized_data/
|   |   ├── projects/
|   ├── MartinSillesen/
|   |   ├── EHR/
|   |   ├── projects/
```

### Slow storage (archive)

```
/storage/archive
├── UCPH/
|   ├── asparagus/
|   ├── CoBra/
|   |   ├── computerome/
|   |   ├── organized_data/
|   |   ├── projects/
|   |   ├── tables/
|   |   ├── software/
|   ├── DeepFetal/
|   |   ├── genetics/
|   |   ├── SDS/
|   |   ├── SP/
|   |   ├── ultrasound/
|   ├── FOMO25/
|   ├── FOMO26/
|   ├── MartinSillesen/
|   |   ├── archived_projects/
|   |   ├── data/methylation
|   ├── PHAIR/
|   |   ├── adr/
|   |   ├── dhr/
|   |   ├── PHAIRv2/
|   ├── RECUR-AI/
|   |   ├── data/
|   |   ├── projects/
```
