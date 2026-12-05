using magas_szintű_mintamegvalósítások;
namespace kulonbozo_kor;

class Program {
    static void Main(string[] args) {
        int db;
        Dolgozo[] dolgozok;

        dolgozok = beolvasas();
        db = feldolgozas(dolgozok);
        kiiras(db);

        Dolgozo[] beolvasas() {
            int n;
            Dolgozo[] dolgozok;

            Console.Error.Write("Add meg hány dolgozó van: ");
            int.TryParse(Console.ReadLine(), out n);

            dolgozok = new Dolgozo[n];
            for (int i = 1; i <= n; i++) {
                Console.Error.Write($"Add meg a(z) {i}. sor elemeit: ");
                int[] be = Console.ReadLine().Split(" ").Select(int.Parse).ToArray(); ;
                dolgozok[i - 1] = new Dolgozo(be[0], be[1]);
            }

            return dolgozok;
        }

        int feldolgozas(Dolgozo[] dolgozok) {
            return Mintak.Darab(1, dolgozok.Length, i => !egyidos(i, dolgozok));
        }

        void kiiras(int db) {
            Console.Error.Write("Összesen ennyi különböző korú dolgozó volt: ");
            Console.WriteLine(db);
        }

        bool egyidos(int i, Dolgozo[] dolgozok) {
            return Mintak.Van(i+1, dolgozok.Length, j => dolgozok[i - 1].kor == dolgozok[j - 1].kor);
        }
    }

    record Dolgozo(int kor, int fizetes);
}
