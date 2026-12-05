int tipp, rand;
int max = 100;
bool jo;

rand = new Random().Next(0, max) + 1;

do
{
    Console.Write("tipp = ");
    jo = int.TryParse(Console.ReadLine(), out tipp);
    jo = jo && tipp > 0 && tipp <= max;
    if (!jo) { 
        Console.WriteLine("A számnak 1-100 között kell lennie"); 
        continue;
    };

    if (tipp > rand) Console.WriteLine("Kisebb");
    if (tipp < rand) Console.WriteLine("Nagyobb");
    if (tipp == rand) Console.WriteLine("Kitaláltad: " + rand);
} while (!jo || tipp != rand);




