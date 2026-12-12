# GPT-chan

GPT-chan is a silver dragon girl for Codex Desktop. She blinks, naps with a cup of tea, writes code at alarming speed, and panics with an **ERR!** when builds break.

| Idle | Waving | Jumping | Waiting |
| :---: | :---: | :---: | :---: |
| ![Blinking and breathing](docs/images/idle.webp) | ![Waving with a Hi bubble](docs/images/waving.webp) | ![Jumping beside a heart](docs/images/jumping.webp) | ![Dozing with a cup of tea](docs/images/waiting.webp) |

| Coding | Failed | Review |
| :---: | :---: | :---: |
| ![Typing on a laptop](docs/images/running.webp) | ![Hands on her head in panic beneath an ERR! bubble](docs/images/failed.webp) | ![Giving a thumbs-up beneath an LGTM bubble](docs/images/review.webp) |

Open [preview.html](preview.html) from your downloaded copy to try all nine animations and the 16 pointer directions offline. The [contact sheet](docs/images/contact-sheet.png) shows every cell, including transparent padding cells.

## Install

Download and extract the repository, then open a terminal in the extracted folder. Use a Codex Desktop build that supports local custom pets with v2 sprite sheets.

### macOS and Linux

```sh
sh ./install.sh
```

### Windows PowerShell

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\install.ps1
```

Both installers honor `CODEX_HOME` and preserve any existing `gpt-chan` installation under `pet-backups/`.

If ChatGPT Desktop has already migrated GPT-chan to your account, update that existing pet’s artwork and description through the Pets service. Reinstalling the local package leaves the account copy in place.

### Manual installation

1. Create a folder named `gpt-chan` inside your Codex pet directory.
2. Copy `pet.json` and `spritesheet.webp` directly into that folder.
3. Reopen Codex Desktop if it was already running, then choose **GPT-chan** in the pet picker.

| Environment | Install folder |
| --- | --- |
| macOS or Linux | `~/.codex/pets/gpt-chan/` |
| Windows | `%USERPROFILE%\.codex\pets\gpt-chan\` |
| Custom Codex home | `<CODEX_HOME>/pets/gpt-chan/` |

## States

| Row | State | Frames | Action |
| --- | --- | ---: | --- |
| 0 | Idle | 6 | A quiet blink and a subtle tail sway. |
| 1 | Running right | 8 | Tiny strides toward screen-right. |
| 2 | Running left | 8 | Tiny strides toward screen-left. |
| 3 | Waving | 4 | A cheerful “Hi!” |
| 4 | Jumping | 5 | A hop with a heart. |
| 5 | Failed | 8 | Hands on her head in panic beneath an “ERR!” bubble |
| 6 | Waiting | 6 | Half a cup of tea and a quick nap. |
| 7 | Running | 6 | Rapid typing on a slim laptop. |
| 8 | Review | 6 | A thumbs-up and “LGTM.” |
| 9–10 | Look | 16 | Clockwise from straight up in 22.5° steps. |

The atlas is a 1536 × 2288 lossless RGBA WebP with 192 × 208 cells.

## License

[MIT](LICENSE) © 2026 OrangeOrcaDraws.

GPT-chan is an unofficial fan project. OpenAI and Codex are trademarks of their respective owners. Character concept inspired by ZipZipPipe & the LLM-chan community (CC BY-NC-SA 4.0).
