using magas_szintű_mintamegvalósítások;
namespace paros_napok;

class Program
{
    static void Main(string[] args) {
        int n, db;

        Console.Error.Write("Add ember van: ");
        int.TryParse(Console.ReadLine(), out n);

        int[] napok = new int[n];
        for (int j = 1; j <= n; j++) {
            Console.Error.Write("Add milyen nap született: ");
            int.TryParse(Console.ReadLine(), out napok[j - 1]);
        }

        db = Mintak.Darab(1, n, i => paros(i));

        Console.Error.Write("A páros nap születettek száma: ");
        Console.WriteLine(db);
        
        bool paros(int i) {
            return napok[i-1] % 2 == 0;
        }
    }
}
