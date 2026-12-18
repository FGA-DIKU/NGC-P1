# Jupyter notebooks

Jupyter runs on `worker01`, and you open it in the browser on your VDI through an SSH tunnel. It works the same way as [TensorBoard](./tensorboard.md), which also has troubleshooting tips.

You need an environment with Jupyter. The [starter environment](./environments.md#starter-environment) has it; in your own, run `pip install notebook`.

## 1. Start Jupyter on worker01

In a terminal on the VDI:

```
ssh login
ssh worker01
tmux new -s jupyter
module load miniconda3/4.12.0
conda activate starter
jupyter notebook --no-browser --port=8888
```

Jupyter prints a link such as `http://localhost:8888/?token=abc123...`. Copy it. If port 8888 is taken, Jupyter uses another one, such as 8889: then use that number instead of 8888 below.

Press Ctrl-b, then d. Jupyter keeps running after you log out.

## 2. Open the tunnel

In a **new** terminal on the VDI:

```
ssh -J login -N -L 8888:127.0.0.1:8888 worker01
```

After your password(s) it seems to hang. That means it works. Leave it open.

## 3. Open the notebook

Paste the link from step 1 into the browser on the VDI.

## Stop

- Tunnel: Ctrl-c in the tunnel's terminal.
- Jupyter: `ssh login`, `ssh worker01`, `tmux attach -t jupyter`, then Ctrl-c twice.

Please stop Jupyter when you are done. Next time, start again at step 1.
