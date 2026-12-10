[string]${fajlNev} = "asdlfkhfk.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
for (${i} = 0; ${i} -lt ${sorok}.Length; ${i}++) {
    if (${i} % 2 -eq 0) {
        Write(${sorok}[${i}]) >> "paros.txt"
    }
    else {
        Write(${sorok}[${i}]) >> "paratlan.txt"
    }
}