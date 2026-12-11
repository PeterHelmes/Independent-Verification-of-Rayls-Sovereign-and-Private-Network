docker run --rm \
  --network rayls-experiment-03_default \
  -w /parfin/rayls-privacy-contracts \
  -e PNH_RPC_URL=http://private-hub:3445 \
  --entrypoint node \
  public.ecr.aws/w0k9o1t3/rayls-demo/rayls-contracts:latest \
  -e '
const { ethers } = require("ethers");

async function main() {
  const provider = new ethers.JsonRpcProvider(process.env.PNH_RPC_URL);
  const artifact = require("./out/ParticipantStorageV1.sol/ParticipantStorageV1.json");
  const iface = new ethers.Interface(artifact.abi);

  const hashes = [
    "0xdbd838db3bbfdb97659b3d62633d5b47df2608d15c5d25aa47f2791a10254bd2",
    "0xcb894dc83d06e0023f49e271fa456704cf7748fdc3521ed33a713679e93e527d"
  ];

  for (const hash of hashes) {
    const receipt = await provider.getTransactionReceipt(hash);
    if (!receipt) throw new Error("Receipt not found: " + hash);

    console.log("\nTRANSACTION:", hash);
    console.log("Block:", receipt.blockNumber);
    console.log("Block hash:", receipt.blockHash);
    console.log("Transaction index:", receipt.index);
    console.log("Receipt status:", receipt.status);
    console.log("Gas used:", receipt.gasUsed.toString());

    for (const log of receipt.logs) {
      if (log.address.toLowerCase() !== "0x162a433068f51e18b7d13932f27e66a3f99e6890") continue;
      try {
        const event = iface.parseLog(log);
        if (event) console.log("Contract event:", event.name, event.args.toString());
      } catch {
        console.log("Unparsed contract log:", log.topics[0]);
      }
    }
  }
}

main().catch(error => {
  console.error(error);
  process.exit(1);
});
'
