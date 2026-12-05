int dsz;

Console.Error.Write("Add meg hány tanuló van: ");
int.TryParse(Console.ReadLine(), out dsz);

Diak[] diakok = new Diak[dsz];
for (int j = 1; j <= dsz; j++)
{
    Console.Error.Write("Add meg a nevet és magasságot: ");
    string[] be = Console.ReadLine().Split(" ");
    diakok[j-1] = new Diak(be[0], int.Parse(be[1]));
}

int i = 2;
while(i <= dsz && diakok[i-1].mag >= diakok[i-2].mag)
{
    i++;
}

bool val = i > dsz;
Console.Error.Write("A magasság monoton nő: ");
Console.WriteLine(val ? "IGEN" : "NEM");

record Diak(string nev, int mag);