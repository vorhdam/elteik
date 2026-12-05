string[] days = {"hetfo", "kedd", "szerda", "csutortok", "pentek", "szombat", "vasarnap"};
bool ok;
int year;
int start = 1901;

do {
    Console.Write("év = ");
    ok = int.TryParse(Console.ReadLine(), out year);
    ok = ok && year > start;
    if (!ok) Console.WriteLine($"{start}-nél nagyobb egész számot addj meg!");
} while (!ok);

int daysInYear(int year) {
    if ((year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0))) return 366;
    return 365;
}

int day = 1;
for (int i = start; i < year; i++)
{
    day += daysInYear(i);
}

Console.WriteLine($"{days[day % 7]}");