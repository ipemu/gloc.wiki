
## Příklad 2: Lokace v předem připraveném 3D modelu

Příklad ukazuje lokaci zemětřesení v již předem připraveném 3D rychlostním modelu a
předem spočítaných polích časů šíření seismických vln pro všechny použité seismické stanice.
Rychlostní model je 3D model podle [Shippkus el al., 2018](Tutorial#schippkus2018).
Model vnikl postupem popsaným na webové stránce 
[Rychlostní model JV svah ČM metodou tomografie povrchových vln](https://zacherle.github.io/gloc/2020/04/28/jvsvahCMsch.html)
Magnitudo M\_L se počítá podle počátečního nastavení programu NLL podle vztahu
[Hutton, Boore 1987](Tutorial#hutton-boore1987).


### Dávkový soubor

**První část** skriptu `run_valtice.sh` připraví požadované prostředí pro výpočet.
```bash
#!/bin/bash

test -f valtice.nll || { echo 'Run this script only from its directory.'; exit 1; }

export PATH=/opt/ipe/share/gloc/bin:$PATH

test -d gmt || mkdir gmt
test -d loc || mkdir loc
#test -d model || mkdir model
#test -d 'time' || mkdir 'time'

PATH_MODEL=/data/models/NLL
```
 ---   

**Druhá část** skriptu `run_valtice.sh` nakreslí horizontální řez 3D modelem.
```bash
Grid2GMT valtice.nll $PATH_MODEL/jvsvahCMsch.P.mod gmt/ H G 22
```
|Parametr |                                                    |
|:------- |:-------------------------------------------------  |
| valtice.nll| parametrický soubor                             |
| $PATH_MODEL/jvsvahCMsch.P.mod| vstupní soubor s modelem      |
| gmt/    | podadresář pro výstup obrázků                      |
| H       | kreslí horizontální řez                            |
| G       | hodnoty v barevné škále                            |
| 22      | číslo vrstvy od povrchu, odpovídá hloubce 10 km    |

Souřadnice stanic si program Grid2GMT načte ze souboru
`PATH_MODEL/jvsvahCMsch.P.mod.stations`.

 ---   

**Třetí část** skriptu `run_valtice.sh` spočívá ve volání lokačního programu.
Rychlostní model i pole časů šíření pro jednotlivé stanice si program načte ze
sdílené složky `/data/models/NLL`.
```bash
NLLoc valtice.nll
```

 ---   

**Čtvrtá část** skriptu `run_valtice.sh` vykreslí ohniskovou oblast v řezech
půdorysu, nárysu a bokorysu a to ve třech různých stylech obrázků.
```bash
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L E111
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L S
Grid2GMT valtice.nll loc/valtice.20161009.000827.grid1.loc gmt/ L G
```
|Parametr |                                                    |
|:------- |:-------------------------------------------------  |
| valtice.nll| parametrický soubor                             |
| loc/valtice.20161009.000827.grid1.loc| vstupní soubor obsahující výsledky lokace |
| gmt/    | podadresář pro výstup obrázků                      |
| L       | kreslí řezy ohniskovou oblastí                     |
| E111    | nakreslí chybový elipsoid                          |
| S       | hustota pravděpodobnosti znázorněná mrakem bodů    |
| G       | hustota pravděpodobnosti znázorněná barevnou škálou|

### Parametrický soubor

**První sekce** nastavuje globální parametry.
```
CONTROL 1 54321
TRANS NONE
```
Viz [Příklad 1](Example1#tutor1p1).

 ---  

**Sekce LOC** zadává parametry programu NLLoc pro lokaci ohniska.   
Stejně jako v [prvním příkladu](Example1#tutor1p4) se hledá řešení lokace ve dvou fázích,
nejprve v celém objemu modelu s hrubším krokem 1 km, podruhé jen v okolí
předběžného řešení s jemnějším krokem 0.25 km (nested grid).
```
LOCFILES obs/valtice20161009.obs NLLOC_OBS /data/models/NLL/jvsvahCMsch ./loc/valtice 0
LOCGRID 100 100 39 -650.00 -1230.00 -0.50 1.0 1.0 1.0 MISFIT NO_SAVE
LOCGRID 51 51 153 -1.0e30 -1.0e30 0.0 0.25 0.25 0.25 PROB_DENSITY SAVE
LOCSEARCH GRID 5000
LOCMETH EDT_OT_WT 999.0 4 -1 -1 1.70 6 -1.0 1
LOCGAU 0.1 0.0
LOCQUAL2ERR 0.1 0.5 1.0 2.0 99999.9
LOCMAG ML_HB 2000000.0 1.11 0.00189
```
Magnitudo M\_L se počítá podle počátečního nastavení programu NLL,
koeficienty zadané s parametrem LOCMAG odpovídají vztahu
[Hutton, Boore 1987](Tutorial#hutton-boore1987).
Data ve složce `obs/` uvádí hodnoty max. amplitud posunutí na nasazených seismických fázích 
v jednotkách [m]. Vztah ML_HB je odvozený pro jednotky [um] a odečet amplitud špička-špička.
K převodu jednotek slouží koeficient `2000000.0` za parametrem LOCMAG. 
Jinak až na umístění tabulek časů šíření ve sdílené složce `/data/models/NLL`
jsou parametry shodné s příkladem  [Příklad 1](Example1#tutor1p4).

 ---  

**Třetí sekce** zadává kresbu státní hranice.
```
MAPLINE  GMT_YX_K ./geog/border_YX_km.txt  0.0 0.0 0.0  SOLID
```
Viz [Příklad 1](Example1#tutor1p5).

## Uložení výsledků

Výsledky lokalizačního výpočtu najdeme v souboru `tutor2/loc/valtice.20161009.000827.grid1.loc.hyp`
a obrázky ve složce `tutor2/gmt/`

![valtice.20161009.000827.grid1.loc.LG](img/t2.valtice.20161009.000827.grid1.loc.LG.png)



