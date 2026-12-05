#!/bin/bash

# Van a következő adatszerkezetünk:
# 
# Szám,1. hatvány,2. hatvány,3. hatvány;2,2,4,8;1,1,1,1;11,11,121,1331;4,4,16,64;5,5,25,125;3,3,9,27
#



echo -e "1. feladat\n";
# Irassuk ki ezeket az adatokat egy "Hatványok.txt" nevű fájlba, de
# a pontosvessző karakter helyett új sor karaktert használva.
echo -e "Szám,1. hatvány,2. hatvány,3. hatvány;2,2,4,8;1,1,1,1;11,11,121,1331;4,4,16,64;5,5,25,125;3,3,9,27" | sed "s/\;/\n/g" | tee "Hatványok.txt"

echo -e "2. feladat\n";
# Hány darab számról tartalmaz adatokat a "Hatványok.txt"?
tail -n "+2" "Hatványok.txt" | wc -l

echo -e "\n3. feladat\n";
# Hány szám 1. hatványa kisebb, mint 5?
cut -d "," -f "2" "Hatványok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { if ( $1<5 ) { sum++; } } END { print sum }'

echo -e "\n4. feladat\n";
# Mennyi a 2. hatványok összege?
cut -d "," -f "3" "Hatványok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { sum += $1 } END { print sum }'

echo -e "\n5. feladat\n";
# Írd ki a számokat, növekvő sorrendben,
# a "sorrend.txt" nevű fájlba.
cut -d "," -f "1" "Hatványok.txt" | tail -n "+2" | sort -n | tee "sorrend.txt"

echo -e "\n6. feladat\n";
# Hány hatvány osztható 7-tel?
cut -d "," -f "2,3,4" "Hatványok.txt" | tail -n "+2" | awk -F "," 'BEGIN { sum = 0; } { if ( $1%7==0 ) { sum++; } } END { print sum }'

echo -e "\n7. feladat\n";
# Írassuk ki az összes sort, a következő formátumban:
# a sor elején "[n. szám] ", a végén pedig " []" álljon.
tail -n "+2" "Hatványok.txt" | awk -F "," '{ print "["$1". szám] "$0" []"}'

echo -e "\n8. feladat\n";
# Készítsünk egy "Hatványok.tar" nevű archívumot,
# aminek a tartalma az "Hatványok.txt" és az "sorrend.txt"
# nevű fájlok legyen.
tar -cf "Hatványok.tar" "Hatványok.txt" "sorrend.txt"
echo -e "Archívum létrehozva."

echo -e "\n9. feladat\n";
# Írassuk ki, hogy mi az "Hatványok.tar" nevű archívum tartalma,
# minden sor elé a következő formátumot használva: "(n. fájl) - "[fájl neve]".".
tar -tf "Hatványok.tar" | awk -F "," '{ print "("NR". fájl) - "$1 }'

echo -e "\n10. feladat\n";
# Nézzük meg, hogy tényleg 2 fájlt tartalmaz-e
# a "Hatványok.tar" nevű archívum. Írjuk ki, hogy "Hatványok.tar - 2 fájl, kicsomagolás.",
# ha igen és "Hatványok.tar - nem 2 fájl, helybenhagyás." ha nem.
# Ha 2 fájl van benne, csomagoljuk is ki.
if (( $(expr $(tar -tf "Hatványok.tar" | wc -l) \= 2) )); then
	echo -e "Hatványok.tar - 2 fájl, kicsomagolás.";
else
	echo -e "Hatványok.tar - nem 2 fájl, helybenhagyás.";
fi;