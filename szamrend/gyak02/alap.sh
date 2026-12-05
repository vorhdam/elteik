#!/bin/bash



# 0. Kommentek

# Egy soros komment!

# Nincsen több soros
# kommentre
# külön jelölés.



echo -e "1. Kiíratás.";

echo "Ez egy szöveg!";



echo -e "\n\n2. Változók.";

alma="Alma";
gyumolcs="${alma}";
echo "alma=\"${alma}\", gyumolcs=\"${gyumolcs}\"";



echo -e "\n\n3. Escape karakterek.";

echo "dollár: \$, idézőjel: \", új sor: \n";



echo -e "\n\n4. Behelyettesítés.";

whoami="abcd";
valtozo1="${whoami}";
valtozo2="$(whoami)";
echo "valtozo1=\"${valtozo1}\", valtozo2=\"${valtozo2}\"";



echo -e "\n\n5. Ciklusok.";

for (( i=1; i <= 10; i += 1 )); do
	echo "${i}. kiíratás"
done

# Az összes fájl kiíratása, egymás után.
# *.*: Az összes fájl a mappában. Alternatíva: $(dir)
szam=1;
for i in *.*; do
	echo "${szam}. fajl: $i";
	szam=$(expr ${szam} \+ 1 );
done


echo -e "\n\n6. If, else, elif (szám).";

szam=0;
#szam=1;
#szam=2;

if (( $(expr ${szam} \= 1) )); then
	echo "(1) szam = 1";
elif (( $(expr ${szam} \= 2) )); then
	echo "(1) szam = 2";
else
	echo "(1) szam = 0";
fi

# Egyenlő.
if (( $(expr ${szam} \= 0) )); then
	echo "(2) szam = 0";
fi

# Nagyobb egyenlő.
if (( $(expr ${szam} \>= 0) )); then
	echo "(3) szam >= 0";
fi

# Kisebb egyenlő.
if (( $(expr ${szam} \<= 5) )); then
	echo "(4) szam <= 5";
fi

# Nem egyenlő egyenlő.
if (( $(expr ${szam} \!= 7) )); then
	echo "(5) szam != 7";
fi

# ÉS operátor.
if (( $(expr ${szam} \>= 0) && $(expr ${szam} \<= 10) )); then
	echo "(6) 0 <= szam <= 10";
fi

# VAGY operátor.
if (( $(expr ${szam} \= 0) || $(expr ${szam} \= 2) )); then
	echo "(7) szam = 0 || szam = 2";
fi



echo -e "\n\n7. If, else, elif (szöveg).";

szoveg="alma";
#szoveg="körte";
#szoveg="szilva";

if (( $(expr "${szoveg}" \= "körte") )); then
	echo "(1) szoveg = \"körte\"";
elif (( $(expr "${szoveg}" \= "szilva") )); then
	echo "(1) szoveg = \"szilva\"";
else
	echo "(1) szoveg = \"alma\"";
fi

# Nem egyenlő.
if (( $(expr "${szoveg}" \!= "körte") )); then
	echo "(2) szoveg != \"körte\"";
fi

# ÉS operátor.
if (( $(expr ${szoveg} \!= "körte") && $(expr ${szoveg} \!= "szilva") )); then
	echo "(4) szoveg != \"körte\" && szoveg != \"szilva\"";
fi

# VAGY operátor.
if (( $(expr ${szoveg} \= "körte") || $(expr ${szoveg} \= "alma") )); then
	echo "(5) szoveg = \"körte\" || szoveg = \"alma\"";
fi



echo -e "\n\n8. Szám műveletek.";

szam=7;

# Összeadás.
echo "${szam} + 5 = $(expr ${szam} \+ 5 )";

# Kivonás.
echo "${szam} - 5 = $(expr ${szam} \- 5 )";

# Szorzás.
echo "${szam} * 5 = $(expr ${szam} \* 5 )";

# Egész osztás.
echo "${szam} / 5 = $(expr ${szam} \/ 5 )";

# Modulo.
echo "${szam} % 5 = $(expr ${szam} \% 5 )";



echo -e "\n\n9. Szöveg műveletek.";
szoveg1="Ez egy teszt!";
echo "Szöveg: \"${szoveg1}\"";

resz="$(expr substr "${szoveg1}" 4 3)";
echo "Részszövege a 4. karaktertől 3 hosszig: \"${resz}\"";

# Kisbetűs szöveg.
# declare -l kisbetus="${szoveg1}";
#kisbetus="$(awk 'BEGIN { print tolower(ARGV[1]) }' "${szoveg1}")";
kisbetus="$(echo "${szoveg1}" | tr '[:upper:]' '[:lower:]')";
echo "Kisbetűvel, végig: \"${kisbetus}\"";

# Nagybetűs szöveg.
# declare -u nagybetus="${szoveg1}";
#nagybetus="$(awk 'BEGIN { print toupper(ARGV[1]) }' "${szoveg1}")";
nagybetus="$(echo "${szoveg1}" | tr '[:lower:]' '[:upper:]')";
echo "Nagybetűvel, végig: \"${nagybetus}\"";

# Hossz.
hossz="${#szoveg1}";
#hossz="$(awk 'BEGIN { print length(ARGV[1]) }' "${szoveg1}")";
#hossz="$(expr length "${szoveg1}")";
echo "Hossz: ${hossz}";

# Tartalmaz.
if (( $(expr "${szoveg1}" : ".*${resz}") )); then
	echo "\"${szoveg1}\" tartalmazza a \"${resz}\" szöveget.";
fi



echo -e "\n\n10. Paraméterek.";
echo "Száma: ${#}";
for p in ${@}; do
	echo "${p}";
done
