# Warcraft Rumble local asset dump

This dump was extracted from an APKPure XAPK bundle and its nested Android split APKs.

## Scope

- Package: `com.blizzard.arc`
- Version: `16.53.0`
- Source XAPK: `Warcraft Rumble_16.53.0_APKPure.xapk`
- Nested APKs: `work/extracted/xapk/*.apk`
- Decoded Unity exports: flat top-level folders in this dump

## Browse layout

- `models/`: flat OBJ mesh exports
- `previews/models/`: MP4 turntable previews for mesh exports
- `sprites/`, `textures/`, `text/`, `materials/`, `fonts/`, `shaders/`: decoded Unity assets
- `audio/`: decoded Unity audio plus `2453` Wwise streams converted to WAV under `audio/wwise/`
- `metadata/`: animation, animator, atlas, prefab, MonoBehaviour, avatar, cubemap, and typetree JSON
- `raw/`: useful non-Unity Android media/config assets copied from split APKs
- `recovered/`: second-pass exports for objects UnityPy could not normally decode
- `reports/path_index.json`: flat filename index with source paths and categories

## Decoded Unity assets

- `2324` Unity sprites
- `1720` Unity textures
- `2` Unity audio samples
- `20612` Unity text assets
- `1519` Unity material JSON files
- `218` Unity shader/metadata files
- `632` Unity mesh OBJ files
- `23` Unity fonts
- `1188` Unity animation metadata files
- `311` Unity animator metadata files
- `40` Unity sprite atlas metadata files
- `2086` container-indexed prefab metadata files
- `1881` container-indexed MonoBehaviour metadata files

## Raw Android assets copied

- `2649` raw `audio` files
- `2` raw `configs` files
- `1` raw `fonts` files
- `338` raw `images` files
- `1` raw `raw` files
- `371` raw `text` files
- `4` raw `video` files

## Second-pass failure recovery

- `78` recovered failed `shader` objects
- `4` recovered failed `sprite` objects
- `24` recovered failed `texture2d` objects

## Model previews

- Discovered models: `632`
- Rendered previews: `632`
- Skipped existing previews: `0`
- Render failures: `0`
- Preview report: `previews/models/render_report.json`

## Reports

- `reports/summary.json`: extraction counts, source stats, package metadata, and notes
- `reports/errors.json`: `106` remaining decode/copy failures
- `reports/path_index.json`: all public files plus detailed Unity/raw/preview provenance

## Extraction script

- Script: `scripts/extract_unity_xapk_assets.py`
- Runtime: `.venv-krb` with UnityPy

## Notes

- Native libraries, dex bytecode, signatures, and raw Unity container bundles are intentionally excluded from the public dump.
- Text outputs redact Google API-key-shaped strings before writing.
- Filenames are flattened by joining useful source path segments with `__`; this trades nested folders for longer but easier-to-scan names.
- Container-indexed `GameObject` and `MonoBehaviour` exports preserve useful prefab/config metadata without dumping every scene component.
- Failed Unity objects get a second-pass recovery under `recovered/`, including typetrees, extracted strings, and shader chunk analysis where possible; raw/decompressed shader binaries are omitted from the public dump.
