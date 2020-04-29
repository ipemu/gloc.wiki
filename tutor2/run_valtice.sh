#!/bin/bash

export PATH=/opt/ipe/share/gloc/bin:$PATH

PATH_MODEL=/data/models/NLL

Grid2GMT valtice.nll $PATH_MODEL/jvsvahCMsch.P.mod gmt/ H G 22
#Grid2GMT valtice.nll $PATH_MODEL/jvsvahCMsch.P.mod gmt/ V G 1 201 201 1 

NLLoc valtice.nll

Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L E111
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L S
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L G

