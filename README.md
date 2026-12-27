# feynbox

Alpine dev container for feynman, run with Podman Compose. The repo is
mounted at `/feynbox`, and a shell is one command away.

## Setup

Things needed before first use:

- `podman` (tested with 6.2.1)
- `podman-compose` (tested with 1.6.0) — `podman compose` also works, it
  delegates to the same tool
- `catatonit` — provides the init process (`init: true` in
  `compose.yaml`); usually installed as a podman dependency

Build the image (Alpine + Node.js/npm + latest `pi` and `feynman`
from npm, see `Containerfile`):

```bash
podman-compose build
```

Re-run the build to pick up the latest `pi`/`feynman` versions or
base-image updates. Anything not baked into the image can still be
installed ad hoc with `apk add` inside the container.

### Credentials

Set credentials, API keys, etc., in `.env`. Avoid storing raw API keys directly in the file. Instead, use a secret manager to load them at runtime, and set the container .env as:

```
MY_API_KEY=${MY_API_KEY}
```

## Usage

Start the container and get a terminal attached right away:

```bash
podman-compose up
```

Exit the shell to stop the container; run `podman-compose up` again to
restart and reattach.

Keep the container running in the background and open shells in it:

```bash
podman-compose up -d
podman exec -it feynbox sh
```

Stop and remove everything (container and network):

```bash
podman-compose down
```

### Notes

- Files written in the container are owned by your host user (rootless
  Podman maps container root to your UID), so no `chown` is needed.
- Tools installed with `apk add` live in the container's writable
  layer: they survive `exec` sessions but are lost when the container
  is recreated (`down` + `up`, image or config change). To keep them,
  commit the container (`podman commit feynbox <image>`) and point
  `image:` at it, or add a Dockerfile at that point.
- `compose.yaml` sets `stdin_open`/`tty` (so `up` gets a real TTY),
  `init: true` (catatonit as PID 1 for signal forwarding and zombie
  reaping), and `command: sh` (the process the terminal attaches to).
- `~/.feynman` and `~/.pi` are mounted read-write at `/root`, so
  feynman's settings/sessions and the bundled pi's auth storage are
  shared with the host instead of starting fresh in the container.

## License

Copyright 2026 [Joel Jucá](https://joeljuca.com)

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
