const int MAXN = 100;

int n;
int[] c = new int[MAXN];
int ind = 1;

Console.Error.Write("napok szama: ");
int.TryParse(Console.ReadLine(), out n);

for(int i = 1; i <= n; i++) {
    Console.Error.Write($"hőmérséklet a(z) {i}. napon: ");
    int.TryParse(Console.ReadLine(), out c[i-1]);
}

for(int i = 1; i <= n; i++) {
    if(c[i-1] > c[ind-1]) ind = i;
}

Console.Error.WriteLine("a legmelegebb nap: ");
Console.WriteLine(ind);
