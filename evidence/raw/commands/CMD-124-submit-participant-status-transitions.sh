docker run --rm \
  --network rayls-experiment-03_default \
  -v rayls-experiment-03_shared-config:/parfin:ro \
  -w /parfin/rayls-privacy-contracts \
  -e PNH_RPC_URL=http://private-hub:3445 \
  -e PARTICIPANT_OPERATOR_PRIVATE_KEY="${PARTICIPANT_OPERATOR_PRIVATE_KEY:?Set the local Anvil operator key}" \
  --entrypoint node \
  public.ecr.aws/w0k9o1t3/rayls-demo/rayls-contracts:latest \
  -e '
const { ethers } = require("ethers");

async function main() {
  if (!process.env.PARTICIPANT_OPERATOR_PRIVATE_KEY) {
    throw new Error("Set PARTICIPANT_OPERATOR_PRIVATE_KEY to the local Anvil operator key");
  }
  const provider = new ethers.JsonRpcProvider(process.env.PNH_RPC_URL);
  const wallet = new ethers.Wallet(
    process.env.PARTICIPANT_OPERATOR_PRIVATE_KEY,
    provider
  );

  const artifact = require("./out/ParticipantStorageV1.sol/ParticipantStorageV1.json");
  const contract = new ethers.Contract(
    "0x162a433068f51e18b7d13932f27e66a3f99e6890",
    artifact.abi,
    wallet
  );

  const chainId = 12345;

  async function getStatus() {
    const participants = await contract.getAllParticipants();
    const participant = participants.find(
      p => p.chainId.toString() === String(chainId)
    );
    if (!participant) throw new Error("Participant 12345 not found");
    return Number(participant.status);
  }

  async function updateAndVerify(status, label) {
    console.log("\nSubmitting:", label);
    const tx = await contract.updateStatus(chainId, status);
    console.log("Transaction hash:", tx.hash);

    const receipt = await tx.wait();
    if (!receipt || receipt.status !== 1) {
      throw new Error(label + " transaction failed");
    }

    const actual = await getStatus();
    console.log("Block number:", receipt.blockNumber);
    console.log("Receipt status:", receipt.status);
    console.log("Verified participant status:", actual);

    if (actual !== status) {
      throw new Error("On-chain status does not match requested status");
    }
  }

  console.log("Caller:", wallet.address);
  console.log("Participant chain ID:", chainId);

  const initial = await getStatus();
  console.log("Initial status:", initial);

  if (initial !== 1) {
    throw new Error("Expected ACTIVE (1); refusing to proceed");
  }

  await updateAndVerify(2, "ACTIVE -> INACTIVE");
  await updateAndVerify(1, "INACTIVE -> ACTIVE");

  console.log("\nFINAL RESULT: BOTH TRANSACTIONS CONFIRMED");
  console.log("Final participant status:", await getStatus());
}

main().catch(error => {
  console.error("\nEXECUTION ERROR:", error.shortMessage || error.message);
  process.exit(1);
});
'
