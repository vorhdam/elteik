using magas_szintű_mintamegvalósítások;

namespace draga_lakasok;

class Program
{
    static void Main(string[] args)
    {
        int n, k;
        int[] sorszamok;

        Console.Error.Write("Add meg hány lakás van és a minimum árat: ");
        string[] be = Console.ReadLine().Split(" ");
        n = int.Parse(be[0]); k = int.Parse(be[1]);

        Lakas[] lakasok = new Lakas[n];
        for (int j = 1; j <= n; j++)
        {
            Console.Error.Write("Add meg a területet és árat: ");
            be = Console.ReadLine().Split(" ");
            lakasok[j - 1] = new Lakas(int.Parse(be[0]), int.Parse(be[1]));
        }

        
        sorszamok = Mintak.Kivalogat(1, n, i => lakasok[i-1].ar>k, i => i);

        Console.Error.Write("A lakasok száma és sorszámai: ");
        Console.Write($"{sorszamok.Length} {string.Join(" ", sorszamok)}");
    }
    record Lakas(int terulet, int ar);
}
