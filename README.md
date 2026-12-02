# whoami-stages

A Dockerfile with two stages for the real-runtime tests of Tenkai:

- `server`, the last stage, which Docker builds without `--target`. It has a `HEALTHCHECK`.
- `worker`, built with `--target worker`. It has no `HEALTHCHECK`.

Each one answers `{"service":"whoami-stages","stage":"<stage>"}` on port 8080.
