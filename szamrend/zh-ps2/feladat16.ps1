[string]${fajlNev} = "neptunok.txt";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
foreach (${sor} in ${sorok}) {
    mkdir(${sor}) > ${null};
    [string]${fajl} = ${sor} + "\read.me";
    New-Item ${fajl} > ${null};
}