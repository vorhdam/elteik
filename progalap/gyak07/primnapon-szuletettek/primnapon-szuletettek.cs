int n;

Console.Error.Write("Add meg hány ember van: ");
int.TryParse(Console.ReadLine(), out n);

Datum[] datumok = new Datum[n];
for (int j = 1; j <= n; j++) {
    Console.Error.Write("Add milyen nap született: ");
    string[] be = Console.ReadLine().Split(" ");
    datumok[j - 1] = new Datum(int.Parse(be[0]), int.Parse(be[1]), int.Parse(be[2]));
}

int db = 0;
for (int i = 1; i <= n; i++) {
    if (prim(datumok[i-1])) {
        db++;
    }
}

bool prim(Datum d) {
    int i = 2;
    while(i<=d.nap-1 && d.nap % i != 0) {
        i++;
    }
    return i>d.nap-1;
}

Console.Error.Write("A prím napon születettek száma: ");
Console.WriteLine(db);

record Datum(int ev, int ho, int nap);