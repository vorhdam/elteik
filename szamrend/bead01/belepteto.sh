#!/bin/bash

# Saját megoldás

if (( $(expr $# \= "0") )); then
    echo -e "Adj meg egy kapcsolót is. Pl ($0 -lista | -felismer | -bemehet)";
    exit 1;
fi

if (( $(expr "$1" \= "-lista") )); then
    echo -e "Termek listája:";
    cut -d "," -f "1" "belepteto.dat" | awk -F "," '{ print NR". terem: "$1 }';
elif (( $(expr "$1" \= "-felismer") )); then
    if (( $(expr $# \< "2") )); then
        echo -e "Adj meg egy arcképet is. Pl: ($0 $1 A2456rT67667)";
        exit 1;
    elif (( $(expr $# \> "2") )); then
        echo -e "Egyszerre csak egy arcképet adj meg. Pl: ($0 $1 A2456rT67667)";
        exit 1;
    fi

    sor=$(grep -E "(^|,)$2(,|;)" "user.dat")
    if [ -z "$sor" ]; then
        echo -e "Nem találtunk ilyen arcképet. ($2)";
        exit 1;
    fi

    echo "$sor" | cut -d ";" -f "2,3,4" | awk -F ";" '{ print "Név: "$1"\nCsoport: "$2"\nJogosultság: "$3 }';
elif (( $(expr "$1" \= "-bemehet") )); then
    if (( $(expr $# \< "3") )); then
        echo -e "Adj meg egy arcképet és egy terem nevet is. Pl: ($0 $1 A2456rT67667 I/12)";
        exit 1;
    elif (( $(expr $# \> "3") )); then
        echo -e "Egyszerre csak egy arcképet és egy terem nevet adj meg. Pl: ($0 $1 A2456rT67667 I/12)";
        exit 1;
    fi

    user=$(grep -E "(^|,)$2(,|;)" "user.dat")
    if [ -z "$user" ]; then
        echo -e "Nem találtunk ilyen arcképet. ($2)";
        exit 1;
    fi

    terem=$(grep -E "^$3," "belepteto.dat")
    if [ -z "$terem" ]; then
        echo -e "Nem találtunk ilyen termet. ($3)";
        exit 1;
    fi

    user_jog=$(echo "$user" | cut -d ";" -f "4" | tr "ABC" "321");
    terem_jog=$(echo "$terem" | cut -d "," -f "2" | tr "ABC" "321");

    if (( $(expr "$user_jog" \< "$terem_jog") )); then
        echo -e "Nem mehet be.";
    else
        echo -e "Bemehet";
    fi
else
    echo "Az alábbi kapcsolók léteznek: ($0 -lista | -felismer | -bemehet)";
fi