"""Generates the pronunciation MP3s of the bundled Oxford word list.

Reads  assets/vocabulary/<level>.json
Writes assets/audio/vocabulary/<level>/<id>.mp3      (the word)
       assets/audio/vocabulary/<level>/<id>_ex.mp3   (the example sentence)

The app plays these files instead of the device text-to-speech engine, so the
learner never has to install or switch a TTS voice in the phone settings. A
missing file falls back to the device engine, so you may generate only part
of the list.

Uses Microsoft Edge neural voices through `edge-tts` (free, no API key,
needs internet while generating only).

Setup:
    pip install -r tools/requirements.txt

Usage (from the project root):
    python tools/generate_vocab_audio.py                  # all levels, words + examples
    python tools/generate_vocab_audio.py --levels a1 a2   # some levels
    python tools/generate_vocab_audio.py --no-examples    # words only (smaller app)
    python tools/generate_vocab_audio.py --force          # regenerate existing files
    python tools/generate_vocab_audio.py --voice en-GB-SoniaNeural --rate=-15%

Existing files are skipped, so re-running after an interruption resumes.
"""

from __future__ import annotations

import argparse
import asyncio
import json
import re
import sys
from pathlib import Path

try:
    import edge_tts
except ImportError:
    sys.exit("edge-tts is missing: pip install -r tools/requirements.txt")

ROOT = Path(__file__).resolve().parent.parent
WORDS_DIR = ROOT / "assets" / "vocabulary"
AUDIO_DIR = ROOT / "assets" / "audio" / "vocabulary"
LEVELS = ["a1", "a2", "b1", "b2", "c1"]


def spoken_word(word: str) -> str:
    """'account (v)' -> 'account', 'colour / color' -> 'colour, color'."""
    text = re.sub(r"\s*\([^)]*\)", "", word)
    text = re.sub(r"\s*/\s*", ", ", text)
    return text.strip()


async def synthesize(text: str, out: Path, voice: str, rate: str, retries: int = 4) -> None:
    tmp = out.with_suffix(".part")
    for attempt in range(1, retries + 1):
        try:
            await edge_tts.Communicate(text, voice, rate=rate).save(str(tmp))
            if tmp.stat().st_size == 0:
                raise RuntimeError("empty audio")
            tmp.replace(out)
            return
        except Exception as e:  # network hiccups / throttling
            if attempt == retries:
                tmp.unlink(missing_ok=True)
                raise RuntimeError(f"{out.name}: {e}") from e
            await asyncio.sleep(2 * attempt)


async def main() -> None:
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--levels", nargs="+", default=LEVELS, choices=LEVELS)
    p.add_argument("--voice", default="en-US-AriaNeural",
                   help="any voice from `edge-tts --list-voices` (default: en-US-AriaNeural)")
    p.add_argument("--rate", default="-10%", help="speed, e.g. -10%% (slower) or +0%%")
    p.add_argument("--no-examples", action="store_true", help="skip example sentences")
    p.add_argument("--force", action="store_true", help="overwrite existing files")
    p.add_argument("--jobs", type=int, default=8, help="parallel requests (default 8)")
    args = p.parse_args()

    tasks: list[tuple[str, Path]] = []
    for level in args.levels:
        entries = json.loads((WORDS_DIR / f"{level}.json").read_text(encoding="utf-8"))
        out_dir = AUDIO_DIR / level
        out_dir.mkdir(parents=True, exist_ok=True)
        for e in entries:
            tasks.append((spoken_word(e["w"]), out_dir / f"{e['id']}.mp3"))
            example = (e.get("ex") or "").strip()
            if example and not args.no_examples:
                tasks.append((example, out_dir / f"{e['id']}_ex.mp3"))

    todo = [t for t in tasks if args.force or not t[1].exists()]
    print(f"{len(tasks)} files, {len(tasks) - len(todo)} already exist, generating {len(todo)}"
          f" with {args.voice} ({args.rate})")

    sem = asyncio.Semaphore(args.jobs)
    done = 0
    failed: list[str] = []

    async def run(text: str, out: Path) -> None:
        nonlocal done
        async with sem:
            try:
                await synthesize(text, out, args.voice, args.rate)
            except RuntimeError as e:
                failed.append(str(e))
            done += 1
            if done % 50 == 0 or done == len(todo):
                print(f"  {done}/{len(todo)}", flush=True)

    await asyncio.gather(*(run(t, o) for t, o in todo))

    total = sum(f.stat().st_size for f in AUDIO_DIR.rglob("*.mp3"))
    print(f"Done. assets/audio/vocabulary = {total / 1_048_576:.1f} MB")
    if failed:
        print(f"{len(failed)} failed (re-run to retry):")
        for f in failed[:20]:
            print("  ", f)
        sys.exit(1)


if __name__ == "__main__":
    asyncio.run(main())
