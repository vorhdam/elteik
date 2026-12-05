// Deklarálás
List<int> szamok = new List<int>();
int db;
int n;

// Beolvasás
Console.Error.Write("Adj meg hány számunk van: ");
int.TryParse(Console.ReadLine(), out n);
        
for (int i = 1; i <= n; i++) {
    Console.Error.Write("Adj meg egy számot: ");
    szamok.Add(int.Parse(Console.ReadLine()));
}

// Feldolgozás
db = 0;
for (int i = 1; i <= szamok.Count-1; i++) {
    for (int j = i+1; j <= szamok.Count; j++) {
        if (szamok[i-1] > szamok[j-1]) db++;
    }
}

// Kiírás
Console.Error.Write("Az inverziók száma: ");
Console.WriteLine(db);
