#!/usr/bin/env bash
docker inspect independent-verification-of-rayls-sovereign-and-private-network-privacy-node-a-1 \
  --format '{{range $name, $_ := .NetworkSettings.Networks}}{{$name}}{{"\n"}}{{end}}'
