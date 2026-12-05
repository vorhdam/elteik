int n;

Console.Error.Write("Add meg hány könyv van: ");
int.TryParse(Console.ReadLine(), out n);

Konyv[] konyvek = new Konyv[n];
for (int j = 1; j <= n; j++)
{
    Console.Error.Write("Add meg a könyv adatait: ");
    string[] be = Console.ReadLine().Split(";");
    konyvek[j-1] = new Konyv(be[0], be[1], int.Parse(be[2]), int.Parse(be[3]));
}

int db = 0;
List<int> y = new List<int>();

for(int i = 1; i <= n; i++) {
    if ((konyvek[i-1].peldanyszam - konyvek[i-1].kolcsonzott) <= 2) {
        db = db + 1;
        y.Add(i);
    }
}

Console.Error.Write("A könyvek száma és sorszámai: ");
Console.WriteLine($"{db} {string.Join(" ", y)}");

record Konyv(string szerzo, string cim, int peldanyszam, int kolcsonzott);