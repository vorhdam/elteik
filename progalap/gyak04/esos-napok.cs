int n;
int[] mm;
int napokSzama = 0;

Console.Error.Write("napok szama: ");
int.TryParse(Console.ReadLine(), out n);
mm = new int[n];

for(int i = 1; i <= n; i++) {
    Console.Error.Write($"eső a(z) {i}. napon: ");
    int.TryParse(Console.ReadLine(), out mm[i-1]);
}

for(int i = 1; i <= n; i++) {
    if (mm[i-1] > 0) napokSzama++;
}

Console.Error.WriteLine("esős napok száma: ");
Console.WriteLine(napokSzama);