docker run --rm \
  --network rayls-experiment-03_default \
  -v rayls-experiment-03_shared-config:/parfin:ro \
  -w /parfin/rayls-privacy-contracts \
  -e PRIVATE_KEY_SYSTEM="${PRIVATE_KEY_SYSTEM:?Set the local Anvil administrator key}" \
  -e PNH_RPC_URL=http://private-hub:3445 \
  -e PNH_CHAIN_ID=1337 \
  -e PNH_DEPLOYMENT_PROXY_REGISTRY=0x4A679253410272dd5232B3Ff7cF5dbB88f295319 \
  --entrypoint npx \
  public.ecr.aws/w0k9o1t3/rayls-demo/rayls-contracts:latest \
  hardhat grant-business-role \
  --role PRIVATE_NETWORK_OPERATOR \
  --account 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 \
  --chain pnh
