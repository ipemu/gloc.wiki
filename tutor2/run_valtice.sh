#!/bin/bash

test -f valtice.nll || { echo 'Run this script only from its directory.'; exit 1; }

export PATH=/opt/ipe/share/gloc/bin:$PATH

test -d gmt || mkdir gmt
test -d loc || mkdir loc
#test -d model || mkdir model
#test -d 'time' || mkdir 'time'

PATH_MODEL=/data/models/NLL

Grid2GMT valtice.nll $PATH_MODEL/jvsvahCMsch.P.mod gmt/ H G 22
#Grid2GMT valtice.nll $PATH_MODEL/jvsvahCMsch.P.mod gmt/ V G 1 201 201 1 

NLLoc valtice.nll

Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L E111
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L S
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L G

