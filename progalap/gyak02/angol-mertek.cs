int sum, diff;
string a, b;

int toInch(int[] m) {
    // [mérfold, yard, foot, inch]
    return m[0] * 63360 + m[1] * 36 + m[2] * 12 + m[3];
}

int[] format(int i) {
    i = Math.Abs(i);
    int mile = i / 63360;
    i %= 63360;

    int yard = i / 36;
    i %= 36;

    int foot = i / 12;
    int inch = i % 12;

    int[] result = { mile, yard, foot, inch };
    return result;
}

string isNegative(int i) {
    if (i < 0) return "-";
    return "";
}

a = Console.ReadLine();
b = Console.ReadLine();

int[] an = a.ToString().Split(" ").Select(int.Parse).ToArray();
int[] bn = b.ToString().Split(" ").Select(int.Parse).ToArray();

sum = toInch(an) + toInch(bn);
diff = toInch(an) - toInch(bn);

Console.WriteLine(isNegative(sum) + String.Join(" ", format(sum)));
Console.WriteLine(isNegative(diff) + String.Join(" ", format(diff)));