#!/bin/bash
set -e
export PATH=/mnt/dagman_demo/Montage/bin:$PATH
cd /mnt/dagman_demo/Ktutorial
test "$(ls Kprojdir_condor/*.fits | grep -v _area | wc -l)" -eq 91
mImgtbl Kprojdir_condor images_condor.tbl
rm -f m17_uncorrected.fits m17_uncorrected_area.fits m17_uncorrected.png
mAdd -p Kprojdir_condor images_condor.tbl Ktemplate.hdr m17_uncorrected.fits
mViewer -ct 1 -gray m17_uncorrected.fits -1s max gaussian-log -out m17_uncorrected.png
