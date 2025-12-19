#!/bin/bash
nvim --headless --noplugin -u tests/init.lua -c "PlenaryBustedDirectory tests {sequential = true}"
