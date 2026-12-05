int n;
int napokSzama = 0;

Console.Error.Write("napok szama: ");
int.TryParse(Console.ReadLine(), out n);

for(int i = 1; i <= n; i++) {
    Console.Error.Write($"eső a(z) {i}. napon: ");
    if (int.Parse(Console.ReadLine()) > 0) napokSzama++;
}

Console.Error.Write("esős napok száma: ");
Console.WriteLine(napokSzama);