# Transferring data

| To bring in or take out | Use |
|---|---|
| Python packages | pip or conda: [Environments](./environments.md) |
| Code from GitHub | The Git mirror: [Git repositories](./git_repos.md) |
| Anything else | SFTP, after approval (below) |

## Get approval

SFTP is off for everyone by default. Write to a server admin with:

- what you want to move, and in which direction
- documents showing that the move is legal

Moving sensitive data **into** NGC needs a data processing agreement or similar. Moving sensitive data **out of** NGC needs approval from the PI responsible for that data.

Once approved, you get an SFTP account (a separate account with its own password) and one of three folders: `/data/upload`, `/data/upload2` or `/data/upload3`. If all three are in use, you have to wait.

## Log in

First `cd` to the local folder you want to upload from or download to. Then log in:

```
# from outside NGC
sftp -oHostKeyAlgorithms=+ssh-rsa -P 6433 SFTP_USERNAME@sftp.spc.ngc.dk
# from inside NGC
sftp SFTP_USERNAME@cld076-0004.cld076.vmc
```

## Upload and download

```
cd /data/upload2          # your folder
put my_checkpoint.ckpt    # upload from your local folder
get my_checkpoint.ckpt    # download to your local folder
```

Put `l` in front of a command to run it on your local side instead: `lls`, `lpwd`, `lcd`.
