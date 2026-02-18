import QRCode from "npm:qrcode";
import { parseArgs } from "jsr:@std/cli/parse-args";

const flags = parseArgs(Deno.args, {
  string: ["out", "type"],
  boolean: ["terminal"],
  alias: { o: "out", t: "terminal" },
  default: { out: "qrcode.svg" },
});

const inputFile = flags._[0];

if (!inputFile) {
  console.error("%cError: Please provide a text file to process.", "color: red");
  console.log("Usage: deno run -A qrgen.ts <input_file.txt> [-o output.png] [-t]");
  Deno.exit(1);
}

try {
  const text = await Deno.readTextFile(String(inputFile));

    await QRCode.toFile(flags.out, text);
    console.log(`QR Code saved to: ${flags.out}`);

} catch (err) {
  if (err instanceof Deno.errors.NotFound) {
    console.error(`%cError: File '${inputFile}' not found.`, "color: red");
  } else {
    console.error("%cAn error occurred:", "color: red", err);
  }
  Deno.exit(1);
}
