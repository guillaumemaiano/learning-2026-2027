---
title: "AV Pipeline on Fedora"
author: "Guillaume Maiano"
orcid: "0009-0004-7782-1031"
date: "2026-12-10"
context: "Technical-Academic & Engineering Notes"
host: "Terra (Fedora)" # Which physical machine I use
# Most of the content in here is tied to my work and will mostly benefit me. If it is of use to anyone else, it's a benefit of writing it down ;)
---

# Fedora Audio/Video Capture Pipeline

## 1. Codec & Hardware Acceleration Layer
Fedora omits patent-encumbered codecs by default. Restoring full hardware-accelerated encoding and decoding requires RPM Fusion repositories and replacing `ffmpeg-free`.

### Enable RPM Fusion and Swap FFmpeg
~~~sh
sudo dnf install \
  https://mirrors.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm \
  https://mirrors.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm

sudo dnf swap ffmpeg-free ffmpeg --allowerasing
sudo dnf install @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin
~~~

### Encoder Verification
Check which hardware and software encoders are exposed to FFmpeg and OBS:
~~~sh
ffmpeg -encoders | grep -E "nvenc|vaapi|qsv|x264"
ffmpeg -hide_banner -h encoder=h264_nvenc
ffmpeg -hide_banner -h encoder=h264_vaapi
~~~

* **NVIDIA (`h264_nvenc` / `hevc_nvenc`):** Requires a compatible NVIDIA GPU, proprietary driver and NVENC support, so NVENC sessions initialize without falling back to software `x264` (CUDA Toolkit installation is not inherently required for NVENC encoding).
* **AMD / Intel (`h264_vaapi` / `hevc_vaapi`):** Relies on Mesa VA-API drivers and `/dev/dri/renderD128` permissions.

~~~sh
sudo dnf install libva-utils
vainfo
~~~

## 2. Wayland Screen Capture & PipeWire Audio

Fedora sessions run on Wayland by default, which isolates windows and monitors unless mediated through desktop portals.
When running a Wayland session, use Screen Capture (PipeWire) in OBS.

### Inspect available DRM devices

```sh
ls -l /dev/dri/
```

* **Screen Capture:** In OBS Studio, use **Screen Capture (PipeWire)** rather than X11 capture. Approve the `xdg-desktop-portal` prompt when selecting a monitor or window.
* **Audio Routing:** PipeWire handles audio graphs on Fedora. Use `helvum` or `qpwgraph` to inspect and connect audio nodes cleanly without fighting PulseAudio compatibility shims.
* **Track Isolation:** Separate microphone input, desktop/application audio, and mix tracks across distinct OBS audio tracks so editing does not require fighting a baked-in stereo downmix.

## 2. Native Capture & Audio Routing
Install `obs-studio`, `v4l2loopback`, and `helvum` via `dnf` rather than Flatpak so OBS talks directly to PipeWire and local devices without sandbox permission friction.

~~~sh
sudo dnf install obs-studio v4l2loopback helvum
~~~

* **Screen capture:** Use **Screen Capture (PipeWire)** in OBS on Wayland and approve the portal prompt.

* **Audio graph & tracks:** Use `helvum` to wire PipeWire nodes, then split recording across three OBS tracks:
  * Track 1: Mix
  * Track 2: Røde Podcaster microphone
  * Track 3: Desktop / game audio

## 3. Recording Format & Remux Safety

* Record to **Matroska (`.mkv`)** and enable **Automatically remux to mp4** in OBS advanced recording settings if MP4 compatibility is needed so an interruption leaves your captured frames intact up to the last flushed packet, rather than writing directly to `.mp4` during live capture. MKV is more resilient to interrupted recordings because it does not require the same finalization process as conventional MP4.
* Automatic remuxing occurs after a successful recording stop. It does not provide crash protection: if OBS crashes or the machine loses power, remuxing may never happen.
* Retain the original MKV until the remuxed MP4 has been verified.

## 4. Pipewire and Microphones

`Helvum` is a visual patchbay for PipeWire: it shows which audio sources are connected to which destinations and lets me rewire them. For a mic plus all desktop audio on separate tracks, OBS is enough. Add an Audio Input Capture (like my Røde) and an Audio Output Capture, then assign their tracks under Advanced Audio Properties. Also enable those tracks in the recording output settings.

It becomes useful if one wants to:
- isolate one application, such as game audio without browser or chat sounds
- debug a silent or wrong source
- build unusual routings, such as sending one source to several places

`qpwgraph` does the same job