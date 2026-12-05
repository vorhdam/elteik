int n, k;

Console.Error.Write("Add meg hány lakás van és a minimum árat: ");
string[] be = Console.ReadLine().Split(" ");
n = int.Parse(be[0]); k = int.Parse(be[1]);

Lakas[] lakasok = new Lakas[n];
for (int j = 1; j <= n; j++)
{
    Console.Error.Write("Add meg a területet és árat: ");
    be = Console.ReadLine().Split(" ");
    lakasok[j-1] = new Lakas(int.Parse(be[0]), int.Parse(be[1]));
}

List<int> sorszamok = new List<int>();

for (int i = 1; i <= n; i++) {
    if (lakasok[i-1].ar > k) {
        sorszamok.Add(i);
    }
}

Console.Error.Write("A lakasok száma és sorszámai: ");
Console.Write($"{sorszamok.Count} {string.Join(" ", sorszamok)}");

record Lakas(int terulet, int ar);