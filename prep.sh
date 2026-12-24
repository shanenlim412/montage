#!/bin/bash
set -e
export PATH=/mnt/dagman_demo/Montage/bin:$PATH
cd /mnt/dagman_demo/Ktutorial
mImgtbl Kimages Kimages.tbl
mMakeHdr Kimages.tbl Ktemplate.hdr
rm -rf Kprojdir_condor
mkdir -p Kprojdir_condor logs
ls Kimages | sed 's/\.fits$//' > images.list
test "$(wc -l < images.list)" -eq 91
