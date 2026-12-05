int n;

Console.Error.Write("Add meg hány nap van: ");
int.TryParse(Console.ReadLine(), out n);

Nap[] napok = new Nap[n];
for (int j = 1; j <= n; j++)
{
    Console.Error.Write("Add meg minimum és maximum hőmérsékletet: ");
    string[] be = Console.ReadLine().Split(" ");
    napok[j-1] = new Nap(int.Parse(be[0]), int.Parse(be[1]));
}

int ind = 1;
int ert = napok[0].min - napok[0].max;

for (int i = 2; i < n; i++) {
    if ((napok[i-1].min - napok[i-1].max) > ert) {
        ert = napok[i-1].min - napok[i-1].max;
        ind = i;
    }
}

Console.Error.Write("A legkisebb különségű nap: ");
Console.WriteLine(ind);

record Nap(int min, int max);