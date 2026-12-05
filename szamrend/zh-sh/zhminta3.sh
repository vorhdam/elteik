#!/bin/bash

# Van a következő adatszerkezetünk:
# 
# Fájl neve,Méret (KB),Utolsó módosítás (év)
# a.txt,2,2005
# Kép.png,403,2026
# Alma.jpg,179,2025
# Jelszavak.txt,7,2026
# Ures.txt,0,1990
# Példák.sh,15,2025
# Receptek.docx,357,2026
#



echo -e "1. feladat\n";
# Irassuk ki ezeket az adatokat egy "Fájlok.txt" nevű fájlba.
echo -e "Fájl neve,Méret (KB),Utolsó módosítás (év)\na.txt,2,2005\nKép.png,403,2026\nAlma.jpg,179,2025\nJelszavak.txt,7,2026\nUres.txt,0,1990\nPéldák.sh,15,2025\nReceptek.docx,357,2026" | tee "Fájlok.txt"

echo -e "\n2. feladat\n";
# Mi a neve az első fájlunknak?
cut -d "," -f "1" "Fájlok.txt" | tail -n "+2" | head -n 1

echo -e "\n3. feladat\n";
# Hány fájl módosult utoljára 2024 előtt?
cut -d "," -f "3" "Fájlok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { if ( $1<2024 ) { sum++; } } END { print sum }'

echo -e "\n4. feladat\n";
# Írjuk ki kisbetűssé alakítva a fájlok neveit, ABC szerinti sorrendben.
cut -d "," -f "1" "Fájlok.txt" | tail -n "+2" | tr "[:upper:]" "[:lower:]" | sort

echo -e "\n5. feladat\n";
# Mekkora a fájlok összmérete?
cut -d "," -f "2" "Fájlok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { sum += $1 } END { print sum }'

echo -e "\n6. feladat\n";
# Írassuk ki az összes .txt kiterjesztésű fájlt a "Szövegek.txt" nevű fájlba.
cat "Fájlok.txt" | grep ".txt" | tee "Szövegek.txt"

echo -e "\n7. feladat\n";
# Hány fájl módosult idén?
cut -d "," -f "3" "Fájlok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { if ( $1==2026 ) { sum++; } } END { print sum }'

echo -e "\n8. feladat\n";
# Készítsünk egy "Fájlok.tar" nevű archívumot,
# aminek a tartalma az "Szövegek.txt" és az "Fájlok.txt"
# nevű fájlok legyen.
tar -cf "Fájlok.tar" "Szövegek.txt" "Fájlok.txt"
echo -e "Archívum létrehozva."

echo -e "\n9. feladat\n";
# Írassuk ki, hogy mi az "Fájlok.tar" nevű archívum tartalma,
# minden sor elé a következő formátumot használva: "[n. fájl] ".
tar -tf "Fájlok.tar" | awk -F "," '{ print "["NR". fájl] "$1 }'

echo -e "\n10. feladat\n";
# Írjuk ki, hogy hány fájlt tartalmaz az "Fájlok.tar" nevű archívum,
# majd csomagoljuk is ki annak a tartalmát.
tar -tf "Fájlok.tar" | wc -l
tar -xf "Fájlok.tar"
echo -e "Archívum kicsomagolva."