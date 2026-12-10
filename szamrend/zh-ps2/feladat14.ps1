[string[]]${fajlNevek} = @("abc.txt", "def.txt");

foreach(${fajlNev} in ${fajlNevek}) {
    Remove-Item ${fajlNev} -erroraction silentlycontinue;
}