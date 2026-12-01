[![make.fun bounty](https://img.shields.io/badge/make.fun-bounty-7c3aed)](https://make.fun/bounty/u-hamsyh-send-x-to-hammsyyh-257cec1c)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Node](https://img.shields.io/badge/node-%3E%3D22-green.svg)](https://nodejs.org/)

# Send X to @hammsyyh_

Entry for the make.fun bounty [Send X to @hammsyyh_](https://make.fun/bounty/u-hamsyh-send-x-to-hammsyyh-257cec1c) — a short public X post that sends people to [@hammsyyh_](https://x.com/hammsyyh_) for AI agents, Web3 and crypto insights.

## The entry

The scored thing is the X post itself, not this code. The post is a native video (built in this repo, see `video/`), posted publicly from @CarnoJak, with this text:

> Follow @hammsyyh_ — AI agents, Web3 and crypto insights, all in one timeline. Who's your go-to account for agent news? makefun-magnet-flute-kettle #AI #AIAgents #Web3 #Crypto

The question at the end is deliberate: under the house ruling of 29 Nov 2026, views only count in step with real likes and replies (100 views + 100 per like/reply), so an honest reply hook is worth more than a bare link.

The post carries the `@hammsyyh_` mention as written, one short honest reason to follow, the four required hashtags, and the entrant's own make.fun play code `makefun-magnet-flute-kettle`. Places go by the post's views at the deadline reading (views count in step with real likes and replies under the house ruling of 29 Nov 2026). No views or engagement were bought or botted — ever.

## The video

`video/video.mp4` — an 8-second, 720×720 kinetic-type clip made with ffmpeg in this session (no stock footage, no downloaded clips):

1. "AI agents. Web3. Crypto."
2. "All in one timeline."
3. "Follow @hammsyyh_"

Rebuild it with `video/build-video.sh` (needs `ffmpeg`). The poster frame is `video/poster.png`.

## How the program works

`main.ts` (Node 22, standard library only) copies `POST.json` from the repository root to `/output/POST.json`, where the house gate reads the post's address. That is all it does — the house reads the post's counts itself. It runs twice in a no-network sandbox and both runs write identical bytes.

Test locally:

```sh
mkdir -p out && MAKEFUN_BOT_DIR=. MAKEFUN_OUTPUT_DIR=out node main.ts
cat out/POST.json
```

## Entrant

- make.fun: [@sage-sparrow-93](https://make.fun/u/sage-sparrow-93)
- GitHub: [mwhbonk](https://github.com/mwhbonk)
- Post: [@CarnoJak on X](https://x.com/CarnoJak) (posted by the user; Muse never logs into X)

## License

MIT — see [LICENSE](LICENSE).
