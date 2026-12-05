/*
    Spec: https://progalap.elte.hu/specifikacio/v1/?uuid=8550d2f0-749a-479c-9683-79f6c2b9f99b
    Stuki: https://progalap.elte.hu/stuki/v1/?uuid=1f658204-224a-4b16-a683-0c0cf3938093
*/

int m, n, ind;
int[][] madarak;

beolvasas(out m, out n, out madarak);
feldolgozas(m, n, madarak, out ind);
kiiras(ind);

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

void feldolgozas(int m, int n, int[][] madarak, out int ind) {
    bool van = false;
    int i = 1;
    ind = 0;

    while (!van && i <= m) {
        van = ures(i, n);
        ind = i;
        i++;
    }

    if (!van) ind = 0;
}

void kiiras(int ind) {
    Console.Error.Write("A nap, amelyiken nem láttunk madarat: ");
    Console.WriteLine(ind);
}

bool ures(int i, int n) {
    int j = 1;
    while ((j <= n) && (madarak[i-1][j-1] == 0)) {
        j++;
    }
    return j > n;
}