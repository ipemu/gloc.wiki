Gloc is a fork of the NonLinLoc project by A. Lomax
adapted for the location of earthquakes in the Czech Republic.

Here on the wiki pages are notes on the practical use of the program
in a specific installation.


## Instalace

Spustitelné programy NLL jsou nainstalovány v adresáři `/opt/ipe/share/gloc/bin`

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

Pokud budeme programy NLL jen zkoušet, nebudeme cestu k programům nastavovat
v systémovém prostředí. 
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
"jvsvahCMsch" (JV svahy Českého masívu podle Schippkuse 2018), který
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
použijeme odkaz na předpřipravený model ve sdíleném adresáři souborového systému. Proto bude složka `model\`
před výpočtem většinou prázdná.
- Podklady pro mapovou kresbu umístíme do souboru `geog\`.

Po spuštění skriptu a úspěšném běhu úlohy najdeme výsledky výpočtu
hlavně ve složce `loc\` a obrázky ve složce `gmt\`.



## Příklad použití

Příklady se snaží ukázat typický běh programů NLL v nejjednodušším nastavení.
Ověříme si tak účinek programu v převážně defaultním nastavení.

### Lokace ve vlastním 1D modelu 

### Lokace v předem připraveném 3D modelu

