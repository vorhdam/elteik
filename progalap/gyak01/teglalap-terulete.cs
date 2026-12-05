double a, b, t;

Console.Write("a = ");
double.TryParse(Console.ReadLine(), out a);

Console.Write("b = ");
double.TryParse(Console.ReadLine(), out b);

if (a > 0 && b > 0)
{
    Console.WriteLine("t = " + a * b);
}
else
{
    Console.WriteLine("Érvénytelen adatok!");
}

