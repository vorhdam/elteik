[string]${fajlNev} = "neptunok.txt";
[string]${szoveg} = "a";

[bool]${letezik} = Test-Path ${fajlNev};
if (${letezik} -ne ${True}) {
    Write("Nem létezik");
    return;
}

[string[]]${sorok} = Get-Content -Path ${fajlNev};
foreach (${sor} in ${sorok}) {
    if(${sor}.Contains(${szoveg})) {
        try {
            throw new-object Exception "Benne van a szöveg";
        }
        catch {
            Write("Benne van a szöveg");
            continue;
        }
    }
    Write(${sor});
}