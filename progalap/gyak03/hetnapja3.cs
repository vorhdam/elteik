string[] napok = { "hetfo", "kedd", "szerda", "csutortok", "pentek", "szombat", "vasarnap" };
string[] honapok = { "januar", "februar", "marcius", "aprilis", "majus", "junius",
    "julius", "augusztus", "szeptember", "oktober", "november", "december" };
int[] honapHosszak = { 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31 };

Console.Write("dátum = ");
string[] be = Console.ReadLine().Split(" ");
var datum = new Datum(int.Parse(be[0]), be[1], int.Parse(be[2]));

Console.Write("az év eslő napja = ");
string elsoNap = Console.ReadLine();

int honapIndex = 0;
int napIndex = 0;

while(honapok[honapIndex] != datum.honap) {
    honapIndex++;
}

while(napok[napIndex] != elsoNap) {
    napIndex++;
}

bool szokoEv = (datum.ev % 4 == 0 && datum.ev % 100 != 0) || (datum.ev % 400 == 0);
bool februarUtan = honapIndex > 1;

int szamlalo = datum.nap + napIndex - 1;

for (int i = 0; i < honapIndex; i++) {
    szamlalo += honapHosszak[i];
}

if (szokoEv && februarUtan) { szamlalo++; }

Console.WriteLine(napok[szamlalo % 7]);

record Datum(int ev, string honap, int nap);