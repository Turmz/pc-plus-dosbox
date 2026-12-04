# Det originale PC-Plus på en ny computer

Med denne mappe kører det rigtige, gamle PC-Plus på en moderne Windows-, Mac- eller Linux-computer - præcis som på den gamle bærbare, med alle regnskaber. Det sker i DOSBox-X, et gratis program der efterligner en gammel DOS-pc.

> **Dette repository er et startsæt, ikke en færdig installation.** Det indeholder kun startfilerne og opsætningen til DOSBox-X. PC-Plus og regnskabsdata følger **ikke** med. Du kloner det ned på din egen computer og lægger selv din egen kopi af PC-Plus fra den gamle maskine ind (trin 1 og 2 nedenfor).


## Opsætning

### 1. FLYT PC-PLUS FRA DEN GAMLE BÆRBARE

PC-Plus ligger normalt i mappen `C:\PCPLUS` på den gamle computer.
Programmet hedder `PCPLUS.COM`, og regnskaberne ligger i samme mappe (eller i undermapper).

  a) Sæt et USB-stik i den gamle bærbare.
  b) Kopiér HELE mappen `C:\PCPLUS` over på USB-stikket. (Windows XP: åbn `Denne computer`, højreklik på mappen `PCPLUS`, vælg `Kopiér`, åbn USB-stikket, højreklik og vælg `Sæt ind`.)
  c) **Hvis USB-stikket ikke virker på den gamle maskine**: brug en diskette, PC-Plus' egen sikkerhedskopi til A:, eller et netværkskabel.

**Rør ikke ved filerne på den gamle maskine - det er en kopi.**


### 2. KLARGØR DEN NYE COMPUTER

  a) Installér DOSBox-X (gratis): https://dosbox-x.com
  b) Klon dette repository til et sted uden mellemrum i navnet, fx `C:\PCPLUS-DOS` (Windows) eller `PCPLUS-DOS` i din hjemmemappe (Mac/Linux):

     ```
     git clone https://github.com/Turmz/pc-plus-dosbox.git PCPLUS-DOS
     ```

     (Ingen Git? Klik på **Code > Download ZIP** på GitHub-siden, pak filen ud og omdøb mappen til `PCPLUS-DOS`.)
  c) Kopiér mappen PCPLUS fra USB-stikket ind i undermappen `C` her, så den ligger som: `PCPLUS-DOS\C\PCPLUS\PCPLUS.COM`


### 3. START

  - **Windows**: dobbeltklik `Start PC-Plus (Windows).bat`
  - **Mac**:     dobbeltklik `Start PC-Plus (Mac).command` (første gang: højreklik > Åbn, fordi den ikke er fra App Store)
  - **Linux**:   kør `./start-pcplus-linux.sh`

  Fuld skærm: `Alt`+`Enter` (Mac: `Option`+`Enter` eller `Video` > `Fullscreen`).

## Funktioner

### UDSKRIFTER

- Når PC-Plus udskriver til printeren (`LPT1`), gemmes hver side som et PNG-billede i mappen `Udskrifter`. Det kan åbnes og printes på enhver printer. *(Står PC-Plus til en anden printertype end Epson/IBM, så vælg en Epson-kompatibel printer i PC-Plus' opsætning. På Windows kan du alternativt ændre `printoutput = png` til `printoutput = printer` i `dosbox-x.conf` for at udskrive direkte eller bruge "Microsoft Print to PDF".)*

### SIKKERHEDSKOPI
PC-Plus kan kun tage sikkerhedskopi til diskettedrev `A:`. Her er `A:` i stedet mappen `DISKETTE` - så PC-Plus' egen sikkerhedskopi virker igen, og kopierne havner i en almindelig mappe.

Den nemmeste sikkerhedskopi af ALT er dog bare at kopiere hele denne mappe (`PCPLUS-DOS`) til et USB-stik eller en sky-mappe en gang imellem. Mappen indeholder dine regnskaber, så brug helst et krypteret USB-stik eller en krypteret skytjeneste.

**Skub aldrig din egen kopi tilbage til GitHub.** Dit PC-Plus-program, dine regnskaber, sikkerhedskopier og udskrifter ligger i `C`, `DISKETTE` og `Udskrifter`. `.gitignore` holder dem ude af Git, men `git add -f`, en ændret `.gitignore` eller data gemt i andre mapper kan stadig få dem med. Bruger du Git til din kopi, så tjek `git status` før hver commit.


### HVIS NOGET DRILLER
- **DOSBox-X er ikke installeret**: installér fra https://dosbox-x.com (på Windows i standardmappen).
- **Mærkelige tegn i stedet for æ ø å**: tjek at linjerne `country = 45,865` og `keyboardlayout = dk` står i `dosbox-x.conf`.
- **Programmet hedder noget andet end `PCPLUS.COM`**: ret sidste `PCPLUS` i startfilen til det rigtige navn.