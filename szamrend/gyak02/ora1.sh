#!/bin/bash

if (( $(expr ${#} \!= 2)  )); then
	echo "2 parameter expected.";
	exit 0;
fi

if (( $(expr ${1} = "who") )); then
	if (( $(expr ${2} = "a") )); then
		echo "Használat: <who -a>.";
		echo -e "Minden felhasználó adatainak kiírása.\n";
		who -a;
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <who>.";
		echo -e "A jelenlegi felhasználó adatainak kiírása.\n";
		who;
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <a>.";
	fi
elif (( $(expr ${1} = "date") )); then
	if (( $(expr ${2} = "f") )); then
		echo "Használat: <date [Formázni kívánt szöveg]>.";
		echo "A jelenlegi dátum lekérése, egy kívánt formátumban.";
		echo -e "\nLehetséges formátumok";
		echo "Év: %Y";
		echo "Hónap: %m";
		echo "Nap: %d";
		echo "Perc: %M";
		echo "Másodperc: %S";
		echo "A formázni kívánt szöveg mindig \"+\" karaketerrel kell, hogy kezdődjön.";
		echo -e "Példa: <date \"+%Y-%m-%d, %H:%M:%S\">.\n";
		date "+%Y-%m-%d, %H:%M:%S"
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <date>.";
		echo -e "A jelenlegi dátum lekérése.\n";
		date;
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <f>.";
	fi
elif (( $(expr ${1} = "passwd") )); then
	if (( $(expr ${2} = "d") )); then
		echo "Használat: <passwd -d>.";
		echo -e "Jelszó törlése.\n";
		passwd -d;
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <passwd>.";
		echo -e "Jelszó megváltoztatása.\n";
		passwd;
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <d>.";
	fi
elif (( $(expr ${1} = "pwd") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <pwd>.";
		echo -e "A jelenlegi munkakönyvtár kiírása.\n";
		pwd;
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi;
elif (( $(expr ${1} = "ls") || $(expr ${1} = "dir") )); then
	if (( $(expr ${2} = "r") )); then
		echo "Használat: <ls -R> VAGY <dir -R>.";
		echo -e "A jelenlegi munkakönyvtárban az összes fájl és mappa kiíratása, rekurzívan.\n";
		ls -R;
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <ls> VAGY <dir>.";
		echo -e "A jelenlegi munkakönyvtárban az összes fájl és mappa kiíratása.\n";
		ls;
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <r>.";
	fi
elif (( $(expr ${1} = "cat") )); then
	if (( $(expr ${2} = "n") )); then
		echo "Használat: <cat -n [Fájl neve]>.";
		echo "Adott fájl tartalmának kiíratása, soronként, számozva.";
		echo -e "Példa: <cat -n \"Fajl.txt\">.\n";
		cat -n "Fajl.txt";
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <cat [Fájl neve]>.";
		echo "Adott fájl tartalmának kiíratása, soronként.";
		echo -e "Példa: <cat \"Fajl.txt\">.\n";
		cat "Fajl.txt";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <n>.";
	fi
elif (( $(expr ${1} = "more") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <more [Fájl neve]>.";
		echo "Adott fájl tartalmának kiíratása, soronként, hogy kiférjen a képernyőre.";
		echo -e "Példa: <more \"ora1.sh\">.\n";
		more "ora1.sh";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi
elif (( $(expr ${1} = "head") )); then
	if (( $(expr ${2} = "n") )); then
		echo "Használat: <head -n [Sorok száma] [Fájl neve]>.";
		echo "Adott fájl első n sorának a kiíratása.";
		echo -e "Példa: <head -n 4 \"Fajl.txt\">.\n";
		head -n 4 "Fajl.txt";
	elif (( $(expr ${2} = "c") )); then
		echo "Használat: <head -c [Byte-ok száma] [Fájl neve]>.";
		echo "Adott fájl első n byte-jának a kiíratása.";
		echo -e "Példa: <head -c 6 \"Fajl.txt\">.\n";
		head -c 6 "Fajl.txt";
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <head [Fájl neve]>.";
		echo "Adott fájl első 10 sorának a kiíratása.";
		echo -e "Példa: <head \"Fajl.txt\">.\n";
		head "Fajl.txt";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <n>, <c>.";
	fi
elif (( $(expr ${1} = "tail") )); then
	if (( $(expr ${2} = "n") )); then
		echo "Használat: <tail -n [Sorok száma] [Fájl neve]>.";
		echo "Adott fájl utolsó n sorának a kiíratása.";
		echo -e "Példa: <tail -n 7 \"Fajl.txt\">.\n";
		tail -n 7 "Fajl.txt";
	elif (( $(expr ${2} = "c") )); then
		echo "Használat: <tail -c [Byte-ok száma] [Fájl neve]>.";
		echo "Adott fájl utolsó n byte-jának a kiíratása.";
		echo -e "Példa: <tail -c 4 \"Fajl.txt\">.\n";
		tail -c 4 "Fajl.txt";
	elif (( $(expr ${2} = "default")  )); then
		echo "Használat: <tail [Fájl neve]>.";
		echo "Adott fájl utolsó 10 sorának a kiíratása.";
		echo -e "Példa: <tail \"Fajl.txt\">.\n";
		tail "Fajl.txt";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <n>, <c>.";
	fi
elif (( $(expr ${1} = "cd") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <cd [Új dolgozó könyvtár mappa neve]>.";
		echo "A jelenlegi munkakönyvtár megváltoztatása.";
		echo "Jelenlegi mappa: \".\"";
		echo "Szülő mappa: \"..\"";
		echo -e "Példa: <cd \".\">.\n";
		cd ".";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi
elif (( $(expr ${1} = "mkdir") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <mkdir [Mappa neve]>.";
		echo "Mappa létrehozása.";
		echo -e "Példa: <mkdir \"Mappa\">.\n";
		mkdir "Mappa";
	elif (( $(expr ${2} = "p") )); then
		echo "Használat: <mkdir -p [Mappa neve]>.";
		echo "Mappa létrehozása és ha már létezik, ne írjon ki hibát.";
		echo -e "Példa: <mkdir -p \"Mappa\">.\n";
		mkdir -p "Mappa";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <p>.";
	fi
elif (( $(expr ${1} = "rmdir") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <rmdir [Mappa neve]>.";
		echo "Mappa törlése.";
		echo -e "Példa: <rmdir \"Mappa\">.\n";
		rmdir "Mappa";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi
elif (( $(expr ${1} = "cp") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <cp [Forrás fájl] [Célfájl]>.";
		echo "Fájl másolása.";
		echo -e "Példa: <cp \"ora1.sh\" \"ora1-1.sh\">.\n";
		cp "ora1.sh" "ora1-1.sh";
	elif (( $(expr ${2} = "n") )); then
		echo "Használat: <cp -n [Forrás fájl] [Célfájl]>.";
		echo "Fájl másolása, felülírás nélkül.";
		echo -e "Példa: <cp -n \"ora1.sh\" \"ora1-1.sh\">.\n";
		cp -n "ora1.sh" "ora1-1.sh";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <n>.";
	fi
elif (( $(expr ${1} = "mv") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <mv [Forrás fájl] [Célfájl]> VAGY <mv [Forrás fájl] [Célmappa]>.";
		echo "Fájl átnevezése vagy áthelyezése.";
		echo -e "Példa: <mv \"1.txt\" \"2.txt\">.\n";
		mv "1.txt" "2.txt";
	elif (( $(expr ${2} = "i") )); then
		echo "Használat: <mv -i [Forrás fájl] [Célfájl]> VAGY <mv -i [Forrás fájl] [Célmappa]>.";
		echo "Fájl átnevezése vagy áthelyezése, de felülírás esetén kérdezzen rá, hogy mi történjen.";
		echo -e "Példa: <mv -i \"1.txt\" \"Mappa\">.\n";
		mv -i "1.txt" "Mappa";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <i>.";
	fi
elif (( $(expr ${1} = "touch") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <touch [Fájl neve]>.";
		echo "Fájl létrehozása, ha még nem létezik.";
		echo -e "Példa: <touch \"1.txt\">.\n";
		touch "1.txt";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi
elif (( $(expr ${1} = "rm") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <rm [Fájl neve]> VAGY <rm [Könyvtár neve]>.";
		echo "Fájl vagy egy könyvtáron belüli fájlok törlése.";
		echo -e "Példa: <rm \"1.txt\">.\n";
		rm "1.txt";
	elif (( $(expr ${2} = "r") )); then
		echo "Használat: <rm -r [Könyvtár neve]>.";
		echo "Egy könyvtáron belüli fájlok törlése, az alkönyvtárakon is átmenve.";
		echo -e "Példa: <rm -r \"Mappa\">.\n";
		rm -r "Mappa";
	elif (( $(expr ${2} = "d") )); then
		echo "Használat: <rm -d [Könyvtár neve]>.";
		echo "Egy könyvtáron belüli üres mappák törlése.";
		echo -e "Példa: <rm -d \"Mappa\">.\n";
		rm -d "Mappa";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>, <r>, <d>.";
	fi
elif (( $(expr ${1} = "chmod") )); then
	if (( $(expr ${2} = "default") )); then
		echo "Használat: <chmod [Felhasználó engedélyek][Csoport engedélyek][Egyéb engedélyek] [Fájl neve]>.";
		echo "Fájlhoz való hozzáférés megadása.";
		echo "Minden engedély esetén a következők összege az engedély:";
		echo "1 - végrehajtás";
		echo "2 - írás";
		echo "4 - olvasás";
		echo -e "Példa: <chmod 777 \"1.txt\">.\n";
		touch "1.txt";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <default>.";
	fi
elif (( $(expr ${1} = "tar") )); then
	if (( $(expr ${2} = "cf") )); then
		echo "Használat: <tar -cf [TAR archívum neve] [1. fájl neve] [2. fájl neve] ... [n. fájl neve]>.";
		echo "Archívum készítése fájlokból.";
		echo -e "Példa: <tar -cf \"Arch.tar\" \"Fajl.txt\" \"1.txt\">.\n";
		tar -cf "Arch.tar" "Fajl.txt" "1.txt";
	elif (( $(expr ${2} = "xf") )); then
		echo "Használat: <tar -xf [TAR archívum neve]>.";
		echo "Archíum kibontása.";
		echo -e "Példa: <tar -xf \"Arch.tar\">.\n";
		tar -xf "Arch.tar";
	elif (( $(expr ${2} = "tf") )); then
		echo "Használat: <tar -xf [TAR archívum neve]>.";
		echo "Archíum elemeinek kilistázása.";
		echo -e "Példa: <tar -tf \"Arch.tar\">.\n";
		tar -tf "Arch.tar";
	else
		echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <cf>, <xf>, <tf>.";
	fi
else
	echo -e "Ismeretlen lehetőség.\nMegengedett szövegek: <who>, <date>, <passwd>, <pwd>, <ls>, <dir>, <cat>, <more>, <head>, <tail>, <cd>, <mkdir>, <rmdir>, <mv>, <touch>, <rm>, <chmod>, <tar>.";
fi