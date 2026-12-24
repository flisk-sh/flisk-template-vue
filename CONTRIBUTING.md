# Contributing

This repository is a small working app that people copy, and a Flisk bring-your-own template. It is not an upstream release.

- Keep it small: it is a place to start, not a showcase. Run the commands under "Check it" in the README.
- Run the image locally with `docker build -t template .` and check the health path from `service.json`.
- Keep `service.json`, `README.md` and the `Dockerfile` in agreement (port, health path, check command).
- Sign off every commit (`git commit -s`) under the [Developer Certificate of Origin](https://developercertificate.org/).
- Pin base images by digest and commit the lockfile.
- Contribute to Flisk itself in [flisk-sh/flisk](https://github.com/flisk-sh/flisk-cli).
