#!/bin/bash

test -f valtice.nll || { echo 'Run this script only from its directory.'; exit 1; }

export PATH=/opt/ipe/share/gloc/bin:$PATH

test -d gmt || mkdir gmt
test -d loc || mkdir loc
test -d model || mkdir model
test -d 'time' || mkdir 'time'

Vel2Grid valtice.nll

Grid2Time valtice.nll

NLLoc valtice.nll

Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L E111
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L S
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L G


