#!/bin/bash
set -e
export PATH=/mnt/dagman_demo/Montage/bin:$PATH
cd /mnt/dagman_demo/Ktutorial
test "$(ls Kprojdir_condor/*.fits | grep -v _area | wc -l)" -eq 91
mImgtbl Kprojdir_condor images_condor.tbl
mOverlaps images_condor.tbl diffs_condor.tbl
rm -rf diffdir_condor corrdir_condor
mkdir -p diffdir_condor corrdir_condor logs
grep -v '^[|\]' diffs_condor.tbl | awk '{print $3, $4, $5}' > diffs.list
test -s diffs.list
