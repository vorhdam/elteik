[string]${fajlNev} = "emailek.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
foreach(${sor} in ${sorok}) {
    [string]${tisztitottCim} = ${sor} -replace '\s*(pont|dot)\s*', '.' -replace '_', '' -replace '\s+', '' -replace '\s(kukac|at|nospam)\s', '@';
    Write(${tisztitottCim});
}