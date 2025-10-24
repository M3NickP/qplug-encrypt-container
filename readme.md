# Q-SYS Plugin Encryption app container

This is used to encrypt a .qplug resulting in a .qplugx file.

> **IMPORTANT**: This was developed independently from and without the permission of Q-SYS. Q-SYS **CAN NOT** provide support for this tool or any issues that arise from using it. USE AT YOUR OWN RISK.

The source code is available at https://github.com/M3NickP/qplug-encrypt-container.

# Information

This container uses the official Q-SYS Plugin Encryption Tool from GitHub, but runs it with Wine inside a linux container.

By sticking to Linux, we can handle plugin encryption in most build pipeline tools without the need for a Windows container environment.

## Usage

1. create a directory for your plugins, in this example we'll use ./plugin
2. place your .qplug files in the directory
3. run the container

```bash
docker run -v ./plugin:/plugin avnickp/qplug-encrypt
```

4. the .qplugx files will be created in the same directory as the .qplug files.

## Detailed Usage

The container will scan for any files ending in .qplug in the container's/plugin directory and encrypt them.

The example above mounts the local ./plugin directory into the container's /plugin directory.

Currently nested folders are not supported, so make sure that all your plugins are in the same directory. 

No arguments or environment variables are required or supported.

## Contributing

If you find a bug or have a feature request, please open an issue.

If you want to contribute code, please fork the repository and create a pull request.

Please make sure to update the README.md with any changes you make.