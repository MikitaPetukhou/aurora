#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec /usr/bin/swift theme.swift restore "$@"
