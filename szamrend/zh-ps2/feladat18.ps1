[int]${nap} = [int]${args}[0];
[IO.FileInfo[]]${fajlok} = (Get-ChildItem -File -Path "..\zh-ps");
${fajlok} = ${fajlok} | Where-Object {$_.LastAccessTime -lt (Get-Date).AddDays(-${nap})};

foreach (${fajl} in ${fajlok}) {
    Write(${fajl}.Name);
}