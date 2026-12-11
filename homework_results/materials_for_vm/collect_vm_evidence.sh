#!/usr/bin/env bash
# Run on the tutorial VM: bash collect_vm_evidence.sh [directory_with_csv_and_png]
set -eu
script_dir=$(cd -- "$(dirname -- "$0")" && pwd)
python3 - "$script_dir" "$@" <<'PY'
import os
import re
import sys
import tempfile
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZipFile

if len(sys.argv) > 3:
    sys.exit("Usage: bash collect_vm_evidence.sh [directory_with_csv_and_png]")
home = Path.home()
tutorial = Path(os.environ.get("TUTORIAL_ROOT", home / "micro2022tutorial"))
flow = tutorial / "OpenROAD-flow-scripts/flow"
project = tutorial / "mul16_eNQrOn"
platform_runs = project / "platforms_TjfaaX"
tables = Path(sys.argv[-1]).resolve()
include_tables = len(sys.argv) == 3 or (tables / "alu_platforms").is_dir()
files = {}
portable = {}
missing = []


def add(source, destination):
    if source.is_file() and source.stat().st_size:
        files[destination] = source
    else:
        missing.append(str(source))


def add_run(platform, design, variant):
    run = Path(platform, design, variant)
    for name in ("6_report.log", "6_report.json"):
        add(flow / "logs" / run / name, Path("reports") / run / name)
    # finish also writes the processed timing constraints used for this run.
    final_sdc = flow / "results" / run / "6_final.sdc"
    if final_sdc.is_file() and final_sdc.stat().st_size:
        files[Path("reports") / run / final_sdc.name] = final_sdc


for exercise in ("exercise3", "exercise4"):
    for name in ("alu.v", "config.mk", "constraint.sdc"):
        add(tutorial / exercise / name, Path(exercise, name))
add(project / "mul16.v", Path("mul16/rtl/mul16.v"))

# Preserve original configs and supply relocatable configs for the selected points.
for platform, cfg, sdc in (
    ("nangate45", project / "config.mk", project / "sweep_6Kcban/constraint_1p4ns.sdc"),
    ("sky130hd", platform_runs / "refine_8tuBJU/sky130hd/config.mk", platform_runs / "refine_8tuBJU/sky130hd/constraint.sdc"),
    ("asap7", platform_runs / "refine_8tuBJU/asap7/config.mk", platform_runs / "refine_8tuBJU/asap7/constraint.sdc"),
):
    dest = Path("mul16", platform)
    add(cfg, dest / "config.original.mk")
    add(sdc, dest / "constraint.sdc")
    if dest / "config.original.mk" in files:
        config = cfg.read_text()
        for key, path in (("VERILOG_FILES", "../rtl/mul16.v"), ("SDC_FILE", "constraint.sdc")):
            config, count = re.subn(r"(?m)^(export\s+" + key + r"\s*=)[^\n]*",
                                    r"\1 $(dir $(DESIGN_CONFIG))" + path, config)
            if count != 1:
                sys.exit(f"Expected one definition of {key} in {cfg}")
        portable[dest / "config.mk"] = config

# Five periods per design in assignment 1; four further completed mul16 runs
# and nine Exercise 4 ALU runs in assignment 2. Timing violations are included.
add_run("nangate45", "alu", "alu_7ns_20261210_100052")
for t in ("6", "5", "4", "3"):
    add_run("nangate45", "alu", f"alu_{t}ns_alu_sweep_wm7t6J")
add_run("nangate45", "mul16", "mul16_eNQrOn_7ns")
for t in ("2p0", "1p6", "1p4", "1p2"):
    add_run("nangate45", "mul16", f"mul16_{t}ns_sweep_6Kcban")
for batch, trials in (
    ("1dZjQ3", (("nangate45", "5ns"), ("sky130hd", "20ns"), ("asap7", "3600ps"))),
    ("refine_mtefMU", (("nangate45", "5.2ns"), ("sky130hd", "22.5ns"), ("asap7", "3000ps"))),
    ("close_z3AamJ", (("nangate45", "5.6ns"), ("sky130hd", "24ns"), ("sky130hd", "25ns"))),
):
    for platform, target in trials:
        add_run(platform, "alu", f"ex4_alu_{batch}_{target}")
for platform, pilot, density, refined in (
    ("sky130hd", "6.5ns", "0.60", "5.8ns"),
    ("asap7", "800ps", "0.71", "650ps"),
):
    original = "mul16_platforms_TjfaaX_" + pilot
    add_run(platform, "mul16", original + "_density" + density)
    add_run(platform, "mul16", "mul16_refine_8tuBJU_" + refined)
    # Both original attempts stopped during placement. Keep their diagnostics.
    error_log = flow / "logs" / platform / "mul16" / original / "3_1_place_gp_skip_io.log"
    if not error_log.is_file() or not error_log.stat().st_size:
        error_log = platform_runs / platform / "run.log"
    add(error_log, Path("reports", platform, "mul16", original, error_log.name))

if include_tables:
    for design in ("alu", "mul16"):
        for suffix, names in (
            ("nangate45", ("ppa_summary.csv", "ppa_vs_fmax.png")),
            ("platforms", ("ppa_summary.csv", "ppa_runs.csv", "ppa_by_platform.png")),
        ):
            for name in names:
                relative = Path(f"{design}_{suffix}", name)
                add(tables / relative, Path("tables_and_plots") / relative)

if missing:
    sys.exit("Missing or empty input files:\n" + "\n".join(missing))

# A unique output directory keeps earlier exports intact on repeated invocations.
outdir = Path(tempfile.mkdtemp(prefix="openroad_export_", dir=home))
archive = outdir / ("Projects.zip" if include_tables else "VM_evidence.zip")
part = archive.with_suffix(".zip.part")
with ZipFile(part, "x", ZIP_DEFLATED) as z:
    for destination, source in files.items():
        z.write(source, destination.as_posix())
    for destination, content in portable.items():
        z.writestr(destination.as_posix(), content)
with ZipFile(part) as z:
    invalid = z.testzip()
    if invalid is not None:
        sys.exit(f"Damaged ZIP entry: {invalid}")
part.rename(archive)
print(f"Verified final reports for {sum(p.name == '6_report.log' for p in files)} runs.")
print(f"Archive: {archive}")
PY
