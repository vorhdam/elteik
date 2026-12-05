/*
    Spec: https://progalap.elte.hu/specifikacio/v1/?uuid=9a62ec2d-2922-4529-9988-454ef0d53812
    Stuki: https://progalap.elte.hu/stuki/v1/?uuid=27fdf7ac-a433-4d75-8f80-1b035b50b7f3
*/

int m, n, db;
List<int> y;
int[][] madarak;

beolvasas(out m, out n, out madarak);
feldolgozas(m, n, madarak, out db, out y);
kiiras(db, y);

void beolvasas(out int m, out int n, out int[][] madar) {
    Console.Error.Write("Add meg hány sor és oszlop van: ");
    string[]? be = Console.ReadLine()?.Split(" ");

    int.TryParse(be?[0], out m);
    int.TryParse(be?[1], out n);
    madar = new int[m][];

    for (int i = 1; i <= m; i++) {
        Console.Error.Write($"Add meg a(z) {i}. sor elemeit: ");
        // Ha ezt nem írtam ide akkor nem ment át a tesztelőn: StringSplitOptions.RemoveEmptyEntries
        madar[i - 1] = Console.ReadLine()?
            .Split(" ", StringSplitOptions.RemoveEmptyEntries)
            .Select(int.Parse)
            .ToArray();
    }
}

void feldolgozas(int m, int n, int[][] madarak, out int db, out List<int> y) {
    db = 0;
    y = new List<int>();

    for (int i = 1; i <= m; i++) {
        if (tobbseg(i)) {
            db++;
            y.Add(i);
        }
    }
}

void kiiras(int db, List<int> y) {
    Console.Error.Write("A helységek száma: ");
    Console.WriteLine(db);
    Console.Error.Write("A helységek sorszáma(i): ");
    Console.WriteLine(string.Join(" ", y));
}

bool tobbseg(int i) {
    int j = 1;
    while (j <= n && !(madarak[i-1][j-1] > (maradek(i, j) * 9))) {
        j++;
    }
    return j <= n;
}

int maradek(int i, int j) {
    int s = 0;
    for(int k = 1; k <= n; k++) {
        if (j != k) {
            s += madarak[i-1][k-1];
        }
    }
    return s;
}