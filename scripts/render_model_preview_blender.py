#!/usr/bin/env python3
from __future__ import annotations

import argparse
import json
import math
import shutil
import subprocess
import sys
import tempfile
import traceback
from pathlib import Path

import bpy
from mathutils import Matrix, Vector


SUPPORTED_MODEL_SUFFIXES = {".fbx", ".glb", ".gltf", ".obj"}


def parse_args() -> argparse.Namespace:
    argv = []
    if "--" in sys.argv:
        argv = sys.argv[sys.argv.index("--") + 1 :]

    parser = argparse.ArgumentParser(
        description="Render MP4 turntable previews for OBJ/GLB/GLTF/FBX models"
    )
    parser.add_argument("input", nargs="?", type=Path)
    parser.add_argument("output", nargs="?", type=Path)
    parser.add_argument("--batch-manifest", type=Path)
    parser.add_argument("--report-json", type=Path)
    parser.add_argument("--fps", type=int, default=24)
    parser.add_argument("--resolution-x", type=int, default=512)
    parser.add_argument("--resolution-y", type=int, default=512)
    parser.add_argument("--orbit-turns", type=float, default=1.0)
    parser.add_argument("--min-frames", type=int, default=48)
    parser.add_argument("--no-normalize-orientation", action="store_true")
    return parser.parse_args(argv)


def import_model(path: Path) -> None:
    suffix = path.suffix.lower()
    if suffix in {".glb", ".gltf"}:
        bpy.ops.import_scene.gltf(filepath=str(path))
        return
    if suffix == ".fbx":
        bpy.ops.import_scene.fbx(filepath=str(path))
        return
    if suffix == ".obj":
        try:
            bpy.ops.wm.obj_import(filepath=str(path))
            return
        except Exception as wm_error:
            try:
                bpy.ops.import_scene.obj(filepath=str(path))
                return
            except Exception as import_error:
                raise RuntimeError(
                    f"OBJ import failed: wm.obj_import={wm_error}; import_scene.obj={import_error}"
                ) from import_error
    raise RuntimeError(f"unsupported model suffix: {suffix}")


def mesh_objects() -> list[bpy.types.Object]:
    return [obj for obj in bpy.data.objects if obj.type == "MESH"]


def ensure_visible_materials() -> None:
    fallback = bpy.data.materials.new("PreviewNeutral")
    fallback.diffuse_color = (0.72, 0.76, 0.82, 1.0)
    for index, obj in enumerate(mesh_objects()):
        obj.hide_render = False
        obj.hide_viewport = False
        if obj.data.materials:
            continue
        material = fallback.copy()
        shade = 0.62 + ((index % 5) * 0.06)
        material.diffuse_color = (
            shade,
            min(shade + 0.06, 0.95),
            min(shade + 0.12, 1.0),
            1.0,
        )
        obj.data.materials.append(material)


def world_bounds() -> tuple[Vector, Vector]:
    meshes = mesh_objects()
    if not meshes:
        raise RuntimeError("no mesh objects found after import")

    min_v = Vector((1e9, 1e9, 1e9))
    max_v = Vector((-1e9, -1e9, -1e9))
    for obj in meshes:
        for corner in obj.bound_box:
            point = obj.matrix_world @ Vector(corner)
            min_v.x = min(min_v.x, point.x)
            min_v.y = min(min_v.y, point.y)
            min_v.z = min(min_v.z, point.z)
            max_v.x = max(max_v.x, point.x)
            max_v.y = max(max_v.y, point.y)
            max_v.z = max(max_v.z, point.z)
    return min_v, max_v


def normalize_import_orientation() -> None:
    root_objects = [obj for obj in bpy.context.scene.objects if obj.parent is None]
    if not root_objects:
        return

    rotation = Matrix.Rotation(math.radians(90.0), 4, "X")
    for obj in root_objects:
        obj.matrix_world = rotation @ obj.matrix_world

    bpy.context.view_layer.update()


