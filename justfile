# Common commands. `just` with no target lists them.

[private]
default:
    @just --list

# Build, then play a game in a window
play rom:
    mkdir -p build
    blood build snes.cli.play.main --release -o build/play
    ./build/play "{{rom}}"

# Build, then run a game without a window
run *args:
    mkdir -p build
    blood build snes.cli.run.main --release -o build/run
    ./build/run {{args}}

# Unit tests
test:
    blood test
