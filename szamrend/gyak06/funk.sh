#!/bin/bash

a="1";

echo -e "[funk] a változó: \"${a}\"\n";

#metodus1 "1";

metodus2() {
	echo "[metodus2] Üdvözöllek a metodus2-ből!";
	echo "[metodus2] a változó: \"${a}\"";
}

metodus1() {
	echo "[metodus1] 1. paraméter: \"${a}\"";
	echo "[metodus1] a változó: \"${a}\"";
	a="2";
	echo "[metodus1] a változó: \"${a}\"";
	local a="3";
	echo "[metodus1] a változó: \"${a}\"";
	a="4";
	metodus2;
	echo "[metodus1] a változó: \"${a}\"";
	echo "[metodus1] paraméterek: \"${@}\"";
	echo "[metodus1] paraméterek száma: ${#}";
}

metodus1 "1" "2" "3" "4";
echo -e "\n[funk] a változó: \"${a}\"";
echo "[funk] paraméterek: \"${@}\"";
echo "[funk] paraméterek száma: ${#}";