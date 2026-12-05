/*
    Név:            Horváth Ádám
    Neptun kód:     CVVB7D
    Email cím:      horvath-adam@student.elte.hu
*/

// Deklarálás
int n, kor, darab;
Datum[] datumok;
Datum ma;

// Beolvasás
Console.Error.Write("Add meg hány ember van: ");
int.TryParse(Console.ReadLine(), out n);

datumok = new Datum[n];
string[] be; // Ez a változó csak a beolvasás segíti. A feldolgozásban nincs szerepe.
for (int j = 1; j <= n; j++)
{
    Console.Error.Write("Adj meg egy dátumot: ");
    be = Console.ReadLine().Split(" ");
    datumok[j-1] = new Datum(int.Parse(be[0]), int.Parse(be[1]), int.Parse(be[2]));
}

Console.Error.Write("Adj meg kort és a mai dátumot: ");
be = Console.ReadLine().Split(" ");

kor = int.Parse(be[0]);
ma = new Datum(int.Parse(be[1]), int.Parse(be[2]), int.Parse(be[3]));

// Feldolgozás
darab = 0;
for (int i = 1; i <= n; i++)
{
    if (
        (ma.ev * 10000 + ma.honap * 100 + ma.nap
        - (datumok[i-1].ev * 10000 + datumok[i-1].honap * 100 + datumok[i-1].nap)
        ) > (kor * 10000)
    ) {
        darab++;
    }
}

// Kiírás
Console.Error.Write("Az idősebb emberek száma: ");
Console.WriteLine(darab);

// Rekordok
record Datum(int ev, int honap, int nap);