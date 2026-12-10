[string]${fajlNev} = "szoveg.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
foreach(${sor} in ${sorok}) {
    [string]${forditott} = "";
    
    [int]${n} = ${sor}.Length
    for(${i} = 0; ${i} -lt ${n}; ${i}++) {
        ${forditott} += ${sor}.Substring(${n} - ${i} - 1, 1)
    }
    Write(${forditott});
}