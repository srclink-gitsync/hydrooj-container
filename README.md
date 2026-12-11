# HydroOJ Docker Image

This repository contains Docker build files for [HydroOJ](https://github.com/hydro-dev/Hydro).

## Supported Features

The Docker image supports:

- Mounting configuration directories as read-only
- Automatically executing initialization scripts

## Volumes

| Directory                 | Container path     | Access                  | Purpose                                             |
| ------------------------- | ------------------ | ----------------------- | --------------------------------------------------- |
| Configuration             | `/etc/hydro`       | Read-only or Read-write | HydroOJ configuration files                         |
| Test data                 | `/data/file/hydro` | Read-write              | Test data storage                                   |
| Initialization scripts    | `/root/script.d`   | Read-write              | Scripts executed automatically at container startup |
| HydroOJ working directory | `/root/.hydro`     | Read-write(optional)    | Runtime data; mount a volume to persist it          |

## Ports

The container listens on port `8888` (TCP) by default.

## Usage

```bash
docker run -d \
  --name hydrooj \
  -p 8888:8888 \
  -v /host/hydro/etc:/etc/hydro:ro \
  -v /host/hydro/data:/data/file/hydro \
  -v /host/hydro/init:/root/script.d \
  -v /host/hydro/work:/root/.hydro \
  hydrooj
```
