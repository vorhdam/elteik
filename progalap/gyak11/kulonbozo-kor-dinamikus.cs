/*
    Speci: https://progalap.elte.hu/specifikacio/v1/?uuid=370351be-dd62-45f7-a228-1b446443616d
    Stuki: https://progalap.elte.hu/stuki/v1/?uuid=243a1770-3921-4076-8bda-9754fceb2656
*/

int db;
Dolgozo[] dolgozok;

dolgozok = beolvasas();
db = feldolgozas(dolgozok);
kiiras(db);

Dolgozo[] beolvasas() {
    int n;
    Dolgozo[] dolgozok;

    Console.Error.Write("Add meg hány dolgozó van: ");
    int.TryParse(Console.ReadLine(), out n);

    dolgozok = new Dolgozo[n];
    for (int i = 1; i <= n; i++) {
        Console.Error.Write($"Add meg a(z) {i}. sor elemeit: ");
        int[] be = Console.ReadLine().Split(" ").Select(int.Parse).ToArray();;
        dolgozok[i-1] = new Dolgozo(be[0], be[1]);
    }

    return dolgozok;
}

int feldolgozas(Dolgozo[] dolgozok) {
    int db = 0;

    for(int i = 1; i <= dolgozok.Length; i++) {
        if (!egyidos(i, dolgozok)) db++;
    }
    return db;
}

void kiiras(int db) {
    Console.Error.Write("Összesen ennyi különböző korú dolgozó volt: ");
    Console.WriteLine(db);
}

bool egyidos(int i, Dolgozo[] dolgozok) {
    bool van = false;
    for(int j = i+1; j <= dolgozok.Length; j++) {
        if (dolgozok[i-1].kor == dolgozok[j-1].kor) van = true;
    }
    return van;
}

// Rekordok
record Dolgozo(int kor, int fizetes);