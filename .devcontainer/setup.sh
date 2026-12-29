#!/usr/bin/env bash
set -euo pipefail

rattle_commit=3237c1496bb7566637d2bacf51c67d8c984d4e56
bazelisk_url=https://github.com/bazelbuild/bazelisk/releases/download/v1.31.0/bazelisk-linux-amd64
bazelisk_sha256=37c6c243a5a0d2cb6a16a74012c108c47ae9eb5c0455251881e66e7f393a4ce1
compiler_url=https://github.com/discordRT/discord.rt/releases/download/rattle-compiler-0.1.0/rattle-compiler.tar.gz
compiler_archive_sha256=0d1ad47ebce24fcaeec300d4c5682cafdac55e09aa35e29ea3e259f042005df5
compiler_sha256=f33002fbf311d44a0c1d4df229dbcbed5bdb06e401a992fb12f615fdc35747e0

workspace=$(cd "$(dirname "$0")/.." && pwd)
rattle_home=$(dirname "$workspace")/rattle
compiler=$rattle_home/rattle/build/rattle

as_root() {
  if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi
}

if [ "$(uname -m)" != x86_64 ] || ! grep -q avx2 /proc/cpuinfo; then
  echo "Rattle needs an x86-64 processor with AVX2." >&2
  exit 1
fi

missing=
for tool in gcc curl git; do
  command -v "$tool" > /dev/null || missing=yes
done
if [ -n "$missing" ]; then
  as_root apt-get update
  as_root apt-get install -y --no-install-recommends build-essential curl ca-certificates git
fi

if ! command -v bazel > /dev/null; then
  curl -fsSL -o /tmp/bazelisk "$bazelisk_url"
  echo "$bazelisk_sha256  /tmp/bazelisk" | sha256sum -c -
  as_root install -m 0755 /tmp/bazelisk /usr/local/bin/bazel
  rm -f /tmp/bazelisk
fi

if [ ! -d "$rattle_home/.git" ]; then
  as_root mkdir -p "$rattle_home"
  as_root chown "$(id -u):$(id -g)" "$rattle_home"
  git init -q "$rattle_home"
  git -C "$rattle_home" remote add origin https://github.com/anthropics/rattle.git
  git -C "$rattle_home" fetch -q --depth 1 origin "$rattle_commit"
  git -C "$rattle_home" checkout -q FETCH_HEAD
fi

if ! echo "$compiler_sha256  $compiler" | sha256sum -c - > /dev/null 2>&1; then
  mkdir -p "$rattle_home/rattle/build"
  curl -fsSL -o /tmp/rattle-compiler.tar.gz "$compiler_url"
  echo "$compiler_archive_sha256  /tmp/rattle-compiler.tar.gz" | sha256sum -c -
  tar -xzf /tmp/rattle-compiler.tar.gz -C "$rattle_home/rattle/build"
  mv "$rattle_home/rattle/build/rattle-bin" "$compiler"
  chmod +x "$compiler"
  rm -f /tmp/rattle-compiler.tar.gz
  echo "$compiler_sha256  $compiler" | sha256sum -c -
fi

echo "Rattle is ready in $rattle_home"