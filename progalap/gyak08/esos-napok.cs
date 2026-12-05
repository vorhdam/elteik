int n, napokSzama;
int[] mm;

beolvasas(out n, out mm);
feldolgozas(n, mm, out napokSzama);
kiiras(napokSzama);

void beolvasas(out int n, out int[] mm) {
    Console.Error.Write("Add meg a napok számát: ");
    int.TryParse(Console.ReadLine(), out n);
    mm = new int[n];

    for (int i = 1; i <= n; i++) {
        Console.Error.Write($"Eső mennyisége a(z) {i}. napon: ");
        int.TryParse(Console.ReadLine(), out mm[i - 1]);
    }
}

void feldolgozas(int n, int[] mm, out int napokSzama) {
    napokSzama = 0;
    for (int i = 1; i <= n; i++) {
        if (mm[i - 1] > 0) napokSzama++;
    }
}

void kiiras(int napokSzama) {
    Console.Error.Write("Az esős napok száma: ");
    Console.WriteLine(napokSzama);
}
