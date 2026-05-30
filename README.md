# smolvm-ssh-scripts

Management scripts for SSH-accessible microVMs created with [smolvm](https://github.com/smol-machines/smolvm)

## Initialize

```bash
ssh-keygen -t ed25519 -f ./id_smolvm
```

## Usage

- create.sh

```bash
[rhoboro]smolvm-ssh-scripts % ./create.sh myvm 2000
Created machine: myvm
  CPUs: 4, Memory: 8192 MiB
  Ports: 1

Use 'smolvm machine start --name myvm' to start the machine
Then use 'smolvm machine exec --name myvm -- <command>' to run commands
Starting machine 'myvm' and 1 port mapping(s)...
Pulling alpine...
Pulling image alpine... done.                              ng...
Machine 'myvm' running (PID: 98702)
Uploading /.../smolvm-ssh-scripts/id_smolvm.pub -> /root/.ssh/authorized_keys: 110 B / 110 B (100.0%, 107.4 KB/s)
ssh -i /.../smolvm-ssh-scripts/id_smolvm -p 2000 root@localhost
```

- ssh.sh

```bash
[rhoboro]smolvm-ssh-scripts % ssh -i ./id_smolvm -p 2000 root@localhost
Warning: Permanently added '[localhost]:2000' (ED25519) to the list of known hosts.
Welcome to Alpine!

The Alpine Wiki contains a large amount of how-to guides and general
information about administrating Alpine systems.
See <https://wiki.alpinelinux.org/>.

You can setup the system with the command: setup-alpine

You may change this message by editing /etc/motd.

container:~# ls
container:~# pwd
/root
container:~# whoami
root
container:~# 
Connection to localhost closed.
```

- stop.sh

```bash
[rhoboro]smolvm-ssh-scripts % ./stop.sh myvm
Stopping machine 'myvm'...
Stopped machine: myvm
```

- restart.sh

```bash
[rhoboro]smolvm-ssh-scripts % ./restart.sh myvm
Starting machine 'myvm' and 1 port mapping(s)...
Machine 'myvm' running (PID: 98785)

[rhoboro]smolvm-ssh-scripts % ssh -i ./id_smolvm -p 2000 root@localhost
Warning: Permanently added '[localhost]:2000' (ED25519) to the list of known hosts.
Welcome to Alpine!

The Alpine Wiki contains a large amount of how-to guides and general
information about administrating Alpine systems.
See <https://wiki.alpinelinux.org/>.

You can setup the system with the command: setup-alpine

You may change this message by editing /etc/motd.

container:~# 
Connection to localhost closed.
```

- delete.sh

```bash
[rhoboro]smolvm-ssh-scripts % ./delete.sh myvm
Stopping machine 'myvm'...
Stopped machine: myvm
Cleaning up data directory for vm: myvm
Deleted machine: myvm
```

## Known Limitation

`--ssh-agent` is not supported because the script executes `/usr/sbin/sshd -D`.

