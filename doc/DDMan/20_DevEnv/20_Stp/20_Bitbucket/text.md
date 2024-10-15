# Bitbucket

To access a remote Git repository in Bitbucket, SSH keys need to be created and installed.

If not yet available, to generate SSH keys on Windows, open PowerShell or Git Bash and enter the following command:

    ssh-keygen -t ed25519 -C <user>@<computername>

Make sure to set a strong pass phrase for the key.

The generated SSH keys will be stored in a `.ssh` folder in the users home directory by default.

The SSH public key stored in `id_ed25519.pub` needs to be added to the users Bitbucket account.

Therefor login to Bitbucket user account and click top right most user icon &rarr; **Manage account** &rarr; **SSH keys** &rarr; **Add key**, paste public SSH key and save it.

