#!/bin/bash

# Van a következő adatszerkezetünk:
# 
# Márka@Rendszám@Kilóméterállás@Évszám
# Volvo@AAA-000@100@2025
# Mercedes-Benz@CDE-183@0@2026
# BMW@GTA-006@5000@2024
# Skoda@WMO-701@6700@2023
# Volvo@PPF-957@0@2026
# Audi@BHJ-465@200@2018
#



echo -e "1. feladat\n";
# Irassuk ki ezeket az adatokat egy "Autok.txt" nevű fájlba.
echo -e "Volvo@AAA-000@100@2025\nMercedes-Benz@CDE-183@0@2026\nBMW@GTA-006@5000@2024\nSkoda@WMO-701@6700@2023\nVolvo@PPF-957@0@2026\nAudi@BHJ-465@200@2018" | tee "Autok.txt"

echo -e "\n2. feladat\n";
# Rájöttünk, hogy mégsem a kukac (@) jellel akarjuk elválasztani
# az adatainkat. Cseréljük ki az összeset vesszőre (,) és írassuk ki
# az "Autok2.txt" nevű fájlba.
sed "s/\@/,/g" "Autok.txt" | tee "Autok2.txt"

echo -e "\n3. feladat\n";
# Írjuk ki a legkorábbi jármű márkáját és rendszámát.
sort -t "," -k4  Autok2.txt | head -n 1 | cut -d "," -f1,2

echo -e "\n4. feladat\n";
# Írjuk ki csökkenő sorrendben a kilóméterállásokat.
cut -d "," -f 3 "Autok2.txt" | sort -r -n

echo -e "\n5. feladat\n";
# Írjuk ki az összes rendszámot, megjelenési sorrendben.
sort -t "," -k4 Autok2.txt | cut -d "," -f 2

echo -e "\n6. feladat\n";
# Mi az átlagos kilóméterállás?
cut -d "," -f 3 "Autok2.txt" | awk -F "," 'BEGIN { sum = 0; n = 0 } { sum += $1; n += 1 } END { print sum / n }';

echo -e "\n7. feladat\n";
# Hány idei autó van?
# cut -d "," -f 4 "Autok2.txt" | awk -F "," 'BEGIN { sum = 0 } { if ($1 == "2026") sum += 1 } END { print sum }';
grep -c "2026" "Autok2.txt"

echo -e "\n8. feladat\n";
# Készítsünk egy "Autok.tar" nevű archívumot,
# aminek a tartalma az "Autok.txt" és az "Autok2.txt"
# nevű fájlok legyen.
tar -cf "Autok.tar" "Autok.txt" "Autok2.txt" 
echo -e "Archívum létrehozva!"

echo -e "\n9. feladat\n";
# Írassuk ki, hogy mi az "Autok.tar" nevű
# archívum tartalma, a fájlokat 1-től számozottan.
tar -tf "Autok.tar" | awk -F "," '{ print NR": "$1 }'

echo -e "\n10. feladat\n";
# Írjuk ki, hogy hány fájlt tartalmaz az "Autok.tar" nevű archívum,
# majd csomagoljuk is ki annak a tartalmát.
tar -tf "Autok.tar" | awk -F "," 'BEGIN { sum = 0 } { sum += 1 } END { print sum }'
tar -xf "Autok.tar"