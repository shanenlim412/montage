#!/bin/bash
set -e
export PATH=/mnt/dagman_demo/Montage/bin:$PATH
cd /mnt/dagman_demo/Ktutorial
test "$(ls corrdir_condor/*.fits | grep -v _area | wc -l)" -eq 91
rm -f m17.fits m17_area.fits m17.png
mAdd -p corrdir_condor images_condor.tbl Ktemplate.hdr m17.fits
mViewer -ct 1 -gray m17.fits -1s max gaussian-log -out m17.png
