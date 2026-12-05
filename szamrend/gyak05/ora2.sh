#!/bin/bash

echo -e "Bash 2. óra";

while (( $(expr "${lehet1}" \!= "20") )); do
	echo -e "\n\nLehetőségek:";
	echo -e "1) grep";
	echo -e "2) cut";
	echo -e "3) wc";
	echo -e "4) sort";
	echo -e "5) tr";
	echo -e "6) sed";
	echo -e "7) awk";
	echo -e "8) Kilépés";
	echo -ne "\nMit szeretnél kipróbálni? ";
	read lehet1;
	if (( $(expr "${lehet1}" \= "1") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -i (Ignore case)";
		echo -e "3) -c (Count of results)";
		echo -e "4) -v (Inverse search)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <grep [Minta] [Fájl neve]> VAGY < | grep [Minta]>.";
			echo "Fájl soraiban való keresés.";
			echo -e "Példa: <grep \"Windows\" \"OS.txt\">.\n";
			grep "Windows" "OS.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <grep -i [Minta] [Fájl neve]> VAGY < | grep -i [Minta]>.";
			echo "Fájl soraiban való keresés, a kis-és nagybetűk figyelmen kívül hagyásával.";
			echo -e "Példa: <grep -v \"WinDOws\" \"OS.txt\">.\n";
			grep -i "WinDOws" "OS.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <grep -c [Minta] [Fájl neve]> VAGY < | grep -c [Minta]>.";
			echo "Fájl soraiban való keresés és a találatok számának kiírása.";
			echo -e "Példa: <grep -c \"Linux\" \"OS.txt\">.\n";
			grep -c "Linux" "OS.txt";
		elif (( $(expr "${lehet2}" \= "4") )); then
			echo "Használat: <grep -v [Minta] [Fájl neve]> VAGY < | grep -v [Minta]>.";
			echo "Fájl soraiban való keresés és a nem egyező sorok kiíratása.";
			echo -e "Példa: <grep -v \"Windows\" \"OS.txt\">.\n";
			grep -v "Windows" "OS.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "2") )); then
		echo "Használat: <cut -d [Delimiter] -f [Mező,Mező,...,Mező] [Fájl neve]> VAGY < | cut -d [Delimiter] -f [Mező,Mező,...,Mező]>.";
		echo "Fájl sorainak felbontása a delimiter mentén, majd a kívánt sorok mezőinek kiíratása.";
		echo -e "Példa: <cut -d \",\" -f 1 \"Adat.txt\">.\n";
		cut -d "," -f 1 "Adat.txt";
	elif (( $(expr "${lehet1}" \= "3") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -l (Line count)";
		echo -e "3) -c (Byte count)";
		echo -e "4) -m (Character count)";
		echo -e "5) -w (Word count)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <wc [Fájl neve]>.";
			echo "Fájl sor-, szó-és byte-számának a kiíratása.";
			echo -e "Példa: <wc \"Adat.txt\">.\n";
			wc "Adat.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <wc -l [Fájl neve]>.";
			echo "Fájl sorszámának a kiíratása.";
			echo -e "Példa: <wc -l \"Adat.txt\">.\n";
			wc -l "Adat.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <wc -c [Fájl neve]>.";
			echo "Fájl byte-számának a kiíratása.";
			echo -e "Példa: <wc -c \"Adat.txt\">.\n";
			wc -c "Adat.txt";
		elif (( $(expr "${lehet2}" \= "4") )); then
			echo "Használat: <wc -m [Fájl neve]>.";
			echo "Fájl karakterszámának a kiíratása.";
			echo -e "Példa: <wc -m \"Adat.txt\">.\n";
			wc -m "Adat.txt";
		elif (( $(expr "${lehet2}" \= "5") )); then
			echo "Használat: <wc -w [Fájl neve]>.";
			echo "Fájl szószámának a kiíratása.";
			echo -e "Példa: <wc -w \"Adat.txt\">.\n";
			wc -w "Adat.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "4") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -r (Reverse)";
		echo -e "3) -k (By column)";
		echo -e "4) -n (Numeric)";
		echo -e "5) -t (Tabulator)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <sort [Fájl neve]>.";
			echo "Fájl sorainak rendezése, a szóköz tabulátor által felbontott első oszlop által.";
			echo -e "Példa: <sort \"Szam.txt\">.\n";
			sort "Szam.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <sort -r [Fájl neve]>.";
			echo "Fájl sorainak rendezése, a szóköz tabulátor által felbontott első oszlop által, fordított sorrendben.";
			echo -e "Példa: <sort -r \"Szam.txt\">.\n";
			sort -r "Szam.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <sort -k[Oszlop száma] [Fájl neve]>.";
			echo "Fájl sorainak rendezése, a szóköz tabulátor által felbontott kívánt oszlop által.";
			echo -e "Példa: <sort -k2 \"Szam.txt\">.\n";
			sort -k2 "Szam.txt";
		elif (( $(expr "${lehet2}" \= "4") )); then
			echo "Használat: <sort -n [Fájl neve]>.";
			echo "Fájl sorainak rendezése, a szóköz tabulátor által felbontott kívánt oszlop által.";
			echo -e "Példa: <sort -n \"Szam.txt\">.\n";
			sort -n "Szam.txt";
		elif (( $(expr "${lehet2}" \= "5") )); then
			echo "Használat: <sort -k[Oszlop száma] [Fájl neve]>.";
			echo "Fájl sorainak rendezése, a kívánt tabulátor által felbontott első oszlop által.";
			echo -e "Példa: <sort -t \",\" -n -k2 \"Szam.txt\">.\n";
			sort -t "," -n -k2 "Szam.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "5") )); then
		echo "Használat: <tr \"[Cserélendő 1][Cserélendő 2]...[Cserélendő N]\" \"[Csere erre 1][Csere erre 2]...[Csere erre N]\">.";
		echo "Input szöveg karaktereinek cseréje.";
		echo "Lehetséges formátumok:";
		echo "\"[a-z]\" / \"[:lower:]\" - az összes kisbetű, a-tól z-ig";
		echo "\"[A-Z]\" / \"[:upper:]\" - az összes nagybetű, a-tól z-ig";
		echo "\"[0-9]\" / \"[:digit:]\" - az összes numerikus karakter, 0-tól 9-ig";
		echo -e "Példa: <echo \"11012\" | tr \"102\" \"0ab\">.\n";
		echo "11012" | tr "102" "0ab";
	elif (( $(expr "${lehet1}" \= "6") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -i (Inline replace)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <sed [Opció] [Fájl neve]> VAGY < | sed [Opció]>.";
			echo "Fájlban vagy inputon lévő szövegben csere.";
			echo "Lehetséges opciók:";
			echo "\"s/[Mit]/[Mire]/\" - adott szöveg első előfordulásának cseréje másik szövegre (1-től kezdve).";
			echo "\"s/[Mit]/[Mire]/[n]\" - adott szöveg nedik előfordulásának cseréje másik szövegre (1-től kezdve).";
			echo "\"s/[Mit]/[Mire]/g\" - adott szöveg összes előfordulásának cseréje másik szövegre.";
			echo "\"s/^/[Mit]/\" - adott szöveg összes sorának elejére való beillesztés.";
			echo "\"s/$/[Mit]/\" - adott szöveg összes sorának végére való beillesztés.";
			echo "\"y/[Karakterről 1][Karakterről 2]...[Karakterről n]/[Karakterre 1][Karakterre 2]...[Karakterre n]/\" - adott karakterek összes előfordulásának cseréje másik karakterre.";
			echo -e "Példa 1: <echo \"Ez egy teszt!\" | sed \"s/e/[e]/\";>.";
			echo -e "Példa 2: <echo \"Ez egy teszt!\" | sed \"s/e/[e]/2\";>.";
			echo -e "Példa 3: <echo \"Ez egy teszt!\" | sed \"s/e/[e]/g\";>.";
			echo -e "Példa 4: <sed \"s/,/:/g\" \"Nevek.txt\";>.";
			echo -e "Példa 5: <sed \"s/^/[ELEJE] /g\" \"Nevek.txt\";>.";
			echo -e "Példa 6: <sed \"s/$/[VÉGE] /g\" \"Nevek.txt\";>.\n";
			echo "Ez egy teszt!" | sed "s/e/[e]/";
			echo -e "\n";
			echo "Ez egy teszt!" | sed "s/e/[e]/2";
			echo -e "\n";
			echo "Ez egy teszt!" | sed "s/e/[e]/g";
			echo -e "\n";
			sed "s/,/:/g" "Nevek.txt";
			echo -e "\n";
			sed "s/^/[ELEJE] /g" "Nevek.txt";
			echo -e "\n";
			sed "s/$/ [VÉGE]/g" "Nevek.txt";
			echo -e "\n";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <sed -i [Opció] [Fájl neve]>.";
			echo "Fájlban lévő szövegben csere, azonos fájlba való felülírással.";
			echo -e "Példa: <sed -i \"s/,/:/\" \"Nevek.txt\">.\n";
			sed -i "s/,/:/" "Nevek.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "7") )); then
		echo "Használat: < | awk -F [Delimiter] '[Opciók]' [Paraméterek]> VAGY <awk -F [Delimiter] '[Opciók]' [Fájl neve]> VAGY <awk -F [Delimiter] '[Opciók]' [Paraméterek]>.";
		echo "Szöveg és fájl manipuláció.";
		echo "Lehetséges opciók:";
		echo "BEGIN { ... } - kezdeti blokk";
		echo "END { ... } - végblokk";
		echo "print - kiíratás";
		echo "\$0 - a teljes sor";
		echo "\$[n] - nedik mező";
		echo "ARGC - paraméterek száma";
		echo "ARGV[n] - nedik paraméter (0-tól kezdve)";
		echo "for ( i = [Kezdet]; i < [Vég]; i++) { ... } - for ciklus";
		echo "Példa 1: <awk 'BEGIN { for (i = 0; i < 5; i++) { print i\". kiíratás.\" } }'>.";
		echo "Példa 2: <awk 'BEGIN { for (i = 0; i < ARGC; i++) { print i\". paraméter: \"\\\"ARGV[i]\"\\\".\" } }' \"1\" \"2\" \"3\";>.";
		echo "Példa 3: <echo -e \"1,2,3\\n4,5,6\" | awk -F \",\" '{ print \$1\" / \"\$3 }';>.";
		echo "Példa 4: <echo -e \"1,2,3\\n4,5,6\" | awk -F \",\" 'BEGIN { print \"1. oszlop / 3. oszlop\" } { print $1\" / \"$3 }';>.";
		echo "Példa 5: <echo -e \"1\\n2\\n3\\n\" | awk -F \",\" 'BEGIN { sum = 0 } { sum += \$1 }';>.";
		echo "Példa 6: <echo -e \"1\\n2\\n3\\n\" | awk -F \",\" 'BEGIN { sum = 0 } { sum += \$1 } END { print sum }';>.";
		echo "Példa 7: <echo -e \"1\\n2\\n3\\n\" | awk -F \",\" '{ print NR\". sor: \"\$1 }';>.";
		echo "Példa 8: <echo -e \"1,2,3\\n2,3,4\\n3,4,5\\n\" | awk -F \",\" '{ print NR\". sor: \"\$0 }';>.";
		echo -e "\n";
		awk 'BEGIN { for (i = 0; i < 5; i++) { print i". kiíratás." } }';
		echo -e "\n";
		awk 'BEGIN { for (i = 0; i < ARGC; i++) { print i". paraméter: \""ARGV[i]"\"." } }' "1" "2" "3";
		echo -e "\n";
		echo -e "1,2,3\n4,5,6" | awk -F "," '{ print $1" / "$3 }';
		echo -e "\n";
		echo -e "1,2,3\n4,5,6" | awk -F "," 'BEGIN { print "1. oszlop / 3. oszlop" } { print $1" / "$3 }';
		echo -e "\n";
		echo -e "1\n2\n3\n" | awk -F "," 'BEGIN { sum = 0 } { sum += $1 }';
		echo -e "\n";
		echo -e "1\n2\n3\n" | awk -F "," 'BEGIN { sum = 0 } { sum += $1 } END { print sum }';
		echo -e "\n";
		echo -e "1\n2\n3\n" | awk -F "," '{ print NR". sor: "$1 }';
		echo -e "\n";
		echo -e "1,2,3\n2,3,4\n3,4,5\n" | awk -F "," '{ print NR". sor: "$0 }';
		echo -e "\n";
	elif (( $(expr "${lehet1}" \= "8") )); then
		echo -e "Kilépés.";
		exit 0;
	else
		echo -e "Ismeretlen lehetőség, kilépés.";
	fi;
	echo "A folytatáshoz nyomd le az ENTER-t.";
	read buta;
done;