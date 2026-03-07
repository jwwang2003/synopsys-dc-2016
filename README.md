# Synopsys DC 2016 (Design Compiler) in Docker

<p align="center">
  <img src="images/synopsys.png" alt="Synopsys logo" width="320" style="vertical-align: middle;" />
  <span style="display: inline-block; margin: 0 16px; font-size: 28px; font-weight: 700; vertical-align: middle;">+</span>
  <img src="images/docker.png" alt="Docker logo" width="220" style="vertical-align: middle;" />
</p>

This repository builds and runs Synopsys DC 2016 inside an Ubuntu 16.04 container (using Docker),
with a FlexLM license server option.

Depending on how the installation files are configured, other Synopsys tools can also be installed:
- DC
- PT
- FM
- VCS
- Verdi
- SpyGlass

> **Educational use and risk notice**
> 
> This repository is provided for teaching and learning purposes only.
> Use and modify it at your own risk. 

## Folder structure

From the repo root, we have the following folder structure:

```
.
├── Dockerfile
├── docker-compose.yml
├── docker-entrypoint.sh
├── snpslmd-hack.c
├── package/
│ └── Installer/
│ └── ... (Synopsys installer files)
├── licenses/
│ └── Synopsys.dat
└── project/
└── ... (your working project files mounted into the container)
```

You can change the name and location of the project folder by modifying the docker compose file or docker commands.

### Installer files

The installer files are not provided here, please acquire them yourselves.

For version 2016, the installer files are placed like so inside of the `installer_files` folder:

![Synopsys logo](images/installer_files.png)

Pay attention to the `.spf` files, there must be in the root of the installer folder, and the docker file should point to the "installer folder" which is: `Installer3.2`. That folder should also contain a `.run` script. Refer to lines 97~117 in the docker file.

Note that the installation folder structure and process might be different for other versions. This specific version is `2016.03-SP1`, and the installer version is `3.2`.

### License file
Place your license file here:

- `./licenses/Synopsys.dat`

It will be mounted into the container at `/licenses/Synopsys.dat`.

> NOTE that the license file here is already valid for the current HW MAC & hostname. Please do not change it.

### Project workspace
Put your lab/project content here:

- `./project/`

It will be mounted into the container at:

- `/home/synopsys/work`


## Build the image

### Docker

Inside root, run the following docker command on a `x86` machine. Windows or Linux works just fine.

```bash
docker build -t synopsys-dc-2016:latest .
```

Here, we are building the image based on the commands in `Dockerfile`, and naming the image as `synopsys-dc-2016:latest`.

### For macOS Apple Silicon (not tested)

Synopsys DC 2016 binaries are x86_64. On Apple Silicon (M1/M2/M3), build and run the container as `linux/amd64`.

#### 1) Enable Rosetta support in Docker Desktop

- Open Docker Desktop -> Settings -> Features in development.
- Enable `Use Rosetta for x86/amd64 emulation on Apple Silicon` (wording may vary by Docker Desktop version).
- Restart Docker Desktop.

#### 2) Build amd64 image

```bash
docker buildx build --platform linux/amd64 --load -t synopsys-dc-2016 .
```

#### 3) Run the container as normal
- You can add an additional flag: `--platform linux/amd64`

## Running the container
There are a few things to keep in mind when running the container:
- Ensure that the MAC address is static and set as: `02:42:ac:11:00:02`
- There must be an `eth0` interface that has the MAC address
- The hostname also cannot change, it must be: `synopsys-host`
- A valid `Synopsys.dat` file must be inside of the licenses folder
- Upon the first start of the container, allow for **15-30s** for the license server to start up before any synopsys tools can be used
- `-e START_LMGRD=1` means the container will start the FlexLM license manager (`lmgrd`) automatically at startup.

### Pull pre-built image

```
docker pull [REDACTED]/synopsys-dc-2016:latest
docker tag [REDACTED]/synopsys-dc-2016:latest synopsys-dc-2016:latest
```

### Docker run commands by terminal

#### Bash / Zsh (Linux, WSL, Git Bash, macOS Intel)

```bash
docker run -it \
  --name synopsys-dc-2016 \
  --hostname synopsys-host \
  --mac-address 02:42:ac:11:00:02 \
  -p 27000:27000 \
  -v "$(pwd)/licenses:/licenses" \
  -v "$(pwd)/project:/home/synopsys/work" \
  -e START_LMGRD=1 \
  synopsys-dc-2016:latest \
  bash
```

#### Ubuntu (X11/GUI) [Untested]

On host, allow local Docker containers to access X11:

