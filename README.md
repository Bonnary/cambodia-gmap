# cambodia-gmap

Lightweight Docker setup for serving Cambodia map tiles using an OpenStreetMap tile server image.

## Overview

This project builds a Docker image based on `overv/openstreetmap-tile-server:2.3.0`. It downloads a Cambodia OSM PBF (by default from Geofabrik), imports it into the tile server, and runs the tile service.

## Included files

- `Dockerfile` — builds the image and copies the entrypoint.
- `docker-entrypoint.sh` — downloads the PBF (if missing), runs the initial import, then starts the tile server.

## Environment variables

- `PBF_URL` — URL to the OSM PBF file (default set in `Dockerfile`).
- `PBF_FILE` — path inside the container where the PBF is stored (default `/data/region.osm.pbf`).

## Volumes

- `/data` — used to store the downloaded PBF and import markers. Mount a host folder to persist data and avoid re-downloading/importing.

## Ports

- The container exposes port `80` (tile server). Map it to a host port when running (e.g., `-p 8080:80`).

## Build

From the project root:

```bash
docker build -t cambodia-gmap .
```

## Run

Example (Linux/macOS):

```bash
mkdir -p data
docker run --rm -p 8080:80 -v "$PWD/data":/data cambodia-gmap
```

Example (Windows PowerShell):

```powershell
mkdir data
docker run --rm -p 8080:80 -v ${PWD}/data:/data cambodia-gmap
```

Notes:
- On first run the container will download the PBF from `PBF_URL` and run the import process; this may take significant time and CPU.
- To use a different PBF or a pre-downloaded file, set `-e PBF_URL=...` or mount a PBF into the `/data` volume and set `-e PBF_FILE=/data/yourfile.osm.pbf`.

## Entrypoint

The container uses `docker-entrypoint.sh`, which handles download/import and then runs `/run.sh run` from the base image.

## License

No license specified. Add a `LICENSE` file if needed.

## Questions or contributions

Open an issue or submit a PR with improvements.
