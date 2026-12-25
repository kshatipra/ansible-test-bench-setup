# Test bench setup with Ansible

Test benches often have a small Linux computer that was set up by hand years ago, and nobody remembers how. Here the setup is written down in a file, and Ansible applies it to every bench over SSH.

Each bench gets the test tools (git, pytest, pyserial), a `tester` user who may use serial ports, a folder for results that is cleaned up every day, and SSH login by key only.

## Try it without a real bench

You need Docker and Python 3.13 or newer. Two containers play the role of the benches.

```
pip install -r requirements.txt
./try-it/start.sh
ansible-playbook setup.yml
ansible-playbook check.yml
```

Run `ansible-playbook setup.yml` a second time and it reports `changed=0`. That is the main idea of Ansible: you describe how a computer should be, and it only does what is missing. If somebody changed a setting by hand, the next run puts it back.

`./try-it/stop.sh` removes the containers.

## The files

- `inventory.yml`: the list of benches. Bench 2 has a small disk, so it keeps results for 7 days and not 30.
- `group_vars/benches.yml`: the normal settings for all benches
- `setup.yml`: the steps
- `check.yml`: tests a finished bench. For example, it puts down an old and a new result file, runs the cleanup and checks that only the new one is left.
- `templates/` and `files/`: the files that are copied to the benches

GitHub Actions runs all of this on every push, including the check that a second run changes nothing.

## Limits

Written for Ubuntu 24.04 and tested only on containers, not on a physical bench. The user on the benches needs sudo rights without a password. Before using it on a real computer, log in with your key once to be sure it works, because password login is switched off.
