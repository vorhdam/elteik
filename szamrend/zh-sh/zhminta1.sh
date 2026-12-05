#!/bin/bash

# Van a következő adatszerkezetünk:
# 
# Név,Igazolvány száma,Osztály
# Kis András,1.008,8
# Nagy Béla,1.003,10
# Kovács Cecil,2.002,9
# Faragó Dénes,1.004,11
# Bognár Emília,2.005,12
#



echo -e "1. feladat\n";
# Irassuk ki ezeket az adatokat egy "Osztaly.txt" nevű fájlba.
echo -e "Kis András,1.008,8\nNagy Béla,1.003,10\nKovács Cecil,2.002,9\nFaragó Dénes,1.004,11\nBognár Emília,2.005,12" | tee "Osztaly.txt"

echo -e "\n2. feladat\n";
# Keressük ki az ABC sorrend szerinti legelső nevet.
cut -d "," -f "1" "Osztaly.txt" | sort | head -n "1"

echo -e "\n3. feladat\n";
# Keressük ki az ABC sorrend szerinti utolsó keresztnevet.
cut -d "," -f "1" "Osztaly.txt" | cut -d " " -f "2" | sort | tail -n "1"

echo -e "\n4. feladat\n";
# Adjuk meg az osztályok átlagát.
cut -d "," -f "3" "Osztaly.txt" | awk -F "," 'BEGIN { sum = 0; n = 0 } { sum += $1; n += 1 } END { print sum / n }'

echo -e "\n5. feladat\n";
# Hány 2-vel kezdődő azonosító van?
cut -d "," -f "2" "Osztaly.txt" | grep -c "2."
# Bónusz kérdés: mi lehet az összefüggés az azonosító
# első karaktere és a nevek között?
echo -e "Az 1-gyel a fiúk, 2-vel a lányok kezdődnek."

echo -e "\n6. feladat\n";
# Írassuk ki az azonosítókat a következő formátumban
# az "Azon.txt" nevű fájlba: 1.000 -> [1] [000]
cut -d "," -f "2" "Osztaly.txt" | sed "s/^/[/g" | sed "s/$/]/g" | sed "s/\./] [/g" | tee "Azon.txt"

echo -e "\n7. feladat\n";
# Az "Osztaly.txt" nevű fájlról készítsünk egy
# biztonsági másolatot "Osztaly2.txt" néven.
cp "Osztaly.txt" "Osztaly2.txt"
echo "Biztonsági másolat elkészítve."

echo -e "\n8. feladat\n";
# Készítsünk egy "Osztaly.tar" nevű archívumot,
# aminek a tartalma az "Osztaly.txt" és az "Osztaly2.txt"
# nevű fájlok legyen.
tar -cf "Osztaly.tar" "Osztaly.txt" "Osztaly2.txt";
echo -e "Archívum létrehozva."

echo -e "\n9. feladat\n";
# Ellenőrízzük le, hogy az "Osztaly.tar" nevű archívum
# tényleg tartalmazza-e az "Osztaly.txt" nevű fájlt.
# Írjuk ki, hogy "Igen.", ha benne van és "Nem.", ha nincs benne.
if (( $(expr $(tar -tf "Osztaly.tar" | grep -c "Osztaly.txt") \= 1) )); then
	echo -e "Igen.";
else
	echo -e "Nem.";
fi;

echo -e "\n10. feladat\n";
# Ellenőrízzük le, hogy az "Osztaly.tar" nevű archívum
# tényleg 2 "txt" kiterjesztésű fájlt tartalmaz-e.
# Írjuk ki, hogy "Igen.", ha pontosan 2 darab van és "Nem.", ha kevesebb vagy több.
if (( $(expr $(tar -tf "Osztaly.tar" | grep -c "txt") \= 2) )); then
	echo -e "Igen.";
else
	echo -e "Nem.";
fi;