#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import subprocess
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parent
SUPPORTED_MODEL_SUFFIXES = {".fbx", ".glb", ".gltf", ".obj"}


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Batch render flat MP4 previews for OBJ/GLB/GLTF/FBX models"
    )
    parser.add_argument("input_dir", type=Path)
    parser.add_argument("output_dir", type=Path)
    parser.add_argument("--blender", default="blender")
    parser.add_argument(
        "--renderer-script",
        type=Path,
        default=ROOT / "render_model_preview_blender.py",
    )
    parser.add_argument("--fps", type=int, default=24)
    parser.add_argument("--resolution-x", type=int, default=512)
    parser.add_argument("--resolution-y", type=int, default=512)
    parser.add_argument("--orbit-turns", type=float, default=1.0)
    parser.add_argument("--min-frames", type=int, default=48)
    parser.add_argument("--skip-existing", action="store_true")
    parser.add_argument("--recursive", action="store_true")
    parser.add_argument("--limit", type=int, default=None)
    return parser.parse_args()


def iter_models(root: Path, recursive: bool) -> list[Path]:
    iterator = root.rglob("*") if recursive else root.glob("*")
    return sorted(
        path
        for path in iterator
        if path.is_file() and path.suffix.lower() in SUPPORTED_MODEL_SUFFIXES
    )


def write_text_report(report_path: Path, report: dict[str, object]) -> None:
    raw_failures = report.get("failure_items") or []
    failures = raw_failures if isinstance(raw_failures, list) else []
    report_path.parent.mkdir(parents=True, exist_ok=True)
    with report_path.open("w", encoding="utf-8") as handle:
        handle.write(f"Discovered: {report.get('discovered', 0)}\n")
        handle.write(f"Queued: {report.get('queued', 0)}\n")
        handle.write(f"Rendered: {report.get('rendered', 0)}\n")
        handle.write(f"Skipped existing: {report.get('skipped', 0)}\n")
        handle.write(f"Failures: {report.get('failures', 0)}\n")
        handle.write(f"Renderer return code: {report.get('returncode', 0)}\n\n")
        for failure in failures:
            if not isinstance(failure, dict):
                continue
            handle.write(f"## {failure.get('path') or failure.get('input')}\n")
            handle.write(f"{failure.get('error')}\n")
            traceback_text = str(failure.get("traceback") or "").rstrip()
            if traceback_text:
                handle.write(traceback_text)
                handle.write("\n")
            handle.write("\n")


def main() -> int:
    args = parse_args()
    models = iter_models(args.input_dir, args.recursive)
    if args.limit is not None:
        models = models[: args.limit]

    args.output_dir.mkdir(parents=True, exist_ok=True)
    skipped = []
    queued = []
    for model in models:
        rel = model.relative_to(args.input_dir)
        output = args.output_dir / rel.with_suffix(".mp4")
        item = {
            "input": str(model),
            "output": str(output),
            "path": rel.as_posix(),
        }
        if args.skip_existing and output.exists():
            skipped.append(item)
            continue
        queued.append(item)

    manifest_path = args.output_dir / ".render_manifest.json"
    report_json = args.output_dir / "render_report.json"
    report_txt = args.output_dir / "render_report.txt"
    manifest_path.write_text(
        json.dumps({"items": queued}, indent=2, sort_keys=True) + "\n",
        encoding="utf-8",
    )

    if not queued:
        report = {
            "discovered": len(models),
            "queued": 0,
            "rendered": 0,
            "skipped": len(skipped),
            "failures": 0,
            "items": [],
            "skipped_items": skipped,
            "failure_items": [],
            "returncode": 0,
        }
        report_json.write_text(
            json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
        )
        write_text_report(report_txt, report)
        print(f"No previews queued; skipped {len(skipped)} existing files")
        return 0

    command = [
        args.blender,
        "-b",
        "--python",
        str(args.renderer_script),
        "--",
        "--batch-manifest",
        str(manifest_path),
        "--report-json",
        str(report_json),
        "--fps",
        str(args.fps),
        "--resolution-x",
        str(args.resolution_x),
        "--resolution-y",
        str(args.resolution_y),
        "--orbit-turns",
        str(args.orbit_turns),
        "--min-frames",
        str(args.min_frames),
    ]
    result = subprocess.run(
        command,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        errors="replace",
    )

    if report_json.exists():
        report = json.loads(report_json.read_text(encoding="utf-8"))
    else:
        report = {
            "items": [],
            "failure_items": [
                {
                    "path": "<renderer>",
                    "error": "renderer did not write render_report.json",
                    "traceback": result.stdout[-8000:],
                }
            ],
        }

    report.update(
        {
            "discovered": len(models),
            "queued": len(queued),
            "skipped": len(skipped),
            "skipped_items": skipped,
            "returncode": result.returncode,
            "command": command,
            "renderer_output_tail": result.stdout[-8000:],
        }
    )
    report_json.write_text(
        json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
    )
    write_text_report(report_txt, report)

    print(f"Discovered: {len(models)}")
    print(f"Queued: {len(queued)}")
    print(f"Rendered: {report.get('rendered', 0)}")
    print(f"Skipped existing: {len(skipped)}")
    print(f"Failures: {report.get('failures', 0)}")
    print(f"Report: {report_json}")
    return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
