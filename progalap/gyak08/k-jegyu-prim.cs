int k, p;

beolvas(out k);
feldolgozas(k, out p);
kiiras(k, p);

bool prim(int n) {
    int i = 2;
    while (i <= (n-1) && (n % i != 0)) {
        i++;
    }
    return i > (n-1);
}

int hatvany(int n, int k) {
    if (k == 0) return 1;
    else return n * hatvany(n, k - 1);
}

void beolvas(out int k) {
    Console.Error.Write("Add meg hány számjegyű prímet keresünk: ");
    int.TryParse(Console.ReadLine(), out k);
}

void feldolgozas(int k, out int p) {
    p = hatvany(10, k - 1);
    while (!prim(p)) {
        p++;
    }
}

void kiiras(int k, int p) {
    Console.Error.Write($"A legkisebb {k} jegyű prímszám: ");
    Console.WriteLine(p);
}