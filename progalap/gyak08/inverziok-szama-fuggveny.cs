szamok = beolvas();
db = feldolgoz(beolvas());
kiir(db);

List<int> beolvas()
{
    int n;
    List<int> szamok = new List<int>();

    Console.Error.Write("Adj meg hány számunk van: ");
    int.TryParse(Console.ReadLine(), out n);

    for (int i = 1; i <= n; i++)
    {
        Console.Error.Write("Adj meg egy számot: ");
        szamok.Add(int.Parse(Console.ReadLine()));
    }

    return szamok;
}

int feldolgoz(List<int> szamok)
{
    db = 0;
    for (int i = 1; i <= szamok.Count - 1; i++)
    {
        db += hany(i);
    }
    return db;
}

void kiir(int db)
{
    Console.Error.Write("Az inverziók száma: ");
    Console.WriteLine(db);
}

int hany(int i)
{
    int darab = 0;
    for (int j = i + 1; j <= szamok.Count; j++)
    {
        if (szamok[i - 1] > szamok[j - 1]) darab++;
    }
    return darab;
}