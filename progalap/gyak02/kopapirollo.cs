string[] ertekek = { "kő", "papír", "olló" };
string t1;
string t2;
int gy;

Console.Write("t1 = ");
t1 = Console.ReadLine();

Console.Write("t2 = ");
t2 = Console.ReadLine();

if (ertekek.Contains(t1) || ertekek.Contains(t2))
{
    if (t1 == t2) { gy = 0; }
    else if (
    (t1 == "kő" && t2 == "olló") ||
    (t1 == "papír" && t2 == "olló") ||
    (t1 == "olló" && t2 == "papír"))
    { gy = 1; } else { gy = 2;}
    Console.WriteLine("gy = " + gy);
}
else { Console.WriteLine("érvénytelen"); }