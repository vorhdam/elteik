string[] days = { "hetfo", "kedd", "szerda", "csutortok", "pentek", "szombat", "vasarnap" };
string[] months = { "januar", "februar", "marcius", "aprilis", "majus", "junius", "julius", "augusztus", "szeptember", "november", "december" };
int[] daysInMonth = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };
string[] date;

Console.Write("dátum = ");
date = Console.ReadLine().Split(" ");

int year = int.Parse(date[0]);
int month = months.IndexOf(date[1]);
int day = int.Parse(date[2]);

// 1583. jan 1. szombatra esett - gergely naptár miatt ez.
int counter = day + 5;

bool isLeapYear(int year) {
    return (year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0));
}

// hozzáadjuk az évek napjainak a számait
for (int i = 1583; i < year; i++) {
    if (isLeapYear(i)) { counter += 366; }
    else { counter += 365; }
}

// hozzáadjuk az év hónapjainak a napjainak számait
for (int i = 0; i < month; i++) {
    counter += daysInMonth[i];
}

// február 28 után szökőévben növelünk
if (isLeapYear(year) && month > 2) { counter ++; };

Console.WriteLine(days[counter % 7]);