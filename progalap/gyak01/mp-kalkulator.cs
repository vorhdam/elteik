// deklarálás
int h, m, s, input;

// beolvasás
Console.Write("másodpercek = ");
int.TryParse(Console.ReadLine(), out input);

if (input > 0)
{
    // feldolgozás
    s = input % 60;
    int minutes = (input - s) / 60;
    m = minutes % 60;
    h = (minutes - minutes % 60) / 60;
    // kiírás
    Console.WriteLine(h + ":" + m + ":" + s);
}
else
{
    Console.WriteLine("Érvénytelen");
}



