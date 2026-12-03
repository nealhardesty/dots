#!/bin/sh

docker run -d --restart=always --name zot -p 127.0.0.1:5000:5000 -v /var/lib/registry:/var/lib/registry ghcr.io/project-zot/zot:latest

sudo tailscale serve --bg http://127.0.0.1:5000

#tailscale serve status
echo available at: https://$(tailscale serve status --json | jq -r '.Web | keys[0]')
