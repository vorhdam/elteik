/*
    Név:            Horváth Ádám
    Neptun kód:     CVVB7D
    Email cím:      horvath-adam@student.elte.hu
*/

int n, m, k, maxind;
int[][] homersekletek;

beolvasas(out n, out m, out k, out homersekletek);
feldolgozas(n, out maxind);
kiiras(maxind);

void beolvasas(out int n, out int m, out int k, out int[][] homerseklet) {
    Console.Error.Write("Add meg hány sor és oszlop van és a hőmérséklet küszöböt: ");
    string[]? be = Console.ReadLine()?.Split(" ");

    int.TryParse(be?[0], out n);
    int.TryParse(be?[1], out m);
    int.TryParse(be?[2], out k);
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

void feldolgozas(int n, out int maxind) {
    double maxert = atlag(1);
    maxind = 1;

    for (int i = 2; i <= n; i++) {
        if (atlag(i) > maxert) {
            maxert = atlag(i);
            maxind = i;
        }
    }
}

void kiiras(int maxind) {
    Console.Error.Write("A legnagyobb átlagú település sorszáma: ");
    Console.WriteLine(maxind);
}

double atlag(int i) {
    int s = 0;
    for (int j = 1; j <= m; j++) {
        s += homersekletek[i - 1][j - 1];
    }
    return (double)s / m;
}