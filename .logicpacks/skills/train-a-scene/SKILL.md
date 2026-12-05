---
name: train-a-scene
description: Turn an Argoverse 2 drive into a new Open Revisualizer scene on a rented GPU (drivestudio StreetGS), then export it to the web scene format.
---
# Train a scene

1. Read `train/README.md` end to end; it lists the exact versions that work (numpy 1.26, pytorch3d shim, gsplat arch).
2. Data: Argoverse 2 Sensor downloads from its public S3 bucket with no signup. Keep its CC BY-NC-SA 4.0 licence on
   anything derived from it.
3. Train on a rented CUDA GPU (a 4090 takes about 55 minutes for 30k iterations). Never on the Mac.
4. Export with the scripts in `train/`, then add the folder to `web/scenes/index.json`.
5. Check it in the viewer, then `node tools/capture.mjs` for a fresh GIF.
