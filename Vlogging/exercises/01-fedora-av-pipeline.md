# Exercise 01: Fedora AV Pipeline Verification

## Objective
Verify codecs, hardware encoding, PipeWire audio routing, and `.mkv` recording with auto-remux on Fedora.

## Gates

### 1. Encoder Check
Confirm `h264_nvenc` is available and performs a real encode:

~~~sh
ffmpeg -encoders | grep -E "nvenc|vaapi|x264"
ffmpeg -f lavfi -i testsrc2=size=1920x1080:rate=60 -t 5 -c:v h264_nvenc -f null -
~~~

### 2. PipeWire & 3-Track OBS Setup
1. Check audio nodes in `helvum`.
2. Add a **Screen Capture (PipeWire)** source in OBS.
3. Assign audio sources across Track 1 (Mix), Track 2 (Røde Podcaster mic), and Track 3 (Desktop / game audio) with levels clear of clipping.

### 3. Short Capture & Stream Check
1. Set OBS recording output to `mkv` with **Automatically remux to mp4** enabled.
2. Record a short 15-second clip with motion, mic speech, and desktop/game audio.
3. Inspect the output file:

~~~sh
ffprobe -v error -show_streams -show_format test-capture.mp4
~~~

## Log
* Date:
* Encoder used:
* Notes / fixes:
