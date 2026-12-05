#!/bin/bash

echo -e "Bash 3. óra";

while (( $(expr "${lehet1}" \!= "3") )); do
	echo -e "\n\nLehetőségek:";
	echo -e "1) sleep";
	echo -e "2) tee";
	echo -e "3) Kilépés";
	echo -ne "\nMit szeretnél kipróbálni? ";
	read lehet1;
	if (( $(expr "${lehet1}" \= "1") )); then
		echo "Használat: <sleep \"[Szám][Formátum]\">.";
		echo "Alvás bizonyos időre.";
		echo -e "\nLehetséges formátumok";
		echo -e "s - másodperc.";
		echo -e "m - perc.";
		echo -e "h - óra.";
		echo -e "d - nap.";
		echo -e "Példa: <sleep \"2s\">.\n";
		sleep "2s";
	elif (( $(expr "${lehet1}" \= "2") )); then
		echo -e "Paraméterek:";
		echo -e "1) átriányítás nélkül";
		echo -e "2) áritányítással";
		echo -e "3) -a (Append)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <tee [Fájl neve]>.";
			echo "Fájl tartalmának módosítása, soronként, majd az új tartalom kiírása.";
			echo "Fontos: kilépni a CTRL + D kombinációval tudunk.";
			echo "Példa: <tee \"Tartalom.txt\">.\n";
			echo -e "\n";
			tee "Tartalom.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: < | tee [Fájl neve]>.";
			echo "Fájl tartalmának módosítása, soronként, majd az új tartalom kiírása.";
			echo "Példa: <echo -e \"Ez\negy\nteszt!\" | tee \"Tartalom.txt\">.\n";
			echo -e "\n";
			echo -e "Ez\negy\nteszt!" | tee "Tartalom.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <tee -a [Fájl neve]> VAGY < | tee -a [Fájl neve]>.";
			echo "Fájl tartalmának módosítása, soronként, az eddigi tartalom megtartása mellett, majd az új tartalom kiírása.";
			echo "Példa: <echo -e \"Új sor!\" | tee -a \"Tartalom.txt\">.\n";
			echo -e "\n";
			echo -e "Új sor!" | tee -a "Tartalom.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "3") )); then
		echo -e "Kilépés.";
		exit 0;
	else
		echo -e "Ismeretlen lehetőség, kilépés.";
	fi;
	echo "A folytatáshoz nyomd le az ENTER-t.";
	read buta;
done;