def setup_camera(
    min_v: Vector, max_v: Vector, frame_start: int, frame_end: int, orbit_turns: float
) -> None:
    center = (min_v + max_v) * 0.5
    extent = max_v - min_v
    size = max(extent.x, extent.y, extent.z, 1.0)
    xy_radius = max(extent.x, extent.y, 1.0) * 0.5
    sphere_radius = max((max_v - center).length, 1.0)

    camera_data = bpy.data.cameras.new("PreviewCamera")
    camera_data.lens_unit = "FOV"
    camera_data.angle = math.radians(40)
    camera = bpy.data.objects.new("PreviewCamera", camera_data)
    bpy.context.scene.collection.objects.link(camera)

    target = center + Vector((0.0, 0.0, extent.z * 0.08))
    distance = max(
        sphere_radius / math.sin(camera_data.angle / 2),
        (xy_radius * 1.8) + sphere_radius,
    )
    height = max(size * 0.22, extent.z * 0.14, 0.35)

    base_x = math.radians(8)
    base_z = math.radians(90)
    span = max(frame_end - frame_start, 1)
    for frame in range(frame_start, frame_end + 1):
        t = (frame - frame_start) / span
        angle = base_z + (math.tau * orbit_turns * t)
        horizontal = Vector(
            (math.cos(angle) * distance, math.sin(angle) * distance, 0.0)
        )
        vertical = Vector((0.0, 0.0, height))
        offset = Matrix.Rotation(base_x, 4, "X") @ (horizontal + vertical)
        camera.location = target + offset
        direction = target - camera.location
        camera.rotation_euler = direction.to_track_quat("-Z", "Y").to_euler()
        camera.rotation_euler.rotate_axis("Z", math.pi)
        camera.keyframe_insert(data_path="location", frame=frame)
        camera.keyframe_insert(data_path="rotation_euler", frame=frame)

    bpy.context.scene.camera = camera


def setup_lights(min_v: Vector, max_v: Vector) -> None:
    center = (min_v + max_v) * 0.5
    size = max(max_v.x - min_v.x, max_v.y - min_v.y, max_v.z - min_v.z, 1.0)

    sun_data = bpy.data.lights.new(name="PreviewSun", type="SUN")
    sun_data.energy = 2.0
    sun = bpy.data.objects.new(name="PreviewSun", object_data=sun_data)
    sun.location = center + Vector((size * 3, -size * 2, size * 4))
    sun.rotation_euler = (math.radians(35), 0.0, math.radians(35))
    bpy.context.scene.collection.objects.link(sun)


def setup_scene(args: argparse.Namespace) -> tuple[int, int]:
    scene = bpy.context.scene
    scene.render.engine = "BLENDER_WORKBENCH"
    try:
        scene.display.shading.light = "STUDIO"
        scene.display.shading.color_type = "MATERIAL"
    except Exception:
        pass
    scene.render.resolution_x = args.resolution_x
    scene.render.resolution_y = args.resolution_y
    scene.render.fps = args.fps
    scene.render.image_settings.file_format = "PNG"
    scene.render.film_transparent = False
    if scene.world is None:
        scene.world = bpy.data.worlds.new("PreviewWorld")
    scene.world.color = (0.05, 0.05, 0.06)

    if bpy.data.actions:
        start = min(action.frame_range[0] for action in bpy.data.actions)
        end = max(action.frame_range[1] for action in bpy.data.actions)
        scene.frame_start = int(math.floor(start))
        scene.frame_end = max(
            int(math.ceil(end)), scene.frame_start + args.min_frames - 1
        )
    else:
        scene.frame_start = 1
        scene.frame_end = args.min_frames

    return scene.frame_start, scene.frame_end


def encode_video(frames_dir: Path, output: Path, fps: int) -> None:
    frame_pattern = frames_dir / "frame_%04d.png"
    subprocess.run(
        [
            "ffmpeg",
            "-y",
            "-loglevel",
            "error",
            "-framerate",
            str(fps),
            "-i",
            str(frame_pattern),
            "-c:v",
            "libx264",
            "-preset",
            "veryfast",
            "-crf",
            "24",
            "-pix_fmt",
            "yuv420p",
            "-movflags",
            "+faststart",
            str(output),
        ],
        check=True,
    )


