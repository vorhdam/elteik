namespace paros_nap;

class Program
{
    static void Main(string[] args) {
        int n;

        Console.Error.Write("Add ember van: ");
        int.TryParse(Console.ReadLine(), out n);

        int[] napok = new int[n];
        for (int j = 1; j <= n; j++) {
            Console.Error.Write("Add milyen nap született: ");
            int.TryParse(Console.ReadLine(), out napok[j - 1]);
        }

        int db = 0;
        for (int i = 1; i <= n; i++) {
            if (paros(i - 1, ref napok)) db = db + 1;
        }

        Console.Error.Write("A páros nap születettek száma: ");
        Console.WriteLine(db);
    }

    static bool paros(int i, ref int[] napok) {
        return napok[i] % 2 == 0;
    }
}
