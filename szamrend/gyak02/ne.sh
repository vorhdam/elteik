#!/bin/bash

# Ezeket NE használjuk!

# (1) Szövegeket tiszteljük meg úgy, hogy
# idézőjelek közé rakjuk őket.
echo Ez egy szöveg!

# (2) Értékadás esetén is.
a=teszt

# (3) Nem fordul le.
#a =teszt

# (4) Néha jó, néha nem.
echo Ez egy $a!

# (5) Nem fordul le.
#echo "dollár: $, idézőjel: "";

# (6) Jó, de van sokkal jobb is.
for i in {1..10}
do
    echo "${i}. kiíratás"
done

# (7) Elviekben jó, de SOKKAL JOBB az expr-es megoldás.
szam=1;
if [ ${szam} -lt 0 ]; then
	echo "szam < 0";
elif [ ${szam} -gt 30 ]; then
	echo "szam > 30";
else
	echo "0 <= szam <= 30";
fi

# (8) Bruh.
echo "$(expr 5 \/ 0)";

# (9) Aki mazohista, annak ajánlom,
# mindenki másnak NEM.
szam=5;
case ${szam} in

	1 | 2)
	echo "szam = 1 || szam = 2";
	;;

	3)
	echo "szam = 3";
	;;

	*)
	echo "Egyéb.";
	;;

esac

# (10) A Bash nem szereti.
ures="";
