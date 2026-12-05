string[] days = { "hetfo", "kedd", "szerda", "csutortok", "pentek", "szombat", "vasarnap" };
string[] months = { "januar", "februar", "marcius", "aprilis", "majus", "junius", "julius", "augusztus", "szeptember", "oktober", "november", "december" };
int[] daysInMonth = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };

string[] date = (Console.ReadLine() ?? "").Split(' ');
int firstDay = days.IndexOf(Console.ReadLine());

int year = int.Parse(date[0]);
int month = months.IndexOf(date[1]);
int day = int.Parse(date[2]);

int counter = firstDay + day - 1;

bool isLeapYear(int year) {
    return (year % 400 == 0) || ((year % 4 == 0) && (year % 100 != 0));
}

// hozzáadjuk az év hónapjainak a napjainak számait
for (int i = 0; i < month; i++) {
    counter += daysInMonth[i];
}

// február 28 után szökőévben növelünk
if (isLeapYear(year) && month > 2) { 
    counter++; 
}

Console.WriteLine(days[counter % 7]);