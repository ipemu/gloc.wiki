#!/bin/bash

export PATH=/opt/ipe/share/gloc/bin:$PATH

Vel2Grid valtice.nll

Grid2Time valtice.nll

NLLoc valtice.nll

Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L E111
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L S
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L G


