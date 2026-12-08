
# YSP-EVA - Local ARM64 Deployment

## Project

- Upstream: https://github.com/evanzhanggo/ysp-live
- Fork: https://github.com/1dok/ysp-eva
- Deployment branch: arm64-deploy
- Target device: OpenWrt router
- OS: iStoreOS
- Architecture: linux/arm64

## Network

- Network mode: host
- Python HTTP service: 0.0.0.0:8768
- Node.js engine: 127.0.0.1:18788
- M3U service: http://router:8768/
- Data directory: /app/data

## Docker Image

- Registry: ghcr.io
- Image: ghcr.io/1dok/ysp-eva
- Architecture: linux/arm64

## Persistent Data

- Host directory: ./data
- Container directory: /app/data

Do not delete the data directory during routine upgrades.

## Update Policy

- main tracks the upstream repository.
- arm64-deploy contains local deployment configuration.
- Review upstream changes before merging.
- Do not automatically deploy to the router.
- Build and publish ARM64 images through GitHub Actions.
- Import the published Docker archive on the router.

## Runtime Configuration

- YSP_LINKS_PER_DEVICE=4
- YSP_ZAP_DEBOUNCE=10
- YSP_ONLY_4K_DEVICE=1

## Port Allocation

| Service | Bind Address | Port | Purpose |
|---|---|---:|---|
| Python HTTP Service | 0.0.0.0 | 8768 | LAN-accessible HTTP service |
| Node.js Engine | 127.0.0.1 | 18788 | Internal engine service |
