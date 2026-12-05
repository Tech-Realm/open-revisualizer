---
name: scene-viewer
description: How the Open Revisualizer browser viewer loads a splat scene, drives the chase camera and draws the HUD, and how to run it locally with no keys and no build step.
---
# Scene viewer

- Entry: `web/index.html` loads `web/revisualizer.js` (`createRevisualizer`, class `Revisualizer`) and `web/hud.js`.
- Scenes: `web/scenes/index.json` lists them; each scene folder follows `docs/SCENE_FORMAT.md`
  (background splat, per-actor splats, poses, camera frames).
- Run it: `bash tools/fetch_assets.sh` (scenes + car model are not in git), then `python3 -m http.server 8080 --directory web`, then open http://127.0.0.1:8080/.
  `logicpacks up` does the same. No API keys, no GPU.
- Embed it: see `docs/SDK.md` (`createRevisualizer({ scene, view, night })`).
- Media: `tools/capture.mjs` renders deterministic frames, `tools/make_gif.sh` turns them into the README GIF.
- Training a new scene needs a CUDA GPU (`train/README.md`); never run it on a laptop.
- Data licences: the demo scene is Argoverse 2 (CC BY-NC-SA 4.0); `gen/` frames are non-commercial (Difix3D+).
