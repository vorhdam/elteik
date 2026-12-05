// deklarálás
double afa, brutto, netto;
double[] afakulcsok = { 5, 18, 27 };

// beolvasás
Console.Write("bruttó = ");
double.TryParse(Console.ReadLine(), out brutto);

Console.Write("áfa kulcs (%) = ");
double.TryParse(Console.ReadLine(), out afa);

if (afakulcsok.Contains(afa))
{
    // feldolgozás
    afa = 1 + (afa / 100);
    netto = brutto / afa;
    // kiírás
    Console.WriteLine("nettó = " + Math.Round(netto, 2));
}
else
{
    Console.WriteLine("Az áfakulcs csak " + string.Join(", ", afakulcsok) + "% lehet");
}
