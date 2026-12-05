string nap;
string[] napok = {"hetfo", "kedd", "szerda", "csutortok", "pentek", "szombat", "vasarnap"};
bool jo = false;

do
{
    Console.Write("adj meg egy napot = ");
    nap = Console.ReadLine();
    for (int i = 0; i < napok.Length; i++) {
        if (napok[i] == nap) { 
            Console.WriteLine(i + 1);
            jo = true; 
        }
    };
} while (!jo);