const int MAXN = 100;

int n;
int[] mm = new int[MAXN];
int szum = 0;

Console.Error.Write("napok száma: ");
int.TryParse(Console.ReadLine(), out n);

for(int i = 1; i <= n; i++) {
    Console.Error.Write($"eső a(z) {i}. napon: ");
    int.TryParse(Console.ReadLine(), out mm[i-1]);
}

for(int i = 1; i <= n; i++) {
    szum += mm[i-1];
}

Console.Error.Write("összes esőzés mennyisége: ");
Console.WriteLine(szum);