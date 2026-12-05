int n;

Console.Error.Write("Add ember van: ");
int.TryParse(Console.ReadLine(), out n);

int[] napok = new int[n];
for (int j = 1; j <= n; j++)
{
    Console.Error.Write("Add milyen nap született: ");
    napok[j-1] = int.Parse(Console.ReadLine());
}

int db = 0;

for(int i = 1; i <= n; i++) {
    if (paros(i-1)) db = db + 1;
}


Console.Error.Write("A páros nap születettek száma: ");
Console.Write(db);

bool paros(int i) {
    return napok[i] % 2 == 0;
}