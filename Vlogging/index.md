---
title: "Vlogging on Fedora"
author: "Guillaume Maiano"
orcid: "0009-0004-7782-1031"
date: "2026-12-10"
context: "Technical-Academic & Engineering Notes"
host: "Terra (Fedora)" # Which physical machine I use
# Most of the content in here is tied to my work and will mostly benefit me. If it is of use to anyone else, it's a benefit of writing it down ;)
---

# Vlogging Pipeline on Fedora

Documentation and hands-on verification exercises for restoring a native Linux video recording, editing, and publishing pipeline on Fedora.

## Module Structure

| Module | Course Notes | Practical Exercise | Focus |
| :--- | :--- | :--- | :--- |
| 01 | `courses/01-fedora-av-pipeline.md` | `exercises/01-fedora-av-pipeline.md` | RPM Fusion codecs, GPU encoding (`nvenc`/`vaapi`), Wayland/PipeWire capture, and OBS `.mkv` remux safety |
| 02 | `courses/02-post-production-stack.md` | `exercises/02-post-production-stack.md` | Non-linear editing, proxy workflows, vocal/loudness mastering, and `ffmpeg` CLI helpers |
| 03 | `courses/03-channel-ops-and-assets.md` | `exercises/03-channel-ops-and-assets.md` | YouTube RTMPS/OAuth setup, repeatable graphic assets, and OBS profile/scene backup hygiene |

## Scope & Identity Note
* **Technical/Academic Scope:** Covers system configuration, reproducible CLI checks, audio/video signal routing, and post-production workflows.
* **Attribution:** Academic and technical-academic metadata uses Guillaume Maiano (`0009-0004-7782-1031`); creative/artistic works under other identities remain separate.