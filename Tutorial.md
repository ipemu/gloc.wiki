
#### Stručně:


**[Okopírujte](#první-krok-instalace-tutoriálu) si připravené příklady do své složky.   
Běžte do podadresáře tutor1 nebo tutor2   
a spusťte skript `./run_valtice.sh` .**

**Uvidíte, co se stane.**

#### Podrobněji:

Na dvou připravených příkladech [Příklad 1](#ex1) a [Příklad 2](#ex2)
si vyzkoušíme spuštění programů [NonLinLoc] &nbsp;(dále jen [NLL])
a uděláme si představu o&nbsp;možnostech této sady programů.

Kód programů byl upraven, aby se usnadnilo jejich používání v&nbsp;našich podmínkách.
Na dalším přizpůsobení programů se pracuje, upravený kód je dostupný
v&nbsp;repozitáři [GLoc]

Další poznámky a komentáře lze najít na webových stránkách,
které patří k&nbsp;tomuto repozitáři
[https://zacherle.github.io/gloc](https://zacherle.github.io/gloc).
Zde lze nalézt související příspěvky:
* [Vše se točí kolem gridu](https://zacherle.github.io/gloc/2020/04/26/Grid.html)
* [Rychlostní model JV svah ČM metodou tomografie povrchových vln](https://zacherle.github.io/gloc/2020/04/28/jvsvahCMsch.html)

Vlastnosti [NLL] vyzkoušíme na datech seismického jevu Valtice ze dne 2016-10-09.
V&nbsp;[prvním příkladu](#ex1) vyzkoušíme lokaci v&nbsp;používaném 1D modelu edu\_grad.mod, abychom mohli
porovnat s&nbsp;výsledky běžného postupu, a potom ve [druhém příkladu](#ex2) lokaci v&nbsp;3D modelu
podle \[[Shippkus et al., 2018](#schippkus2018)\].

Jaký bude výsledek připravených příkladů vidíme na mapce.

![ohniska valtice20161009](img/map_valtice.png)
<a name="map_valtice"></a>

Mapka 1: Poloha ohniska jevu valtice.20161009 získaná zavedeným postupem
(program [hypo3d] v&nbsp;1D modelu edu\_grad.mod)
a stejného jevu lokalizovaného programem [NLL] v&nbsp;příkladu
[Příklad 1](#ex1) a [Příklad 2](#ex2)



## Instalované programy a modely

Spustitelné programy [NLL] jsou již nainstalovány v&nbsp;adresáři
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

Pokud budeme programy [NLL] jen zkoušet, obejdeme se bez nastavení cesty
k&nbsp;programům v&nbsp;systémovém prostředí. 
Skutečnost, že proměnná prostředí `$PATH` neobsahuje cestu k programům [NLL]
nemusí prakticky vadit. Patří ke stylu používání těchto programů,
že je uživatel nevolá přímo, ale spouští najednou celou posloupnost příkazů
zapsaných v dávkovém souboru. Cestu k programům [NLL] nastavíme mezi prvními 
příkazy dávkového souboru:
```bash
export PATH=/opt/ipe/share/gloc/bin:$PATH
``` 

Při běhu programů [NLL] vzniká více pracovních souborů, které je vhodnější
umístit v&nbsp;domovském adresáři svého uživatelského účtu a nezasahovat
do sdílených oblastí souborového systému.
Dávkový "job" programů [NLL] tedy spouštíme ve vhodném pracovním adresáři
na svém uživatelském účtu. Dále je na příkladu doporučeno, jak pracovní
soubory přehledně uspořádat do podadresářů.

Do sdílené oblasti souborového systému je vhodné umístit data
sdílených rychlostních modelů a případně předpočítaná pole časů šíření.
K&nbsp;tomu byl založen adresář `/data/models/NLL`.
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

Jednotlivé programy [NLL] se spouští postupně prostřednictvím dávkového souboru
ve skriptovacím jazyce `bash`.
Pro tento "job" předem připravíme potřebná vstupní data, parametry programů
a pracovní adresáře.
Mezivýsledky výpočtů si programy [NLL] předávají jako soubory v&nbsp;pracovních adresářích.
Běh programů je řízen podle parametrů načítaných z&nbsp;parametrického souboru.
Parametrický soubor je zpravidla jeden společný pro všechny příkazy volané v&nbsp;rámci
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
konkrétnímu programu. Příslušnost k&nbsp;určitému programu poznáme podle počátečních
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

Předlouhý seznam všech možných parametrů a jejich nastavení je v&nbsp;původní dokumentaci na webových stránkách
[alomax.free.fr/nlloc](http://alomax.free.fr/nlloc/soft7.00/control.html)

### Pracovní adresáře

Pro přehled v&nbsp;souborech skriptů, parametrů, vstupních dat, výsledků a různých pracovních souborů
se osvědčilo následující uspořádání.
V&nbsp;domovském adresáři svého účtu založíme kořenový adresář pojmenovaný podle použitého modelu a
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
jev jeden soubor v&nbsp;příslušném seismickém formátu.
- Rychlostní model se buďto během výpočtu vytvoří podle údajů v&nbsp;parametrickém souboru a nebo
použijeme odkaz na předpřipravený model ve sdíleném adresáři souborového systému.
Proto bude složka `model/` před výpočtem většinou prázdná.
- Podklady pro mapovou kresbu umístíme do souboru `geog/`.

Po spuštění skriptu a úspěšném běhu úlohy najdeme výsledky výpočtu
hlavně ve složce `loc/` a obrázky ve složce `gmt/`.



## Spuštění příkladu

Příklady se snaží ukázat typický běh programů [NLL] v&nbsp;nejjednodušším nastavení.
Ověříme si tak účinek programu ve výchozím nastavení.

<!--
Spouštět připravené příklady zkoušejte vždy jen na kopii ve svém domovském
adresáři, nepoužívejte složku na `/public/` přímo k&nbsp;běhu programů. 
-->
Příklady byly připraveny a jsou funkční jen v&nbsp;tomto specifickém prostředí:
1. Operační systém Linux
2. Domovský adresář uživatelského účtu
3. Instalované GMT verze 5
4. Spustitelné programy [GLoc] &nbsp;(upravený [NonLinLoc]) jsou dostupné
   ve sdílené složce `/opt/ipe/share/gloc/bin`
5. [Příklad 2](#ex2) předpokládá, že soubory modelu jsou předpřipravené
   ve sdílené složce `/data/models/NLL`

Spuštění připravených příkladů je prosté, stačí udělat čtyři kroky:

### První krok: Instalace tutoriálu

Stáhneme zabalené soubory z&nbsp;webu do vhodné složky svého domovského adresáře
a rozbalíme.

| <!-- -->                     | <!-- -->                   |
| ---------------------------- | ------------------------   |
| [tutor.zip](tutor.zip)       | `   unzip tutor.zip`       |
| nebo                         |                            |
| [tutor.tar.gz](tutor.tar.gz) | `   tar xvfz tutor.tar.gz` |


### Druhý krok: Výběr příkladu
Přejdeme do podadresáře
```bash
   cd tutor1
```
nebo 
```bash
   cd tutor2
```
A&nbsp;prohlédneme si obsah složky před výpočtem. 
Obsahuje jen čtyři malé textové soubory:
```bash
run_valtice.sh              dávkový soubor
valtice.nll                 parametrický soubor
obs/valtice20161009.obs     nasazení seismických fází ve formátu NLL
geog/border_YX_km.txt       státní hranice
```
Můžeme si prohlédnout text skriptu run\_valtice.sh a porovnat s&nbsp;jeho komentovaným výpisem
uvedeným v&nbsp;[popisu příkladu 1](Example1) nebo [popisu příkladu 2](Example2), abychom
věděli, co se bude dít po jeho spuštění.

### Třetí krok: Spuštění dávkového souboru
Spustíme skript
```bash
   ./run_valtice.sh
```
Skript si nejprve zkontroluje, zda byl spuštěn ze svého adresáře a 
poběží asi dvě až čtyři minuty.

### Čtvrtý krok: Prohlédneme si, co jsme spáchali
Ve podadresářích složky `tutor1/` vznikne 68 nových souborů o&nbsp;velikosti asi 130 MB,
ve složce `tutor2/` jich vznikne méně.
Výsledky najdeme v&nbsp;podadresáři `loc/`, v&nbsp;souboru `valtice.20161009.000827.grid1.loc.hyp`.
Obrázky najdeme v&nbsp;podadresáři `gmt/` ve formátu PostScript.


<a name="ex1"></a>
## Příklad 1: Lokace ve vlastním 1D modelu 

Příklad ukazuje celý postup zpracování od vytvoření vlastního rychlostního modelu, přes
výpočet polí časů šíření seismických vln po lokaci ohniska a zobrazení výsledků.
Rychlostní model má stejné parametry jako model edu\_grad.mod používaný s&nbsp;programem [hypo3d].
V parametrickém souboru je nakonfigurovaný výpočet magnituda M\_L podle vztahu 
[Scherbaum, Stoll 1983](#scherbaum-stoll1983), shodně s programem [hypo3d].

__Popis parametrického souboru a naprogramovaného dávkového souboru tohoto příkladu
je na zvláštní stránce [Příklad 1 parametry](Example1)__


![valtice.20161009.000827.grid1.loc.LG](img/t1.valtice.20161009.000827.grid1.loc.LG.png)

Nemělo by být překvapením, že výsledky lokace jsou prakticky shodné jako výsledky
programu [hypo3d] v&nbsp;modelu edu\_grad.mod.   
Porovnání několika metod lokace v&nbsp;různých modelech je uvedeno v&nbsp;[mapce na začátku stránky](#map_valtice).
Chyba lokace je zde znázorněná pomocí mraku bodů. Můžeme porovnat tento mrak bodů s&nbsp;chybovou elipsou 
běžného postupu lokace programem [hypo3d].


<a name="ex2"></a>
## Příklad 2: Lokace v&nbsp;předem připraveném 3D modelu

Příklad ukazuje lokaci zemětřesení v&nbsp;již předem připraveném 3D rychlostním modelu a
předem spočítaných polích časů šíření seismických vln pro všechny použité seismické stanice.
Rychlostní model je 3D model podle [Shippkus el al., 2018](#schippkus2018).
Model vnikl postupem popsaným na webové stránce 
[Rychlostní model JV svah ČM metodou tomografie povrchových vln](https://zacherle.github.io/gloc/2020/04/28/jvsvahCMsch.html)
Magnitudo M\_L se počítá podle počátečního nastavení programu [NLL] podle vztahu
[Hutton, Boore 1987](#hutton-boore1987).


__Popis parametrického souboru a naprogramovaného dávkového souboru tohoto příkladu
je na zvláštní stránce [Příklad 2 parametry](Example2)__


![valtice.20161009.000827.grid1.loc.LG](img/t2.valtice.20161009.000827.grid1.loc.LG.png)

V&nbsp;3D modelu jvsvahCMsch je ohnisko lokalizováno hloubce 16 km, tedy o&nbsp;něco menší než v&nbsp;předcházejícím příkladu (24 km).


Porovnat polohu ohniska stejného jevu valtice.20161009 získanou zavedeným postupem
programem [hypo3d] v&nbsp;1D modelu edu\_grad.mod
a stejného jevu lokalizovaného programem [NLL] v&nbsp;příkladu [Příklad 1](#ex1) a [Příklad 2](#ex2)
můžeme na [mapce na začátku stránky](#map_valtice).
[NonLinLoc] uvádí dvojí souřadnice lokalizovaného ohniska. První souřadnice (hvězdička na mapce)
jsou produktem lokačního algoritmu a odpovídají extrému účelové funkce (nejmenší RMS nebo největší
hustota pravděpodobnosti). Druhé souřadnice (kolečko na mapce) jsou produktem statistického
výpočtu a středem chybového elipsoidu.

Pro výpočet magnituda M\_L program [NLL] používá vztahovou formuli podle [Hutton, Boore 1987](#hutton-boore1987)
(IASPEI 1995 standard). V parametrickém souboru je možné změnit přednastavané koeficienty a počítat tak M\_L
i podle jiných vztahů Richterovy koncepce.
Porovnáme-li vypočítané magnitudo, v prvním příkladu jsem spočítali (M\_L = 0.6) stejnou hodnotu jako program [hypo3d],
ve druhém příkladu počítaném v počátečním nastavení je hodnota (M\_L = 0.3) menší.
(V žádném z obou příkladů nejsou splněny předpoklady, jako je odečet amplitudy posunutí na standardním W-A seismografu
a vztahy byly odvozeny pro jiné regiony.)

Je zajímavé, že v&nbsp;obou příkladech program NLLoc přikládá malou váhu nasazení P&nbsp;fáze na nejbližší stanici A001A,
zřejmě z&nbsp;důvodu většího rezidua. Přitom nasazení P&nbsp;fáze na nejbližší stanici je pro lokaci podstatná informace,
která by neměla být potlačována.
Jaké váhy přiřadil program jednotlivým nasazením můžeme zjistit v&nbsp;souboru `loc/valtice.20161009.000827.grid1.loc.hyp`.

Chování programu lze ovlivnit různým nastavením více parametrů. Dále můžeme zkoušet modifikovat nastavení
parametrů programů [NLL] a objevovat jejich význam a účinky.


## Literatura

1. <a id="hutton-boore1987"></a>Hutton, L. K., Boore, D. M.: *The M_L scale in Southern California*.
   BSSA, December 1987, v. 77, p. 2074-2094

2. Lomax A.: NonLinLoc home page. [http://alomax.free.fr/nlloc/](http://alomax.free.fr/nlloc/)

3. <a id="scherbaum-stoll1983"></a> Scherbaum, F., Stoll, D.: *Source parameters and scaling laws
   of the 1978 Swabian Jura (Southwest Germany) aftershocks*. BSSA, 1983, v. 73, 1321-1343

4. <a id="schippkus2018"></a>Schippkus, S., Zigone, D., Bokelmann, G., the AlpArray Working Group:
   *Ambient-noise tomography of the wider Vienna Basin region*.
   Geophysical Journal International, ggy259,
   [(https://doi.org/10.1093/gji/ggy259)](https://doi.org/10.1093/gji/ggy259), 2018


[hypo3d]: https://github.com/firbas/hypo3d 
[GLoc]: https://github.com/zacherle/gloc 
[NLL]: http://alomax.free.fr/nlloc
[NonLinLoc]: http://alomax.free.fr/nlloc
