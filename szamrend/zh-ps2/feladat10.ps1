[string]${fajlNev} = "szoveg.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
for(${i} = ${sorok}.Count - 1; ${i} -ge 0; ${i}--) {
    Write(${sorok}[${i}]);
}