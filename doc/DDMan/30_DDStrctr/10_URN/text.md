Each DocDir item can be addressed by a persistent, globally unique DocDir name (URN), that is stored in the `name.txt` file, e.g.:

```{include=./name.txt}
```

To generate a new `name.txt` file containing a Universally Unique Indentifier (UUID) in Microsoft Windows, open PowerShell or the terminal integrated in Visual Studio Code, step to the folder, where the `name.txt` file shall be located and enter the following command:


    Set-Content -NoNewline -Path name.txt -Value ("urn:uuid:" + [guid]::NewGuid().ToString())

The corresponding command to use in Linux is:

    echo "urn:uuid:$(uuidgen)" > name.txt
