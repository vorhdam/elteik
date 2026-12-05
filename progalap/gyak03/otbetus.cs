string gep = "hetes";
string ember;
bool jo;
int hosszusag = 5;

// break és continue nélkül is lehet csak szenvedés sajnos.
do
{
    Console.Write("adj meg egy 5 betűs szót = ");
    ember = Console.ReadLine();
    jo = ember.Length == hosszusag;
    if (!jo) {
        Console.WriteLine("Nem 5 betűs a szavad!");
    } else {
        int helyes = 0;
        for (int i = 0; i < hosszusag; i++) {
            if (gep[i] == ember[i]) { helyes++; }
        }

        if (gep == ember) {
            Console.WriteLine("kitaláltad a szót: " + ember); 
        } else {
            Console.WriteLine("helyes: " + helyes.ToString());
        }
    }
} while (!jo || gep != ember);