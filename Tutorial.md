
#### Stručně:

**Okopírujte si připravené příklady do své složky.   
Běžte do podadresáře tutor1 nebo tutor2   
a spusťte skript `./run\_valtice.sh.`**

***Uvidíte co se stane.***

#### Podrobněji:

Na dvou připravených příkladech `tutor1` a `tutor2` si vyzkoušíme spuštění
programů NonLinLoc (dále jen NLL) a uděláme si představu o možnostech
této sady programů.

Kód programů byl upraven, aby se usnadnilo jejich používání v našich podmínkách.
Na dalším přizpůsobení programů se pracuje, upravený kód je dostupný
v repozitáři [GLoc](https://github.com/zacherle/gloc)

Další poznámky a komentáře lze najít na webových stránkách,
které patří k tomuto repozitáři
[https://zacherle.github.io/gloc](https://zacherle.github.io/gloc).
Zde lze nalézt s dále uvedenými příklady související přispěvky:
* [Vše se točí kolem gridu](https://zacherle.github.io/gloc/gloc/2020/04/26/Grid.html)
* [Rychlostní model JV svah ČM metodou tomografie povrchových vln](https://zacherle.github.io/gloc/gloc/2020/04/28/jvsvahCMsch.html)

Vlastnosti NLL vyzkoušíme na datech seismického jevu Valtice ze dne 2016-10-09.
Vyzkoušíme lokaci v používaném 1D modelu edu_grad.mod, abychom mohli
porovnat s výsledky běžného postupu, a potom v 3D modelu podle \[[Shippkus et al., 2018](#schippkus2018)\].

Jaký bude výsledek připravených příkladů vidíme na mapce.

![ohniska valtice20161009](img/map_valtice.png)
<a name="map_valtice"></a>

Mapka 1: Poloha ohniska jevu valtice.20161009 získaná zavedeným postupem
(program hypo3d v 1D modelu edu_grad.mod)
a stejného jevu lokalizovaného programem NLL v příkadu tutor1 a tutor2.



## Instalované programy a modely

Spustitelné programy NLL jsou již nainstalovány v adresáři
`/opt/ipe/share/gloc/bin`

Výpis adresáře
```bash
$ ls -1 /opt/ipe/share/gloc/bin
Grid2GMT5
Grid2Time
LocSum
NLLoc
Time2Angles
Time2EQ
Vel2Grid

```

Pokud budeme programy NLL jen zkoušet, obejdeme se bez nastavení cesty
k programům v systémovém prostředí. 
Skutečnost, že proměnná prostředí `$PATH` neobsahuje cestu k programům NLL
nemusí prakticky vadit. Patří ke stylu používání těchto programů,
že je uživatel nevolá přímo, ale spouští najednou celou posloupnost příkazů
zapsaných v dávkovém souboru. Cestu k programům NLL nastavíme mezi prvními 
příkazy dávkového souboru:
```bash
export PATH=/opt/ipe/share/gloc/bin:$PATH
``` 

Při běhu programů NLL vzniká více pracovních souborů, které je vhodnější
umístit v domovském adresáři svého uživatelského účtu a nezasahovat
do sdílených oblastí souborového systému.
Dávkový "job" programů NLL tedy spouštíme ve vhodném pracovním adresáři
na svém uživatelském účtu. Dále je na příkladu doporučeno, jak pracovní
soubory přehledně uspořádat do podadresářů.

Do sdílené oblasti souborového systému je vhodné umístit data
sdílených rychlostních modelů a případně předpočítaná pole časů šíření.
K tomu byl založen adresář `/data/models/NLL`.
Obsahuje soubory rychlostního modelu
"jvsvahCMsch" (JV svahy Českého masívu podle \[[Shippkus et al., 2018](#schippkus2018)\]), který
se používá ve zde uvedeném příkladu.

Výpis adresáře
```bash
$ ls -1 -s -h /data/models/NLL
celkem 112M
 13M jvsvahCMsch.P.A001.time.buf
1,0K jvsvahCMsch.P.A001.time.hdr
 13M jvsvahCMsch.P.KRUC.time.buf
1,0K jvsvahCMsch.P.KRUC.time.hdr
 13M jvsvahCMsch.P.mod.buf
1,0K jvsvahCMsch.P.mod.hdr
1,0K jvsvahCMsch.P.mod.stations
 13M jvsvahCMsch.P.MYDU.time.buf
1,0K jvsvahCMsch.P.MYDU.time.hdr
 13M jvsvahCMsch.P.NADU.time.buf
1,0K jvsvahCMsch.P.NADU.time.hdr
 13M jvsvahCMsch.P.RUDU.time.buf
1,0K jvsvahCMsch.P.RUDU.time.hdr
 13M jvsvahCMsch.P.SEDU.time.buf
1,0K jvsvahCMsch.P.SEDU.time.hdr
 13M jvsvahCMsch.P.SUPC.time.buf
1,0K jvsvahCMsch.P.SUPC.time.hdr
 13M jvsvahCMsch.P.VRAC.time.buf
1,0K jvsvahCMsch.P.VRAC.time.hdr

```

## Schéma použití NLL

Jendotlivé programy NLL se spouští postupně prostřednictvím dávkového souboru
ve skriptovacím jazyce `bash`.
Pro tento "job" předem připravíme potřebná vstupní data, parametry programů
a pracovní adresáře.
Mezivýsledky výpočtů si programy NLL předávají jako soubory v pracovních adresářích.
Běh programů je řízen podle parametrů načítaných z parametrického souboru.
Parametrický soubor je zpravidla jeden společný pro všechny příkazy volané v rámci
jednoho jobu.

<p align="center">
<img src="img/NLLschema_img1.png" alt="NLL schema" />
<br>
Obr. 1: Schéma předávání dat a parametrů mezi programy NLL
</p>

### Parametrický soubor
Parametry programů jsou soustředěny do textového souboru, který obsahuje
názvy parametrů a jejich hodnoty.
Některé parametry platí pro více programů, ale většina parametrů je určená
konkrétnímu programu. Příslušnost k určitému programu poznáme podle počátečních
písmen.

| program     | parametry  |
|:------------|:----------:|
| Vel2Grid    |   VG       |
| Grid2Time   |   GT       |
| NLLoc       |   LOC      |
| Time2EQ     |   EQ       |

Zapisuje se jeden parametr na řádek, na začátku řádku je název parametru a následují jeho hodnoty.
Pro přehlednost lze parametrický soubor rozčlenit do sekcí podle programů
a přidat komentáře (uvozeno znakem \# na začátku řádku).

Předlouhý seznam všech možných parametrů je v původní dokumentaci na webových stránkách
[alomax.free.fr/nlloc](http://alomax.free.fr/nlloc/soft7.00/control.html)

### Pracovní adresáře

Pro přehled v souborech skriptů, parametrů, vstupních dat, výsledků a různých pracovních souborů
se osvědčilo následující uspořádání.
V domovském adresáři svého účtu založíme kořenový adresář pojmenovaný podle použitého modelu a
případně podle řešené úlohy. Do této složky umístíme dávkový soubor řešené úlohy a parametrický
soubor. Dále založíme podadresáře nazvané podle schématu:

```
   .
   |-jvsvahCMedu       kořenový adresář
   |---geog            geografická data (hranice, řeky)
   |---gmt             výstup obrázků a pracovní soubory GMT
   |---loc             výstupy lokace a pracovní soubory
   |---model           rychlostní model
   |---obs             vstup, nasazení seismických fází
   |---time            pole časů šíření seismických vln
```

Podadresáře naplníme vstupními daty:
- Vstupní data odečtených nasazení seismických fází nahrajeme do složky `obs/`. Pro každý seismický
jev jeden soubor v příslušném seismickém formátu.
- Rychlostní model se buďto během výpočtu vytvoří podle údajů v parametrickém souboru a nebo
použijeme odkaz na předpřipravený model ve sdíleném adresáři souborového systému.
Proto bude složka `model\` před výpočtem většinou prázdná.
- Podklady pro mapovou kresbu umístíme do souboru `geog\`.

Po spuštění skriptu a úspěšném běhu úlohy najdeme výsledky výpočtu
hlavně ve složce `loc\` a obrázky ve složce `gmt\`.



## Spuštění příkladu

Příklady se snaží ukázat typický běh programů NLL v nejjednodušším nastavení.
Ověříme si tak účinek programu ve výchozím nastavení.

Spouštět připravené příklady zkoušejte vždy jen na kopii ve svém domovském
adresáři, nepoužívejte složku na `\public\` přímo k běhu programů. 

Příklady byly připraveny a jsou funkční jen v tomto specifickém prostředí:
1. Operační systém Linux
2. Domovský adresář uživatelského účtu
3. Instalované GMT verze 5
4. Spustitelné programy GLoc (upravený NonLinLoc) jsou dostupné
   ve sdílené složce `/opt/ipe/share/gloc/bin`
5. Příklad `tutor2` předpokládá, že soubory modelu jsou předpřipravené
   ve sdílené složce `/data/models/NLL`

Spuštění připravených příkladů je prosté, stačí udělat čtyři kroky:

### První krok: Instalace tutoriálu
Celý tutoriál okopírujeme do vhodné složky svého domovského adresáře.
Můžeme zvolit ze dvou možností jak získat soubory tutoriálu:
1. Stažením z webu.   
   Ve vhodném pracovním adresáři zadáme příkaz
   ```bash
   git clone https://github.com/zacherle/gloc.wiki.git
   ```   
   stáhneme celé tyto wiki stránky včetně souborů připravených příkladů.
   Vytvoří se podadresář `gloc.wiki\`
2. Překopírováním v lokální síti ze sdílené složky `/public/`.   
   Ve vhodném pracovním adresáři zadáme příkaz
   ```bash
   cp -r /public/SEMENARE_UFZ/gloc.wiki .
   ```
### Druhý krok: Výběr příkladu
Přejdeme do podadresáře
```bash
   cd gloc.wiki/tutor1
```
nebo 
```bash
   cd gloc.wiki/tutor2
```
A prohlédneme si obsah složky před výpočtem. 
Obsahuje jen čtyři malé textové soubory:
```bash
run_valtice.sh              dávkový soubor
valtice.nll                 parametrický soubor
obs/valtice20161009.obs     nasazení seismických fází ve formátu NLL
geog/border_YX_km.txt       státní hranice
```

### Třetí krok: Spuštění dávkového souboru
Spustíme skript
```bash
   ./run_valtice.sh
```
Skript si nejprve zkotroluje, zda byl spuštěn ze svého adresáře a 
poběží asi dvě až čtyři minuty.

### Čtvrtý krok: Prohlédneme si, co jsme spáchali
Ve podadresářích složky `tutor1\` vznikne 68 nových souborů o velikosti asi 130 MB,
ve složce `tutor2\` méně.
Výsledky najdeme v podadresáři `loc\`, v souboru `valtice.20161009.000827.grid1.loc.hyp`.
Obrázky najdeme v podadresáři `gmt\` ve formátu PostScript.


## tutor1: Lokace ve vlastním 1D modelu 

Příklad ukazuje celý postup zpracování od vytvoření vlastního rychlostního modelu, přes
výpočet polí časů šíření seismických vln po lokaci ohniska a zobrazení výsledků.
Rychlostní model má stejné parametry jako model edu_grad.mod používaný s programem hypo3d.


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

Parametrický soubor byl nastaven tak, aby byl co nejjednoduší a obsahoval jen povinné
parametry, abychom ověřili, jak programy pracují pokud je ponecháme ve výchozím nastavení.
Pokouším se vysvětlit význam parametrů především tam, kde jsem je změnil oproti
[originálnímu tutoriálu](http://alomax.free.fr/nlloc/soft7.00/SampleLocation.html)

<a name="tutor1p1"></a>
**První sekce** nastavuje globální parametry.   
Parametr `TRANS NONE` znamená, že zadávané hodnoty souřadnic není třeba transformovat,
jsou přímo v jednotkách [km] a kartézském souřadném systému.
```
CONTROL 1 54321
TRANS NONE
```

 ---   

<a name="tutor1p2"></a>
**Sekce VG** definuje rychlostní model.  
Model odpovídá používanému 1D modelu edu_grad.mod pro program hypo3d.
Model obsahuje vrstvu s gradientem rychlosti mezi hloubkami 0.028km
až po MOHO v hloubce 35 km.
Program Vel2Grid vytvoří podle zadaných parametrů izometrickou síť
s pravidelně vzorkovanými hodnotami pomalosti násobenými krokem sítě,
to je čas za který může seismická vlna projít buňkou gridu.
Rychlostní model pro S vlny není nutné počítat, dále se uvažuje
konstantní poměr rychlostí v_P/v_S=1.70.
 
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
<dt> GTMODE  </dt><dd> 3D síť, nepočítáme úhly paprsků         </dd>
<dd><dl compact>
<dt> GRID3D      </dt><dd> 3D síť                   </dd>
<dt> ANGLES_NO   </dt><dd> nepočítáme úhly paprsků  </dd>
</dl></dd>
<dt> GTSRCE      </dt><dd> souřadnice stanic                       </dd>
</dl>
 ---   

<a name="tutor1p4"></a>
**Sekce LOC** zadává parametry programu NLLoc pro lokaci ohniska
```
LOCFILES obs/valtice20161009.obs NLLOC_OBS ./time/jvsvahCMedu ./loc/valtice 0
LOCGRID 100 100 39 -650.00 -1230.00 -0.50 1.0 1.0 1.0 MISFIT NO_SAVE
LOCGRID 51 51 121 -1.0e30 -1.0e30 0.0 0.25 0.25 0.25 PROB_DENSITY SAVE
LOCSEARCH GRID 5000
LOCMETH EDT_OT_WT 999.0 4 -1 -1 1.70 6 -1.0 1
LOCGAU 0.1 0.0
LOCQUAL2ERR 0.1 0.5 1.0 2.0 99999.9
```

<dl compact>
<dt> LOCFILES</dt><dd>vstupní data a výstupní soubory</dd>
<dd><dl compact>
<dt> obs/valtice20161009.obs </dt><dd> umístění pozorovaných dat          </dd>
<dt> NLLOC_OBS           </dt><dd> soubor seismických fází ve formátu NLL </dd>
<dt> ./time/jvsvahCMedu  </dt><dd> umístění souborů časových polí         </dd>
<dt> ./loc/valtice       </dt><dd> výstup výsledků lokace                 </dd>
<dt> 0                   </dt><dd> čísla "little endian"                  </dd>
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
</dl>
 ---   

<a name="tutor1p5"></a>
**Pátá sekce** zadává kresbu státní hranice.
```
MAPLINE  GMT_YX_K ./geog/border_YX_km.txt  0.0 0.0 0.0  SOLID
```
Parametr GMT_YX_K v původním NLL není, jedná se o rozšíření a znamená,
že souřadnice jsou zadány v souřadnicích Křovák, v jednotkách [km].

## Výsledky tutor1

Výsledky lokalizačního výpočtu najdeme v souboru `tutor1/loc/valtice.20161009.000827.grid1.loc.hyp`
a obrázky ve složce `tutor1/gmt/`

![valtice.20161009.000827.grid1.loc.LG](img/t1.valtice.20161009.000827.grid1.loc.LG.png)

Nemělo by být překvapením, že výsledky lokace jsou prakticky shodné jako výsledky programu hypo3d
v modelu edu_grad.mod.   
Porovnání několika metod lokace v různých modelech je uvedeno v [mapce na začátku stránky](#map_valtice).
Chyba lokace je zde znázorněná pomocí mraku bodů. Můžeme porovnat tento mrak bodů s chybovou elipsou 
běžného postupu lokace programem hypo3d.


## tutor2: Lokace v předem připraveném 3D modelu

Příklad ukazuje lokaci zemětřesení v již předem připraveném 3D rychlostním modelu a
předem spočítaných polích časů šíření seismických vln pro všechny použité seismické stanice.
Rychlostní model je 3D model podle [Shippkus el al., 2018](#schippkus2018).
Model vnikl postupem popsaným na webové stránce 
[Rychlostní model JV svah ČM metodou tomografie povrchových vln](https://zacherle.github.io/gloc/gloc/2020/04/28/jvsvahCMsch.html)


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
Rychlostní model i pole časů šíření pro jednotlivé stanice se načítá ze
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
Viz příklad [tutor1](#tutor1p1).

 ---  

**Sekce LOC** zadává parametry programu NLLoc pro lokaci ohniska
```
LOCFILES obs/valtice20161009.obs NLLOC_OBS /data/models/NLL/jvsvahCMsch ./loc/valtice 0
LOCGRID 100 100 39 -650.00 -1230.00 -0.50 1.0 1.0 1.0 MISFIT NO_SAVE
LOCGRID 51 51 153 -1.0e30 -1.0e30 0.0 0.25 0.25 0.25 PROB_DENSITY SAVE
LOCSEARCH GRID 5000
LOCMETH EDT_OT_WT 999.0 4 -1 -1 1.70 6 -1.0 1
LOCGAU 0.1 0.0
LOCQUAL2ERR 0.1 0.5 1.0 2.0 99999.9
```
Až na umístění tabulek časů šíření ve sdílené složce `/data/models/NLL`
jsou parametry shodné s příkladem  [tutor1](#tutor1p4).

 ---  

**Třetí sekce** zadává kresbu státní hranice.
```
MAPLINE  GMT_YX_K ./geog/border_YX_km.txt  0.0 0.0 0.0  SOLID
```
Viz příklad  [tutor1](#tutor1p5).

## Výsledky tutor2

Výsledky lokalizačního výpočtu najdeme v souboru `tutor2/loc/valtice.20161009.000827.grid1.loc.hyp`
a obrázky ve složce `tutor2/gmt/`

![valtice.20161009.000827.grid1.loc.LG](img/t2.valtice.20161009.000827.grid1.loc.LG.png)

V 3D modelu jvsvahCMsch je ohnisko lokalizováno v o něco menší hloubce 16 km než v předcházejícím příkladu 24 km.

Porovnat polohu ohniska stejného jevu valtice.20161009 získanou zavedeným postupem
programem hypo3d v 1D modelu edu_grad.mod
a stejného jevu lokalizovaného programem NLL v příkadu tutor1 a tutor2 můžeme na
[mapce na začátku stránky](#map_valtice).

Je zajímavé, že v obou příkladech program NLLoc přikládá malou váhu nasazení P fáze na nejblišší stanici A001A,
zřejmě z důvedu většího rezidua. Přitom nasazení P fáze na nejblišší stanici je pro lokaci podstatná informace,
která by neměla být potlačována.

Chování programu lze ovlivnit různým nastavením více parametrů. Dále můžemo zkoušet modifikovat nastavení
parametrů programů NLL a objevovat jejich význam a účinky.


## Literatura

1. Lomax A.: NonLinLoc home page. [http://alomax.free.fr/nlloc/](http://alomax.free.fr/nlloc/)

2. <a id="schippkus2018"></a>Schippkus, S., Zigone, D., Bokelmann, G., the AlpArray Working Group. __Ambient-noise tomography of the wider Vienna Basin region__. Geophysical Journal International, ggy259, [(https://doi.org/10.1093/gji/ggy259)](https://doi.org/10.1093/gji/ggy259), 2018



