# Access and passwords

You need two accounts: a **VDI account** for NGC's virtual desktop, and an **HPC account** for the cluster. You log in to the VDI, and from the VDI you `ssh` to the cluster:

```
your computer ──▶ VDI ──▶ HPC
```

## 1. VDI account (takes 1–2 weeks)

1. Ask Sebastian Llambias (snl@di.ku.dk) for the user creation form and its signature.
2. Send the **signed** form to support@ngc.dk.
3. NGC sets you up in the Omnissa Horizon Client. You then have a Linux VDI and a Windows VDI.

## 2. HPC account (after step 1)

1. Send Sebastian your VDI username.
2. You get a temporary password. Change it at https://cld076-0000.cld076.vmc/ipa/ui, from the browser **inside the VDI**.
3. Log in with `ssh login` from a terminal **inside the VDI**.
4. Sebastian gives your user access to the data you need.

## Passwords

You can have up to three NGC passwords. They are separate and expire at different times.

| Password | Used for | Change or reset it at |
|---|---|---|
| VDI | Omnissa Horizon Client | support@ngc.dk |
| HPC | `ssh login`, `ssh worker01` | https://cld076-0000.cld076.vmc/ipa/ui |
| SFTP | Moving data in or out, see [Transferring data](./transfer_data.md) | https://sftp.cld076.vmc |

Open the two links from the browser inside the VDI.
