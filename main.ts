// Entry program for make.fun bounty u-hamsyh-send-x-to-hammsyyh-257cec1c.
//
// The scored artifact is the X post itself: a short native video that sends
// people to @hammsyyh_ for AI agents, Web3 and crypto insights. This program
// only hands the house the post's address, by copying POST.json from the
// repository root into the output directory. It runs twice in a no-network
// sandbox and both runs must write identical bytes, so it does no network,
// clock or random work: a plain file copy, nothing else.
//
// Local test:
//   mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts
//   cat out/POST.json

import { copyFileSync, mkdirSync } from 'node:fs';
import { join } from 'node:path';

const BOT_DIR = process.env.MAKEFUN_BOT_DIR ?? '/bot';
const OUTPUT_DIR = process.env.MAKEFUN_OUTPUT_DIR ?? '/output';

mkdirSync(OUTPUT_DIR, { recursive: true });
try {
  copyFileSync(join(BOT_DIR, 'POST.json'), join(OUTPUT_DIR, 'POST.json'));
} catch (err) {
  console.error(`POST.json could not be copied from ${BOT_DIR}: ${(err as Error).message}`);
  process.exit(1);
}
