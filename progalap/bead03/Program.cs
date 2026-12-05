/*
    Név:            Horváth Ádám
    Neptun kód:     CVVB7D
    Email cím:      horvath-adam@student.elte.hu
*/

int n, m, db;
int[] y;
int[][] homersekletek;

beolvasas(out n, out m, out homersekletek);
feldolgozas(out db, out y);
kiiras(db, y);

void beolvasas(out int n, out int m, out int[][] homerseklet) {
    Console.Error.Write("Add meg hány sor és oszlop van: ");
    string[]? be = Console.ReadLine()?.Split(" ");

    int.TryParse(be?[0], out n);
    int.TryParse(be?[1], out m);
    homerseklet = new int[n][];

    for (int i = 1; i <= n; i++) {
        Console.Error.Write($"Add meg a(z) {i}. sor elemeit: ");
        // Ha ezt nem írtam ide akkor nem ment át a tesztelőn: StringSplitOptions.RemoveEmptyEntries
        homerseklet[i - 1] = Console.ReadLine()?
            .Split(" ", StringSplitOptions.RemoveEmptyEntries)
            .Select(int.Parse)
            .ToArray();
    }
}

void feldolgozas(out int db, out int[] x) {
    db = 0;
    List<int> l = new List<int>();
    for (int i = 1; i <= n; i++) {
        if (rekorder(i)) {
            db++;
            l.Add(i);
        }
    }
    x = l.ToArray();
}

void kiiras(int db, int[] y) {
    Console.Error.Write("A települések száma, majd sorszámai: ");
    Console.Write(db + " ");
    Console.WriteLine(string.Join(" ", y));
}

bool rekorder(int i) {
    int j = 1;
    while (j <= n && (gyozelmek(i) >= gyozelmek(j))) {
        j++;
    }
    return j > n;
}

int gyozelmek(int i) {
    int db = 0;
    for (int j = 1; j <= m; j++) {
        if (nyertes(i, j)) db++;
    }
    return db;
}

bool nyertes(int i, int j) {
    int k = 1;
    while (k <= n && (homersekletek[i-1][j-1] >= homersekletek[k-1][j-1])) {
           k++;
    }
    return k > n;
}