def render_one(
    input_path: Path, output_path: Path, args: argparse.Namespace
) -> dict[str, object]:
    if input_path.suffix.lower() not in SUPPORTED_MODEL_SUFFIXES:
        raise RuntimeError(f"unsupported model suffix: {input_path.suffix}")

    output_path.parent.mkdir(parents=True, exist_ok=True)
    if output_path.exists():
        output_path.unlink()

    bpy.ops.wm.read_factory_settings(use_empty=True)
    import_model(input_path)
    if not args.no_normalize_orientation:
        normalize_import_orientation()
    ensure_visible_materials()

    min_v, max_v = world_bounds()
    frame_start, frame_end = setup_scene(args)
    setup_camera(min_v, max_v, frame_start, frame_end, args.orbit_turns)
    setup_lights(min_v, max_v)

    frames_dir = Path(tempfile.mkdtemp(prefix="model_preview_"))
    try:
        bpy.context.scene.render.filepath = str(frames_dir / "frame_")
        bpy.ops.render.render(animation=True)
        encode_video(frames_dir, output_path, args.fps)
    finally:
        shutil.rmtree(frames_dir, ignore_errors=True)

    return {
        "input": str(input_path),
        "output": str(output_path),
        "mesh_count": len(mesh_objects()),
        "frame_start": frame_start,
        "frame_end": frame_end,
        "frame_count": frame_end - frame_start + 1,
        "size": output_path.stat().st_size,
        "bounds_min": [min_v.x, min_v.y, min_v.z],
        "bounds_max": [max_v.x, max_v.y, max_v.z],
    }


def load_batch_items(path: Path) -> list[dict[str, str]]:
    payload = json.loads(path.read_text(encoding="utf-8"))
    if isinstance(payload, list):
        return payload
    return list(payload.get("items", []))


def run_batch(args: argparse.Namespace) -> int:
    if args.batch_manifest is None:
        raise RuntimeError("missing --batch-manifest")
    items = load_batch_items(args.batch_manifest)
    report: dict[str, object] = {
        "discovered": len(items),
        "rendered": 0,
        "failures": 0,
        "items": [],
        "failure_items": [],
        "settings": {
            "fps": args.fps,
            "resolution_x": args.resolution_x,
            "resolution_y": args.resolution_y,
            "orbit_turns": args.orbit_turns,
            "min_frames": args.min_frames,
        },
    }

    item_reports: list[dict[str, object]] = []
    failure_reports: list[dict[str, object]] = []
    for index, item in enumerate(items, start=1):
        input_path = Path(item["input"])
        output_path = Path(item["output"])
        print(f"[{index}/{len(items)}] render {input_path.name}", flush=True)
        try:
            result = render_one(input_path, output_path, args)
            result["status"] = "rendered"
            result["path"] = item.get("path")
            item_reports.append(result)
        except Exception as exc:
            output_path.unlink(missing_ok=True)
            failure = {
                "input": str(input_path),
                "output": str(output_path),
                "path": item.get("path"),
                "status": "failed",
                "error": f"{type(exc).__name__}: {exc}",
                "traceback": traceback.format_exc(),
            }
            failure_reports.append(failure)
            print(
                f"[{index}/{len(items)}] failed {input_path.name}: {failure['error']}",
                flush=True,
            )

    report["rendered"] = len(item_reports)
    report["failures"] = len(failure_reports)
    report["items"] = item_reports
    report["failure_items"] = failure_reports
    if args.report_json is not None:
        args.report_json.parent.mkdir(parents=True, exist_ok=True)
        args.report_json.write_text(
            json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8"
        )
    return 0 if not failure_reports else 2


def main() -> int:
    args = parse_args()
    if args.batch_manifest is not None:
        return run_batch(args)
    if args.input is None or args.output is None:
        raise SystemExit("single-model mode requires input and output paths")
    render_one(args.input, args.output, args)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
