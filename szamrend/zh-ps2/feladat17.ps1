[IO.FileInfo[]]${fajlok} = (Get-ChildItem -File -Path "konyvtar");

foreach (${fajl} in ${fajlok}) {
    [string]${fajlNev} = ${fajl}.Name;
    [string]${tipus} = ${fajlNev}.Split('.')[1]
    try {
        mkdir(${tipus})  > ${null};
    }
    catch {}
    [string]${hely} = "konyvtar\" + ${fajlNev};
    Copy-Item ${hely} ${tipus};
}