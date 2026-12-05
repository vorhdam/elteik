int a, b, m;
bool jo;

do
{
    Console.Write("a = ");
    jo = int.TryParse(Console.ReadLine(), out a);
    jo = jo && a >= 0;
    if (!jo) Console.WriteLine("Nem nemnegatív egész!");
} while (!jo);

do
{
    Console.Write("b = ");
    jo = int.TryParse(Console.ReadLine(), out b);
    jo = jo && b > 0;
    if (!jo) Console.WriteLine("Nem pozitív egész!");
} while (!jo);

m = a;

while (m >= b)
{
    m = m - b;
}
Console.WriteLine("m = " + m);