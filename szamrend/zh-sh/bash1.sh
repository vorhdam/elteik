#!/bin/bash

echo -e "Bash 1";

echo -e "Ferencvárosi TC\nDebreceni VSC\nGyirmót FC Győr\nVasas FC\nGyőri Eto FC\nMezőkövesd\nÚjpesti TC\nBalmazújváros FC\nPuskás Akadémia\nBékéscsaba TC\nSzolnoki MÁV\nFerencváros II.\nNyíregyháza\nSoroksár\nVIII. Kerületi Építők\nDEAC\nDebreceni VSC II.\nSzegedi FC\nSiófok FC\nSzombathelyi Haladás\nZalaegerszegi TE\nÉrd\nMTK Budapest\nKisvárda\nPaks\nKispest-Honvéd\nVideoton\nDiósgyőri VTK\nKecskeméti TE\nSzeged" > "Csapatok.txt";
echo -e "sh (1979)\nBatch (1981)\nBash (1989)\nPowerShell (2006)" > "Script.txt";

while (( $(expr "${lehet1}" \!= "20") )); do
	echo -e "\n\nLehetőségek:";
	echo -e "1) who";
	echo -e "2) date";
	echo -e "3) passwd";
	echo -e "4) pwd";
	echo -e "5) ls / dir";
	echo -e "6) cat";
	echo -e "7) more";
	echo -e "8) head";
	echo -e "9) tail";
	echo -e "10) cd";
	echo -e "11) mkdir";
	echo -e "12) rmdir";
	echo -e "13) mv";
	echo -e "14) cp";
	echo -e "15) touch";
	echo -e "16) rm";
	echo -e "17) chmod";
	echo -e "18) tar";
	echo -e "19) echo";
	echo -e "20) Kilépés";
	echo -ne "\nMit szeretnél kipróbálni? ";
	read lehet1;
	if (( $(expr "${lehet1}" \= "1") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -a (All)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <who>.";
			echo -e "A jelenlegi felhasználó adatainak kiírása.\n";
			who;
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <who -a>.";
			echo -e "Minden felhasználó adatainak kiírása.\n";
			who -a;
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "2") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -f (Formatted)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <date>.";
			echo -e "A jelenlegi dátum lekérése.\n";
			date;
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <date [Formázni kívánt szöveg]>.";
			echo "A jelenlegi dátum lekérése, egy kívánt formátumban.";
			echo -e "\nLehetséges formátumok";
			echo "Év: %Y";
			echo "Hónap: %m";
			echo "Nap: %d";
			echo "Perc: %M";
			echo "Másodperc: %S";
			echo "A formázni kívánt szöveg mindig \"+\" karaketerrel kell, hogy kezdődjön.";
			echo -e "Példa: <date \"+Év: %Y, Hónap: %m, Nap: %d, Óra: %H, Perc: %M, Másodperc: %S\">.\n";
			date "+Év: %Y, Hónap: %m, Nap: %d, Óra: %H, Perc: %M, Másodperc: %S";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "3") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -d (Delete)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <passwd>.";
			echo -e "Jelszó megváltoztatása.\n";
			passwd;
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <passwd -d>.";
			echo -e "Jelszó törlése.\n";
			passwd -d;
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "4") )); then
		echo "Használat: <pwd>.";
		echo -e "A jelenlegi munkakönyvtár kiírása.\n";
		pwd;
	elif (( $(expr "${lehet1}" \= "5") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -R (Recursive)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <ls> VAGY <dir>.";
			echo -e "A jelenlegi munkakönyvtárban az összes fájl és mappa kiíratása.\n";
			ls;
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <ls -R> VAGY <dir -R>.";
			echo -e "A jelenlegi munkakönyvtárban az összes fájl és mappa kiíratása, rekurzívan.\n";
			ls -R;
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "6") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -n (With numbered lines)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <cat [Fájl neve]>.";
			echo "Adott fájl tartalmának kiíratása, soronként.";
			echo -e "Példa: <cat \"Csapatok.txt\">.\n";
			cat "Csapatok.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <cat -n [Fájl neve]>.";
			echo "Adott fájl tartalmának kiíratása, soronként, számozva.";
			echo -e "Példa: <cat -n \"Csapatok.txt\">.\n";
			cat -n "Csapatok.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "7") )); then
		echo "Használat: <more [Fájl neve]>.";
		echo "Adott fájl tartalmának kiíratása, soronként, hogy kiférjen a képernyőre.";
		echo -e "Példa: <more \"ora1.sh\">.\n";
		more "ora1.sh";
	elif (( $(expr "${lehet1}" \= "8") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -n (Lines)";
		echo -e "3) -c (Characters)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <head [Fájl neve]> VAGY < | head>.";
			echo "Adott fájl első 10 sorának a kiíratása.";
			echo -e "Példa: <head \"Csapatok.txt\">.\n";
			head "Csapatok.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <head -n [Sorok száma] [Fájl neve]> VAGY < | head -n [Sorok száma]>.";
			echo "Adott fájl első n sorának a kiíratása.";
			echo -e "Példa: <head -n \"4\" \"Csapatok.txt\">.\n";
			head -n "4" "Csapatok.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <head -c [Byte-ok száma] [Fájl neve]> VAGY < | head -c [Byte-ok száma]>.";
			echo "Adott fájl első n byte-jának a kiíratása.";
			echo -e "Példa: <head -c \"6\" \"Csapatok.txt\">.\n";
			head -c "6" "Csapatok.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "9") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -n (Lines)";
		echo -e "3) -c (Characters)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <tail [Fájl neve]> VAGY < | tail>.";
			echo "Adott fájl utolsó 10 sorának a kiíratása.";
			echo -e "Példa: <tail \"Csapatok.txt\">.\n";
			tail "Csapatok.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <tail -n [Sorok száma] [Fájl neve]> VAGY < | tail -n [Sorok száma]>.";
			echo "Adott fájl utolsó n sorának a kiíratása.";
			echo -e "Példa: <tail -n \"7\" \"Csapatok.txt\">.\n";
			tail -n "7" "Csapatok.txt";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <tail -c [Byte-ok száma] [Fájl neve]> VAGY < | tail -c [Byte-ok száma]>.";
			echo "Adott fájl utolsó n byte-jának a kiíratása.";
			echo -e "Példa: <tail -c \"4\" \"Csapatok.txt\">.\n";
			tail -c "4" "Csapatok.txt";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "10") )); then
		echo "Használat: <cd [Új dolgozó könyvtár mappa neve]>.";
		echo "A jelenlegi munkakönyvtár megváltoztatása.";
		echo "Jelenlegi mappa: \".\"";
		echo "Szülő mappa: \"..\"";
		echo -e "Példa: <cd \".\">.\n";
		cd ".";
	elif (( $(expr "${lehet1}" \= "11") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -p (Do not prompt on error)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <mkdir [Mappa neve]>.";
			echo "Mappa létrehozása.";
			echo -e "Példa: <mkdir \"Mappa\">.\n";
			mkdir "Mappa";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <mkdir -p [Mappa neve]>.";
			echo "Mappa létrehozása és ha már létezik, ne írjon ki hibát.";
			echo -e "Példa: <mkdir -p \"Mappa\">.\n";
			mkdir -p "Mappa";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "12") )); then
		echo "Használat: <rmdir [Mappa neve]>.";
		echo "Mappa törlése.";
		echo -e "Példa: <rmdir \"Mappa\">.\n";
		rmdir "Mappa";
	elif (( $(expr "${lehet1}" \= "13") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -i (Promp on override)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <mv [Forrás fájl] [Célfájl]> VAGY <mv [Forrás fájl] [Célmappa]>.";
			echo "Fájl átnevezése vagy áthelyezése.";
			echo -e "Példa: <mv \"Script.txt\" \"2.txt\">.\n";
			mv "Script.txt" "2.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <mv -i [Forrás fájl] [Célfájl]> VAGY <mv -i [Forrás fájl] [Célmappa]>.";
			echo "Fájl átnevezése vagy áthelyezése, de felülírás esetén kérdezzen rá, hogy mi történjen.";
			echo -e "Példa: <mv -i \"Script.txt\" \"Mappa\">.\n";
			mv -i "Script.txt" "Mappa";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "14") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -n (No override)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <cp [Forrás fájl] [Célfájl]>.";
			echo "Fájl másolása.";
			echo -e "Példa: <cp \"ora1.sh\" \"ora1-1.sh\">.\n";
			cp "ora1.sh" "ora1-1.sh";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <cp -n [Forrás fájl] [Célfájl]>.";
			echo "Fájl másolása, felülírás nélkül.";
			echo -e "Példa: <cp -n \"ora1.sh\" \"ora1-1.sh\">.\n";
			cp -n "ora1.sh" "ora1-1.sh";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "15") )); then
		echo "Használat: <touch [Fájl neve]>.";
		echo "Fájl létrehozása, ha még nem létezik.";
		echo -e "Példa: <touch \"Script.txt\">.\n";
		touch "Script.txt";
	elif (( $(expr "${lehet1}" \= "16") )); then
		echo -e "Paraméterek:";
		echo -e "1) paraméter nélkül";
		echo -e "2) -r (Recursive)";
		echo -e "3) -d (Delete empty folders)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <rm [Fájl neve]> VAGY <rm [Könyvtár neve]>.";
			echo "Fájl vagy egy könyvtáron belüli fájlok törlése.";
			echo -e "Példa: <rm \"Script.txt\">.\n";
			rm "Script.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <rm -r [Könyvtár neve]>.";
			echo "Egy könyvtáron belüli fájlok törlése, az alkönyvtárakon is átmenve.";
			echo -e "Példa: <rm -r \"Mappa\">.\n";
			rm -r "Mappa";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <rm -d [Könyvtár neve]>.";
			echo "Egy könyvtáron belüli üres mappák törlése.";
			echo -e "Példa: <rm -d \"Mappa\">.\n";
			rm -d "Mappa";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "17") )); then
		echo "Használat: <chmod [Felhasználó engedélyek][Csoport engedélyek][Egyéb engedélyek] [Fájl neve]>.";
		echo "Fájlhoz való hozzáférés megadása.";
		echo "Minden engedély esetén a következők összege az engedély:";
		echo "1 - végrehajtás";
		echo "2 - írás";
		echo "4 - olvasás";
		echo -e "Példa: <chmod \"777\" \"Script.txt\">.\n";
		chmod "777" "Script.txt";
	elif (( $(expr "${lehet1}" \= "18") )); then
		echo -e "Paraméterek:";
		echo -e "1) -cf (Create archive)";
		echo -e "2) -xf (Extract archive)";
		echo -e "3) -tf (List elements of archive)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo "Használat: <tar -cf [TAR archívum neve] [1. fájl neve] [2. fájl neve] ... [n. fájl neve]>.";
			echo "Archívum készítése fájlokból.";
			echo -e "Példa: <tar -cf \"Arch.tar\" \"Csapatok.txt\" \"Script.txt\">.\n";
			tar -cf "Arch.tar" "Csapatok.txt" "Script.txt";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <tar -xf [TAR archívum neve]>.";
			echo "Archíum kibontása.";
			echo -e "Példa: <tar -xf \"Arch.tar\">.\n";
			tar -xf "Arch.tar";
		elif (( $(expr "${lehet2}" \= "3") )); then
			echo "Használat: <tar -xf [TAR archívum neve]>.";
			echo "Archíum elemeinek kilistázása.";
			echo -e "Példa: <tar -tf \"Arch.tar\">.\n";
			tar -tf "Arch.tar";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "19") )); then
		echo -e "Paraméterek:";
		echo -e "1) -e (Escape)";
		echo -e "2) -n (No new line)";
		echo -ne "\nMit szeretnél demonstrálni? ";
		read lehet2;
		if (( $(expr "${lehet2}" \= "1") )); then
			echo -e "Használat: <echo -e [Szöveg]>.";
			echo "Szöveg kiíratása, de az új sor escape sequence-eket nem szövegként értelmezve (például \"\\n\", mint új sor).";
			echo "Példa: <echo -e \"2 új sor.\n\">.";
			echo;
			echo -e "2 új sor.\n";
		elif (( $(expr "${lehet2}" \= "2") )); then
			echo "Használat: <echo -n [Szöveg]>.";
			echo -e "Szöveg kiíratása, de a végén új sor nélkül.";
			echo -e "Példa: <echo -n \"Azonos sor.\">.\n";
			echo -n "Azonos sor.";
		else
			echo -e "Ismeretlen lehetőség.";
		fi;
	elif (( $(expr "${lehet1}" \= "20") )); then
		echo -e "Kilépés.";
		exit 0;
	else
		echo -e "Ismeretlen lehetőség, kilépés.";
	fi
	echo "A folytatáshoz nyomd le az ENTER-t.";
	read buta;
done;