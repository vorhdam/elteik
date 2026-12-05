int n;
Datum datum;

Console.Error.Write("Add meg hány ember van: ");
int.TryParse(Console.ReadLine(), out n);


Console.Error.Write("Add meg a mai dátumot: ");
string[] be = Console.ReadLine().Split(" ");
datum = new Datum(int.Parse(be[0]), int.Parse(be[1]), int.Parse(be[2]));

Datum[] resztvevok = new Datum[n];
for (int j = 1; j <= n; j++) {
    Console.Error.Write("Add milyen nap született: ");
    be = Console.ReadLine().Split(" ");
    resztvevok[j - 1] = new Datum(int.Parse(be[0]), int.Parse(be[1]), int.Parse(be[2]));
}

bool van = false;
int ind = 1;
int maxert = kor(resztvevok[0]);

for (int i = 1; i <= n; i++)
{
    if (van && (kor(datum) - kor(resztvevok[i-1]) > 65 * 10000)) {
        if (kor(resztvevok[i-1]) > maxert) {
            ind = i;
            maxert = kor(resztvevok[i-1]);
        }
    } else if (!van && (kor(datum) - kor(resztvevok[i-1]) > 65 * 10000)) {
        van = true;
        ind = i;
        maxert = kor(resztvevok[i-1]);
    }
}

if (van) {
    Datum fiatal = resztvevok[ind-1];
    Console.Error.Write("A legfiatalabb nyugdíjas: ");
    Console.WriteLine($"{fiatal.ev} {fiatal.ho} {fiatal.nap}");
}

int kor(Datum d) {
    return d.ev * 10000 + d.ho * 100 + d.nap;
}

record Datum(int ev, int ho, int nap);