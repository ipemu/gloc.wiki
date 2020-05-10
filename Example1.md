
## Příklad 1: Lokace ve vlastním 1D modelu 

Příklad ukazuje celý postup zpracování od vytvoření vlastního rychlostního modelu, přes
výpočet polí časů šíření seismických vln po lokaci ohniska a zobrazení výsledků.
Rychlostní model má stejné parametry jako model edu_grad.mod používaný
s programem [hypo3d].
V parametrickém souboru je nakonfigurovaný výpočet magnituda M\_L podle vztahu 
[Scherbaum, Stoll 1983](Tutorial#scherbaum-stoll1983), shodně s programem [hypo3d].


### Dávkový soubor

<a name="tutor1s1"></a>
**První část** skriptu `run_valtice.sh` připraví požadované prostředí pro výpočet.
```bash
#!/bin/bash

test -f valtice.nll || { echo 'Run this script only from its directory.'; exit 1; }

export PATH=/opt/ipe/share/gloc/bin:$PATH

test -d gmt || mkdir gmt
test -d loc || mkdir loc
test -d model || mkdir model
test -d 'time' || mkdir 'time'
```

 ---   

<a name="tutor1s2"></a>
**Druhá část** skriptu `run_valtice.sh`
- Vytvoří grid rychlostního modelu podle definice v parametrickém souboru.
- Pro každou stanici uvedenou v parametrickém souboru spočítá pole časů šíření
  seismických vln v celém objemu modelu.
- Vyhledá lokaci ohniska.
```bash
Vel2Grid valtice.nll

Grid2Time valtice.nll

NLLoc valtice.nll
```

 ---   

<a name="tutor1s3"></a>
**Třetí část** skriptu `run_valtice.sh` vykreslí ohniskovou oblast v řezech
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

Parametrický soubor byl nastaven tak, aby byl co nejjednodušší a obsahoval jen povinné
parametry, abychom ověřili, jak programy pracují, pokud je ponecháme ve výchozím nastavení.
Pokouším se vysvětlit význam parametrů především tam, kde jsem je změnil oproti
[originálnímu tutoriálu](http://alomax.free.fr/nlloc/soft7.00/SampleLocation.html)

<a name="tutor1p1"></a>
**První sekce** nastavuje globální parametry.   
Parametr `TRANS NONE` znamená, že zadávané hodnoty souřadnic není třeba transformovat,
jsou přímo v jednotkách [km] a v kartézském souřadném systému.
```
CONTROL 1 54321
TRANS NONE
```

 ---   

<a name="tutor1p2"></a>
**Sekce VG** definuje rychlostní model.  
Model odpovídá používanému 1D modelu edu_grad.mod
pro program [hypo3d](https://github.com/firbas/hypo3d).
Model obsahuje vrstvu s gradientem rychlosti mezi hloubkami 0.028km
až po MOHO v hloubce 35 km.
Program Vel2Grid vytvoří podle zadaných parametrů izometrickou síť
s pravidelně vzorkovanými hodnotami pomalosti násobenými krokem sítě,
to je čas za který může seismická vlna projít buňkou gridu.
Rychlostní model pro S vlny není nutné v tomto případě počítat, dále
se uvažuje konstantní poměr rychlostí v_P/v_S=1.70.
 
```
VGOUT ./model/jvsvahCMedu
VGTYPE P
#VGTYPE S
VGGRID 201 201 80 -650.25 -1230.25 -0.75 0.5 0.5 0.5 SLOW_LEN
#LAYER depth VpTop VpGrad VsTop VsGrad rhoTop rhoGrad
LAYER -0.750 5.400 0      3.1765 0        2.5 0
LAYER -0.300 5.600 0      3.2941 0        2.5 0
LAYER -0.100 5.700 0      3.3529 0        2.6 0
LAYER  0.028 5.750 0.0354 3.3824 0.02082  2.6 0.01
LAYER 35.000 8.000 0      4.7059 0        3.5 0
```
| parametr |                                         |
|:-------- |-----------------------------------------|
| VGOUT    | podadresář pro grid modelu a prefix názvu souboru |
| VGTYPE   | typ seismických vln P nebo S            |
| VGGRID   | rozměry, počátek, krok gridu<br> SLOW_LEN pomalost\*krok gridu |
| LAYER    | definice modelu po vrstvách             |

 ---   

<a name="tutor1p3"></a>
**Sekce GT** zadává výpočet polí časů šíření seismických vln
pro jednotlivé stanice.  
Stanice se bere jako seismický zdroj.
Časy šíření příčných vln se v tomto příkladu nepočítají.

```
GTFILES ./model/jvsvahCMedu ./time/jvsvahCMedu P
#GTFILES ./model/jvsvahCMedu ./time/jvsvahCMedu S
GTMODE GRID3D ANGLES_NO
GTSRCE A001 XYZ -605.024 -1212.18 0.0 0.337
GTSRCE KRUC XYZ -615.212 -1173.79 0.0 0.3413
GTSRCE MYDU XYZ -646.765 -1163.58 0.0 0.503
GTSRCE NADU XYZ -632.381 -1151.46 0.0 0.4
GTSRCE RUDU XYZ -641.325 -1184.35 0.0 0.26
GTSRCE SEDU XYZ -621.2   -1184.86 0.0 0.251
GTSRCE VRAC XYZ -597.871 -1148.11 0.0 0.4703
GTSRCE SUPC XYZ -555.026 -1142.6  0.0 0.274
GT_PLFD  1.0e-3  0
```
<dl compact>
<dt> GTFILES </dt><dd> cesta ke souborům a prefix názvu       </dd>
<dd><dl compact>
<dt> ./model/jvsvahCMedu </dt><dd> grid rychlostního modelu                   </dd> 
<dt> ./time/jvsvahCMedu  </dt><dd> gridy časových polí pro jednotlivé stanice </dd>
<dt>  P                  </dt><dd> počítáme jen P vlny                        </dd>
</dl></dd>
<dt> GTMODE  </dt><dd>                                         </dd>
<dd><dl compact>
<dt> GRID3D      </dt><dd> 3D síť                   </dd>
<dt> ANGLES_NO   </dt><dd> nepočítáme úhly paprsků  </dd>
</dl></dd>
<dt> GTSRCE      </dt><dd> souřadnice stanic                       </dd>
</dl>

 ---  

<a name="tutor1p4"></a>
**Sekce LOC** zadává parametry programu NLLoc pro lokaci ohniska.   
Řešení lokace se hledá ve dvou fázích, nejprve v celém objemu modelu
s hrubším krokem 1 km, podruhé jen v okolí předběžného řešení s jemnějším
krokem 0.25 km (nested grid). Pro urychlení výpočtu se v první fázi
použije výpočetně jednodušší účelová funkce (RMS) bez ukádání hodnot RMS
na disk. 

S parametrem LOCMAG jsou uvedeny koeficienty, které přenastavují výpočet magnituda M\_L
z výchozícho vztahu [Hutton, Boore 1987](Tutorial#hutton-boore1987)
na vztah [Scherbaum, Stoll 1983](Tutorial#scherbaum-stoll1983), takže výsledek
odpovídá programu [hypo3d].

```
LOCFILES obs/valtice20161009.obs NLLOC_OBS ./time/jvsvahCMedu ./loc/valtice 0
LOCGRID 100 100 39 -650.00 -1230.00 -0.50 1.0 1.0 1.0 MISFIT NO_SAVE
LOCGRID 51 51 121 -1.0e30 -1.0e30 0.0 0.25 0.25 0.25 PROB_DENSITY SAVE
LOCSEARCH GRID 5000
LOCMETH EDT_OT_WT 999.0 4 -1 -1 1.70 6 -1.0 1
LOCGAU 0.1 0.0
LOCQUAL2ERR 0.1 0.5 1.0 2.0 99999.9
LOCMAG ML_HB 1000.0 1.40 0.0 1.0 3.74614
```

<dl compact>
<dt> LOCFILES</dt><dd>vstupní data a výstupní soubory</dd>
<dd><dl compact>
<dt> obs/valtice20161009.obs </dt><dd> umístění pozorovaných dat          </dd>
<dt> NLLOC_OBS           </dt><dd> soubor seismických fází ve formátu NLL </dd>
<dt> ./time/jvsvahCMedu  </dt><dd> umístění souborů časových polí         </dd>
<dt> ./loc/valtice       </dt><dd> složka pro výstup výsledků lokace a prefix</dd>
<dt> 0                   </dt><dd> čísla v souborech jsou "little endian" </dd>
</dl></dd>
<dt>LOCGRID</dt><dd>definuje grid, ve kterém se hledá lokace</dd>
<dd><dl compact>
<dt> nx ny nz ox oy oz dx dy dz</dt><dd> rozměry, počátek a krok gridu        </dd>
<dt> MISFIT              </dt><dd> výpočetně jednodušší účelová funkce -- RMS </dd>
<dt> PROB_DENSITY        </dt><dd> jako účelová funkce se počítá PDF          </dd>
<dt> NO_SAVE nebo SAVE   </dt><dd> na disk stačí ukládat až podrobné výsledky </dd>
</dl></dd>
<dt>LOCSEARCH</dt><dd>metoda hledání optima</dd>
<dd><dl compact>
<dt> GRID                </dt><dd> prohledá se celá síť                   </dd>
<dt> 5000                </dt><dd> počet bodů v "mraku" znázorňujícím PDF </dd>
</dl></dd>
<dt>LOCMETH</dt><dd>metoda lokace</dd>
<dd><dl compact>
<dt> EDT_OT_WT           </dt><dd> metoda výpočtu účelové funkce          </dd>
<dt> 1.70                </dt><dd> poměr vP/vS                            </dd>
</dl></dd>
<dt>LOCMAG</dt><dd>výpočet magnituda</dd>
<dd><dl compact>
<dt> ML_HB               </dt><dd> M_L = log(f A)+n log(r/R0) + K(r-R0) + M0  </dd>
<dt> r                   </dt><dd> hypocentrální vzdálenost               </dd>
<dt> A                   </dt><dd> amplituda posunutí v [m]               </dd>
<dt> 1000.0              </dt><dd> f -  úprava jednotek z [m] na [mm]     </dd>
<dt> 1.4                 </dt><dd> n -  geometrický útlum                 </dd>
<dt> 0.0                 </dt><dd> K -  útlumový koeficient               </dd>
<dt> 1.0                 </dt><dd> R0 - referenční vzdálenost             </dd>
<dt> 3.74614             </dt><dd> M0 - referenční magnitudo              </dd>
</dl></dd>
</dl>

 ---  

<a name="tutor1p5"></a>
**Pátá sekce** zadává kresbu státní hranice.
```
MAPLINE  GMT_YX_K ./geog/border_YX_km.txt  0.0 0.0 0.0  SOLID
```
Parametr GMT_YX_K v původním NLL není, jedná se o rozšíření a znamená,
že souřadnice jsou zadány v souřadnicích Křovák, v jednotkách [km].

## Uložení výsledků

Výsledky lokalizačního výpočtu najdeme v souboru `tutor1/loc/valtice.20161009.000827.grid1.loc.hyp`
a obrázky ve složce `tutor1/gmt/`

![valtice.20161009.000827.grid1.loc.LG](img/t1.valtice.20161009.000827.grid1.loc.LG.png)

[hypo3d]: https://github.com/firbas/hypo3d 
