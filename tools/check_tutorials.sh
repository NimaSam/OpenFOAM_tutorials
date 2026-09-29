#!/usr/bin/env bash
set -u

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
active_version="OpenFOAM-v2512"
status=0

info() {
    printf 'INFO: %s\n' "$1"
}

warn() {
    printf 'WARN: %s\n' "$1"
}

fail() {
    printf 'FAIL: %s\n' "$1"
    status=1
}

check_file() {
    local path="$1"
    if [ ! -f "$root_dir/$path" ]; then
        fail "missing file: $path"
    fi
}

check_dir() {
    local path="$1"
    if [ ! -d "$root_dir/$path" ]; then
        fail "missing directory: $path"
    fi
}

check_executable() {
    local path="$1"
    if [ ! -x "$root_dir/$path" ]; then
        fail "not executable: $path"
    fi
}

check_case() {
    local case_dir="$1"
    local expect_scripts="${2:-yes}"
    check_dir "$case_dir"

    if [ "$expect_scripts" = "yes" ]; then
        if [ -f "$root_dir/$case_dir/Allrun" ]; then
            check_executable "$case_dir/Allrun"
        else
            warn "case has no Allrun: $case_dir"
        fi

        if [ -f "$root_dir/$case_dir/Allclean" ]; then
            check_executable "$case_dir/Allclean"
        else
            warn "case has no Allclean: $case_dir"
        fi
    fi

    if [ ! -d "$root_dir/$case_dir/system" ]; then
        warn "case has no system directory: $case_dir"
    fi

    if [ ! -d "$root_dir/$case_dir/constant" ]; then
        warn "case has no constant directory: $case_dir"
    fi
}

info "checking active $active_version tutorial cases"

check_file README.md
check_file tutorials.yml
check_dir legacy
check_dir Extra_tutorials
check_dir legacy/OpenFOAM-9

check_case "$active_version/chapter1/cavityInChannel"
check_case "$active_version/chapter2/ellipsoidal"
check_case "$active_version/chapter3/elbow"
check_case "$active_version/chapter4/multiRegionHeater"
check_case "$active_version/chapter4/multiRegionHeaterFine"
check_case "$active_version/chapter5/propeller"
check_case "$active_version/chapter6/heatedCavity"
check_case "$active_version/chapter7/spillWay"
check_case "$active_version/chapter8/coFlowFlame2D"
check_case "$active_version/chapter9/pitzDaily3D"

check_dir "$active_version/chapter6/icoHeatFoam"
check_file "$active_version/chapter6/icoHeatFoam/Make/files"
check_file "$active_version/chapter6/icoHeatFoam/Make/options"
check_file "$active_version/chapter6/icoHeatFoam/icoHeatFoam.C"
check_file "$active_version/chapter6/icoHeatFoam/createFields.H"

check_file "$active_version/chapter10/Allrun"
check_file "$active_version/chapter10/Allclean"
check_executable "$active_version/chapter10/Allrun"
check_executable "$active_version/chapter10/Allclean"
check_case "$active_version/chapter10/coarse" no
check_case "$active_version/chapter10/fine" no

check_dir "$active_version/chapter11/denseParticleFoam"
check_case "$active_version/chapter11/denseParticleFoam/cyclone-DPMFoam"
check_case "$active_version/chapter11/denseParticleFoam/cyclone-MPICCFoam"

active_backup_count="$(find "$root_dir/$active_version" -type f \( -name '*~' -o -name '*.bk' -o -name '*.orig' \) | wc -l)"
legacy_backup_count="$(find "$root_dir/legacy" -type f \( -name '*~' -o -name '*.bk' -o -name '*.orig' \) | wc -l)"
extra_backup_count="$(find "$root_dir/Extra_tutorials" -type f \( -name '*~' -o -name '*.bk' -o -name '*.orig' \) | wc -l)"
if [ "$active_backup_count" -gt 0 ]; then
    warn "found $active_backup_count editor or backup files in $active_version; audit before cleanup"
fi
if [ "$legacy_backup_count" -gt 0 ]; then
    info "found $legacy_backup_count editor or backup files in legacy"
fi
if [ "$extra_backup_count" -gt 0 ]; then
    info "found $extra_backup_count editor or backup files in Extra_tutorials"
fi

if [ "$status" -eq 0 ]; then
    info "structure check completed"
else
    fail "structure check failed"
fi

exit "$status"
