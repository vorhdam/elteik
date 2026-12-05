char[] szinek = ['m', 'p', 't', 'z'];
char[] ertekek = ['7', '8', '9', 't', 'a', 'f', 'k', 'A'];

// Bemenet
Kartya[] kartyak = new Kartya[32];
for (int i = 0; i <= 31; i++)
{
    Console.Error.Write($"Add meg a(z) {i + 1}. kártyát: ");
    string[] be = Console.ReadLine().Split(" ");
    if (!szinek.Contains(char.Parse(be[0])) || !ertekek.Contains(char.Parse(be[1])))
        Console.Error.WriteLine("érvénytelen");
    kartyak[i] = new Kartya(char.Parse(be[0]), char.Parse(be[1]));
}

// Feldolgozás
int ind = 0;
for (int i = 1; i <= 31; i++)
{
    if (kartyak[i-1].ertek == kartyak[i].ertek && ind == 0) { 
        ind = i;
    }
}

// Kiírás
Console.Error.Write("Az egymás mellett lévő azonos kártya: ");
Console.WriteLine(ind);

record Kartya(char szin, char ertek);