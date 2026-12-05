using magas_szintű_mintamegvalósítások;

namespace madar_se_jar;

class Program {
    static void Main(string[] args) {
        int m, n, ind;
        int[][] madarak;

        beolvasas(out m, out n, out madarak);
        feldolgozas(m, n, madarak, out ind);
        kiiras(ind);

        void beolvasas(out int m, out int n, out int[][] madar) {
            Console.Error.Write("Add meg hány sor és oszlop van: ");
            string[]? be = Console.ReadLine()?.Split(" ");

            int.TryParse(be?[0], out m);
            int.TryParse(be?[1], out n);
            madar = new int[m][];

            for (int i = 1; i <= m; i++) {
                Console.Error.Write($"Add meg a(z) {i}. sor elemeit: ");
                // Ha ezt nem írtam ide akkor nem ment át a tesztelőn: StringSplitOptions.RemoveEmptyEntries
                madar[i - 1] = Console.ReadLine()?
                    .Split(" ", StringSplitOptions.RemoveEmptyEntries)
                    .Select(int.Parse)
                    .ToArray();
            }
        }

        void feldolgozas(int m, int n, int[][] madarak, out int ind) {
            bool van;
            (van, ind) = Mintak.Keres(1, m, i => ures(i, n));
            if (!van) ind = 0;
        }

        void kiiras(int ind) {
            Console.Error.Write("A nap, amelyiken nem láttunk madarat: ");
            Console.WriteLine(ind);
        }

        bool ures(int i, int n) {
            return Mintak.Mind(1, n, j => madarak[i - 1][j - 1] == 0);
        }
    }
}
