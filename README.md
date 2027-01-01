# pi-my-pick

One-shot installers for my commonly-used pi extensions.

## Why these?

These are the extensions I install on every machine. They don't depend on each
other — you could pick and choose — but together they cover the three things I
care about most: **write safety**, **Python ergonomics**, and **subagent
delegation**.

---

## Extensions

### `@jerryan/pi-pyvenv`

Transparently ensures every `python`, `python3`, `pip`, and `pip3` invocation
resolves to a virtual environment — never to the system Python. It activates
`.venv/` or `venv/` if one exists in the current directory, or falls back to a
shared user-level venv. The activation happens once at the Node.js process
level, so all child processes inherit it automatically. No command rewriting, no
tool interception.

**Why:** Agents love running `pip install` against the system Python. This makes
that impossible without the agent even knowing it's happening. Pure
infrastructure.

### `pi-mxc`

Sandboxes shell execution with Microsoft MXC — Bubblewrap on Linux,
ProcessContainer on Windows — and guards pi's `write` and `edit` tools so they
only touch the project root, the OS temp directory, or explicitly granted
paths. `request_write_access` and `revoke_write_access` manage extra writable
paths, persisted per project in `.pi-mxc.toml`.

**Why:** A single cross-platform replacement for both `pi-sanity` and
`pi-bash-wrap`. Normal work inside the project stays frictionless; anything that
needs to write elsewhere goes through an explicit, persistent grant. If MXC
cannot launch, the local shell runs unsandboxed with a footer warning instead of
blocking work.

### `pi-subagent-rev`

In-process subagent delegation with three tools: `delegate` (full-access
worker), `inspect` (write-restricted leaf), and `follow_up` (continue an
existing agent). `inspect` children run native shells inside MXC containers
whose filesystem policy allows writes only under the OS temp directory, denies
network access, and never falls back to an unsandboxed local shell.

It bundles `pi-modular-footer` and installs its footer host automatically,
powering a navigable footer list of live subagents. Because pi allows only one
custom footer, this replaces standalone footer-setting extensions.

**Why:** Replaces `pi-subagent-lite` with real MXC-contained write-restricted
inspection, plus a viewer and steering loop for managing multiple agents
without leaving the session. Delegate children are fully capable; inspect
children stay read-only on the project by construction.

---

## Usage

### Clone and run

#### macOS / Linux / WSL / Git Bash
```bash
bash install.sh
```

Project-local install instead of global:
```bash
bash install.sh -l
```

#### Windows (PowerShell)
```powershell
.\install.ps1
```

#### Windows (CMD)
```cmd
install.cmd
```

### One-liner (no clone)

#### macOS / Linux / WSL / Git Bash
```bash
curl -fsSL https://raw.githubusercontent.com/JerryAZR/pi-my-pick/main/install.sh | bash
```

Project-local:
```bash
curl -fsSL https://raw.githubusercontent.com/JerryAZR/pi-my-pick/main/install.sh | bash -s -- -l
```

#### Windows (PowerShell)
```powershell
iwr -useb https://raw.githubusercontent.com/JerryAZR/pi-my-pick/main/install.ps1 | iex
```

#### Windows (CMD)
```cmd
curl -fsSL https://raw.githubusercontent.com/JerryAZR/pi-my-pick/main/install.cmd -o %TEMP%\pi-install.cmd && call %TEMP%\pi-install.cmd && del %TEMP%\pi-install.cmd
```

---

## Why scripts instead of a package?

No real dependencies exist between these extensions. A script keeps the list
transparent, easy to edit, and avoids bundling headaches when you want to
add/remove one later.
