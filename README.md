# Krig Miner Docker

Automatically builds and publishes the latest release of [Kryptex Krig Miner](https://github.com/kryptex/krig-miner) as a Docker image.

## Docker Image

**Docker Hub:** `homelessdreamer/krig-miner`

Tags:
- `latest` — latest released version
- Version tags — specific miner releases

## Usage

```bash
docker run --rm --gpus all homelessdreamer/krig-miner:latest \
  --url stratum+ssl://prl-eu.kryptex.network:8048 \
  --user YOUR_WALLET/WORKER
```

On Vast.ai, the image automatically replaces `WORKER` with that instance's ID (`CONTAINER_ID`). The wallet portion stays unchanged. If the ID is not available, the supplied worker name is used as-is.

## Automatic Updates

GitHub Actions periodically checks for new Krig Miner releases. When a new version is available, it automatically builds and publishes the Docker image to Docker Hub.

## Upstream

https://github.com/kryptex/krig-miner
