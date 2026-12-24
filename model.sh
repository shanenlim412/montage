#!/bin/bash
set -e
export PATH=/mnt/dagman_demo/Montage/bin:$PATH
cd /mnt/dagman_demo/Ktutorial
mFitExec diffs_condor.tbl fits_condor.tbl diffdir_condor
mBgModel images_condor.tbl fits_condor.tbl corrections_condor.tbl
