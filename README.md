# GizmoXR

**GX95 Developer Preview · Experimental Xbox VR · Developed by Melvin Rodriguez**

GizmoXR is an open-source experimental virtual reality project that brings stereoscopic VR and head tracking to a modified version of SuperTuxKart running on Xbox Series X in Developer Mode.

The Xbox renders the game and streams H.264 video over the local network. A Meta Quest headset receives the video through OpenXR and sends head-tracking information back to the Xbox.

The Windows PC is used for building and deploying the applications, rather than rendering gameplay.
## 🎮 SuperTuxKart VR – 30-Kart Race

**December 31, 2026 – Xbox Series X VR Gameplay**

[![GizmoXR SuperTuxKart VR](https://img.youtube.com/vi/_ofQRa04y1Y/hqdefault.jpg)](https://youtu.be/_ofQRa04y1Y)

▶️ **[Watch gameplay on YouTube](https://youtu.be/_ofQRa04y1Y)**

### Demonstrated features

- Xbox Series X rendering
- 30 simultaneous karts (29 AI opponents)
- Stereoscopic 3D rendering
- Real-time head tracking
- Meta Quest 3 streaming
- Xbox controller support
- No gaming PC required during gameplay

---

## 🎮 Quake III Arena VR — Work in Progress

**December 26, 2026 — Experimental gameplay demonstration**

GizmoXR development has expanded beyond SuperTuxKart to include Quake III Arena running directly on Xbox Series X in Developer Mode through a custom UWP port.

### Gameplay demonstration

[![GizmoXR Quake III Arena VR](https://img.youtube.com/vi/iapiheHp0e0/hqdefault.jpg)](https://youtu.be/iapiheHp0e0)

▶️ **[Watch gameplay on YouTube](https://youtu.be/iapiheHp0e0)**

### Currently working
- Xbox Series X rendering
- Stereoscopic 3D rendering
- Real-time OpenXR head tracking
- Meta Quest 3 streaming
- Xbox controller support
- Online multiplayer gameplay

### Under development
- Performance optimization
- Latency reduction
- Image quality improvements
- HUD scaling and positioning

The Quake III Arena port is currently experimental and is not included in the GX95 public release.

Special thanks to Pieter Levels, the Q3JS project and the ioquake3 community.

---

## Project preview

![GizmoXR startup panel](GX88-Preview.png)

*Startup interface from the earlier GX88 development build.*

## Headset setup

![GizmoXR Quest 3 wired Ethernet setup and Xbox controller](headset-setup.webp)

## Current release — GX95

Both GX95 components have been built from the prepared release source and successfully tested together on Xbox Series X and Meta Quest 3.

| Component | Source repository | Tested revision |
| --- | --- | --- |
| Xbox game and VR sender | [GizmoXR-SuperTuxKart](https://github.com/melviner29-png/GizmoXR-SuperTuxKart) | `40cc2a804` |
| Meta Quest OpenXR receiver | [GizmoXR-Quest](https://github.com/melviner29-png/GizmoXR-Quest) | `bacf8e8` |
## Latest Development Progress — December 31, 2026

GizmoXR development has expanded beyond the original GX95 public preview.

### Recent achievements

- SuperTuxKart VR with 30 simultaneous karts
- Experimental Quake III Arena VR port
- H.264 and H.265 (HEVC) hardware encoding
- 1920×1080 and 1984×1116 streaming support
- Asynchronous GPU readback with triple buffering
- Reusable frame buffers
- Synchronized headset tracking
- GPU rotational reprojection
- Wired Ethernet and Wi-Fi streaming
- Experimental controller tracking

### Performance — Quake III Arena GX158

- 45 FPS streaming target
- Approximately 42 FPS median during sampled stereo gameplay
- Approximately 71% reduction in median pixel copy time compared with GX157

These results are experimental and may vary with gameplay and network conditions.

The public GX95 source release remains available below. Newer development builds are undergoing testing.
## Features

- Stereoscopic VR rendering on Xbox Series X.
- Head-tracked in-game camera.
- H.264 video streaming over a local network.
- OpenXR headset integration.
- Xbox controller support.
- Automatic connection and reconnection demonstrated in earlier development builds.
- No external gaming PC required for gameplay rendering.

## Tested hardware

- Xbox Series X in Developer Mode.
- Meta Quest 3.
- Powered USB-C Ethernet adapter.
- Xbox controller.
- Windows PC for development and deployment.

Earlier development builds also ran on Meta Quest Pro.

## Build and installation

This is a source-only developer preview.

- [Xbox build instructions](https://github.com/melviner29-png/GizmoXR-SuperTuxKart/blob/main/BUILD-GIZMOXR.md)
- [Quest build instructions](https://github.com/melviner29-png/GizmoXR-Quest/blob/main/BUILD-GIZMOXR.md)

External dependencies, game assets, development tools and signing certificates must be obtained separately.

Independent clean-machine build reproducibility has not yet been verified.

## Current limitations

GizmoXR is an experimental prototype, not a finished consumer product.

- Requires a modified game running in Xbox Developer Mode.
- Does not convert existing retail Xbox games into VR.
- Does not capture the Xbox dashboard.
- Direct Xbox-to-headset USB connectivity remains unresolved.
- Latency, image quality and reprojection require further development.
- Wi-Fi performance, headset audio and GX95 Quest Pro compatibility require additional verification.
- Currently supports one active headset.

## Network and diagnostic privacy

Use an isolated, trusted local network.

The prototype uses UDP port 9000 for tracking and TCP port 9002 for video. Do not expose these ports to the internet.

Discovery uses a challenge-response mechanism, but the prototype does not provide end-to-end encryption or strong peer authentication.

Development logs may contain headset position, eye positions, interpupillary distance and timing information. Xbox diagnostics may save game images and depth buffers locally.

Review all diagnostic files before sharing them.

## Earlier alpha release

The original GX87/GX88 alpha patches remain available in this repository for historical reference:

- Xbox.patch
- Xbox-base.txt
- Quest.patch
- Quest-base.txt
- SHA256SUMS
- verify.sh

These files represent the earlier patch-based distribution, not the current GX95 source.

For current development, use the dedicated source repositories linked above.

## Project goals

GizmoXR explores the technical feasibility of developer-controlled VR experiences on Xbox hardware using existing consumer VR headsets.

The project welcomes collaboration, technical feedback and contributions from game developers, OpenXR developers and the wider Xbox and VR communities.

## Credits and acknowledgements

GizmoXR was developed by Melvin Rodriguez.

This project builds upon the work of:

- [SuperTuxKart](https://supertuxkart.net/) — the original open-source racing game.
- [caorthann-celt](https://github.com/caorthann-celt/stk-uwp) — SuperTuxKart UWP port.
- [The Khronos Group](https://github.com/KhronosGroup/OpenXR-SDK-Source) — OpenXR SDK and hello_xr sample.
- Irrlicht and the developers of the supporting open-source libraries.

**Research acknowledgement:** Thanks to [TheNayr](https://github.com/thenayr) for publishing [VIVR — VR for VI](https://github.com/thenayr/vivr) (GPL-3.0-or-later). Its discussion of depth-based stereo and rotational reprojection informed GizmoXR's early experiments.

## Licensing

The Xbox and Quest components retain their respective upstream licenses and applicable third-party notices.

See the individual source repositories for licensing information and [LICENSE.md](LICENSE.md) for the earlier patch distribution.

Game assets and external dependencies may have separate licensing requirements.

## Contributions and feedback

When reporting issues, please include:

- Headset model.
- Network connection type.
- Xbox and Quest build versions.
- Steps to reproduce the issue.

Remove personal information, network addresses and credentials from diagnostic logs.

## Disclaimer

GizmoXR is an independent community research and development project.

It is not affiliated with, endorsed by or certified by Microsoft, Xbox, Meta, Khronos or the SuperTuxKart project.

GizmoXR does not represent official Xbox VR support.

**Developed by Melvin Rodriguez · 2026**
