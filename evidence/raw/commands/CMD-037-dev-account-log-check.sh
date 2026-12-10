#!/usr/bin/env bash
docker logs rayls-experiment-01-dev 2>&1 |
  grep -iE 'funded|dev account|prefund|pre-fund|account address|chain-id' |
  tail -12
