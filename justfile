# Common commands. `just` with no target lists them.

# The Blood installer's folder, in case the shell does not have it on PATH.
export PATH := env_var("PATH") + ":" + env_var("HOME") + "/.blood/bin"

[private]
default:
    @just --list

# Same as play
dev rom="": (play rom)

# Build, then play a game in a window. Without a path, choose the file in a dialog
play rom="":
    mkdir -p build
    blood build snes.cli.play.main --release -o build/play
    ./build/play {{ if rom == "" { "" } else { quote(rom) } }}

# Build, then run a game without a window
run *args:
    mkdir -p build
    blood build snes.cli.run.main --release -o build/run
    ./build/run {{args}}

# Unit tests
test:
    blood test
