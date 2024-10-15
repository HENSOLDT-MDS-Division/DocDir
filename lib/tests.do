#!/bin/sh
exec nix-instantiate --eval --strict ./tests.nix
