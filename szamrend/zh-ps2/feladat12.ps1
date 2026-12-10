[string]${fajlNev} = "szoveg2.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
foreach(${sor} in ${sorok}) {
    [string[]]${elemek} = ${sor}.Split(" ");
    [string]${uj} = ${elemek}[1] + " " + ${elemek}[0]
    Write(${uj});
}