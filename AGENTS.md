# AGENTS.md

Open Revisualizer: a static three.js + Spark viewer (`web/`) for 3D Gaussian splat scenes reconstructed from a real
drive, plus GPU training (`train/`), generative re-rendering (`gen/`) and research notes (`docs/`).
An independent open-source project. Not affiliated with, or endorsed by, Tesla or any other car maker.

<!-- logicpacks:start -->
## LogicPacks: how to run and change this repo
Run: `uvx logicpacks@latest add github.com/Tech-Realm/open-revisualizer --clone` (no account), or
`bash tools/fetch_assets.sh && python3 -m http.server 8080 --directory web`. No API keys. Rules: `.logicpacks/rules.yaml`.
- Protected: `web/scenes/av2-miami-turn/**` (no-touch): Argoverse 2 derived data, CC BY-NC-SA 4.0. Fetched by `tools/fetch_assets.sh`, never committed.
- Maintainer review: `gen/**` (Difix3D+ non-commercial), `web/vendor/**`.
- Never add car-maker logos or trademarks to the UI or media.
- Super Skills: `scene-viewer` (`.logicpacks/skills/scene-viewer/SKILL.md`), `train-a-scene` (`.logicpacks/skills/train-a-scene/SKILL.md`).
- GPU work (train/, gen/, replicate/) runs on a rented GPU, never on a laptop.
<!-- logicpacks:end -->
