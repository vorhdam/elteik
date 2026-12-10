[int[]]${bemenet} = [int[]]${args};

[int]${szamlalo} = 0;
foreach (${szam} in ${bemenet}) {
    ${szamlalo} = ${szamlalo} + ${szam};
}

Write(${szamlalo});