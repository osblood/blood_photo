# Headless OSchema RPC Service

Blood Photo ships as two binaries following the Hero one-binary Blood convention: **`hphoto`** (`server/`, zero GUI/GPU dependencies) provides the headless binary RPC daemon and CLI, while **`hphoto_ui`** (`ui/`) provides the native GPU PoraUI desktop editor.

## Running Headlessly

`hphoto` links no X11, Wayland, Vulkan, or EGL libraries, so it runs directly on headless Linux servers and containers. All standard Hero service lifecycle flags are built in via `command_line`:

```bash
hphoto --server                  # run foreground binary RPC daemon on ~/hero/var/sockets/local/blood_photo/rpc_bin.sock
hphoto --server test_photo       # run an isolated test instance on ~/hero/var/sockets/local/test_photo/rpc_bin.sock
hphoto --start                   # register and start under hero_proc
hphoto --status                  # check daemon liveness (exit 3 when stopped)
hphoto --logs -n 100             # tail recent logs
hphoto --stop                    # gracefully stop on SIGTERM and remove socket
hphoto --meta                    # print embedded service metadata and OSchema contract
hphoto --version                 # print version and Git commit hash
```

`hero_router` automatically exposes every binary RPC method over JSON-RPC and MCP without any HTTP or JSON server code inside `hphoto`.

## Embedded Metadata and Verification

`make gen` packs all files under `services/blood_photo/` into `server/gen/carried.*`, allowing `hero_router` and `hphoto --meta` to inspect schemas and intents straight from the compiled binary without a repository checkout.

Verify code generation, in-process RPC unit tests, and headless binary linking:

```bash
make gen          # regenerate server/gen/*_api.blood and server/gen/carried.*
make test-server  # run all 4 OSchema domains end-to-end against std.sys.MemFs
make release      # build optimized headless target/hphoto
ldd target/hphoto # confirm zero GUI/Vulkan/X11 shared library dependencies
```

!!oschemas path:../../services/blood_photo/oschemas order:document,layer,edit,system name:'OSchema Contract Domains'
