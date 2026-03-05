# Synopsys DC 2016 (Design Compiler) + SCL (FlexLM) in Docker

This repository builds and runs Synopsys DC 2016 inside an Ubuntu 16.04 container,
with a FlexLM license server option.

## Required folder structure

From the repo root, you should have:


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


### License file
Place your license file here:

- `./licenses/Synopsys.dat`

It will be mounted into the container at `/licenses/Synopsys.dat`.

### Project workspace
Put your lab/project content here:

- `./project/`

It will be mounted into the container at:

- `/home/synopsys/work`

---

## Build the image

### Docker (recommended)
```bash
docker build -t synopsys-dc-2016 .
```

## Run on macOS Apple Silicon (Rosetta)

Synopsys DC 2016 binaries are x86_64. On Apple Silicon (M1/M2/M3), run the container as `linux/amd64`.

### 1) Enable Rosetta support in Docker Desktop

- Open Docker Desktop -> Settings -> Features in development.
- Enable `Use Rosetta for x86/amd64 emulation on Apple Silicon` (wording may vary by Docker Desktop version).
- Restart Docker Desktop.

### 2) Build amd64 image

```bash
docker buildx build --platform linux/amd64 --load -t synopsys-dc-2016 .
```

### 3) Run amd64 container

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
  synopsys-dc-2016
```

### 4) Docker Compose option

If you use Compose, set the service platform to `linux/amd64`:

```yaml
services:
  synopsys-dc:
    platform: linux/amd64
```