```bash
xhost +local:docker
```

Then run:

```bash
docker run -it \
  --platform linux/amd64 \
  --name synopsys-dc-2016 \
  --hostname synopsys-host \
  --mac-address 02:42:ac:11:00:02 \
  -p 27000:27000 \
  -v "$(pwd)/licenses:/licenses" \
  -v "$(pwd)/project:/home/synopsys/work" \
  -e START_LMGRD=1 \
  -e DISPLAY="$DISPLAY" \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  synopsys-dc-2016:latest \
  bash
```

#### WSL (X11/GUI via WSLg) [Tested]

```bash
docker run -it \
  --platform linux/amd64 \
  --name synopsys-dc-2016 \
  --hostname synopsys-host \
  --mac-address 02:42:ac:11:00:02 \
  -p 27000:27000 \
  -v "$(pwd)/licenses:/licenses" \
  -v "$(pwd)/project:/home/synopsys/work" \
  -e START_LMGRD=1 \
  -e DISPLAY="$DISPLAY" \
  -e WAYLAND_DISPLAY="$WAYLAND_DISPLAY" \
  -v /tmp/.X11-unix:/tmp/.X11-unix \
  -v /mnt/wslg:/mnt/wslg \
  synopsys-dc-2016:latest \
  bash
```

#### PowerShell (Windows)

```powershell
docker run -it `
  --name synopsys-dc-2016 `
  --hostname synopsys-host `
  --mac-address 02:42:ac:11:00:02 `
  -p 27000:27000 `
  -v "${PWD}/licenses:/licenses" `
  -v "${PWD}/project:/home/synopsys/work" `
  -e START_LMGRD=1 `
  synopsys-dc-2016:latest `
  bash
```

#### Other terminals (Windows CMD)

```cmd
docker run -it ^
  --name synopsys-dc-2016 ^
  --hostname synopsys-host ^
  --mac-address 02:42:ac:11:00:02 ^
  -p 27000:27000 ^
  -v "%cd%/licenses:/licenses" ^
  -v "%cd%/project:/home/synopsys/work" ^
  -e START_LMGRD=1 ^
  synopsys-dc-2016:latest ^
  bash
```

#### macOS Apple Silicon (M1/M2/M3) [Untested]

For GUI/X11 apps on macOS, install and start `XQuartz`, then run:

```bash
xhost +localhost
```

Use `DISPLAY=host.docker.internal:0` (Docker Desktop networking on macOS):

```bash
docker run -it \
  --platform linux/amd64 \
  --name synopsys-dc-2016 \
  --hostname synopsys-host \
  --mac-address 02:42:ac:11:00:02 \
  -p 27000:27000 \
  -v "$(pwd)/licenses:/licenses" \
  -v "$(pwd)/project:/home/synopsys/work" \
  -e START_LMGRD=1 \
  -e DISPLAY=host.docker.internal:0 \
  synopsys-dc-2016:latest \
  bash
```

### Docker Compose (start, then enter bash)

Use `docker compose up` to start the service, then exec into bash:

```bash
docker compose up -d
docker compose exec synopsys-dc-2016 bash
```

If you are on macOS Apple Silicon, add **platform** to `docker-compose.yaml`:

```yaml
services:
  synopsys-dc:
    platform: linux/amd64
    ...
```

## Demo

1. Place technology file(s) into `project/lib`
2. Place your files into project folder (when importing, make sure that **absolute paths** in the `compile.tcl` script are correct, please refer to the existing sample projects)
3. Start docker container and enter its `bash`
4. `cd` into the project folder and into your folder
5. Run `dc_shell`
6. Run tcl script to start flow: `source compile.tcl`


### Basic

![](./images/demo1.png)

### Running on macOS

![](./images/macos1.png)

### Running `design_vision` on WSL

![](./images/wsl_gui.png)

# References

- Inspiration for dockerized Synopsys tools: [GitHub](https://github.com/limerainne/Dockerize-EDA)
- Synopsys 2016 suite installation reference: [CSDN](https://blog.csdn.net/qq_33589780/article/details/108720685)
- BaiduNetdisk for Synopsys 2016: [百度网盘](https://pan.baidu.com/s/1mWxVQaiARlmwgBCzjeJj1w?pwd=ebyq)
- Patch regarding running a FlexLM License Server in a docker container: [serverfault](https://serverfault.com/questions/922532/running-flexlm-license-server-in-a-docker-container)
  - this is where the `snpslmd-hack.c` comes from
  - fixed the following error: `(snpslmd) Cannot open daemon lock file`
- ChatGPT
