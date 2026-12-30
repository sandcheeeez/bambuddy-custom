# Bambuddy, customized

An unofficial build of [Bambuddy](https://github.com/maziggy/bambuddy) (AGPL-3.0)
with a few extra features. Please don't report problems with this image to
Bambuddy.

| Patch | What it adds |
| --- | --- |
| `card-camera.patch` | A button on the Printers page that shows the live camera inside M/L/XL printer cards. Proposed upstream in [#2519](https://github.com/maziggy/bambuddy/issues/2519). |
| `live-activity-ring.patch` | A **Ring** progress style for Notify! Live Activities: print name, layer and finish time, and the percentage in a ring. It turns amber or red when the print needs attention. The picture is the provider's icon URL. |

- The workflow checks for a new stable release every 6 hours. It applies the
  patches in that order, runs their tests, and puts the result on top of the
  official image (arm64 only): `ghcr.io/sandcheeeez/bambuddy-custom:latest`.
- If a patch stops applying or a test fails, the run fails and `latest` stays as
  it was.
- To add a feature, add a patch and its name to the list in the workflow.
- To go back to the official build, set the image in `docker-compose.yml` to
  `ghcr.io/maziggy/bambuddy:latest`, then `docker compose pull && docker compose up -d`.
- `x2d-tile.png` is Bambuddy's X2D picture with a margin, so the tile's rounded
  corners don't cut it off.
