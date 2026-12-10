[int]${bemenet} = [int]${args}[0];

[bool]${prim} = ${True};
[int]${i} = 2;

while (${i} -lt ${bemenet}) {
    if (${bemenet} % ${i} -eq 0) {
        ${prim} = ${False};
    }
    ${i}++;
}

if (${prim} -eq ${True}) {
    Write("prim");
} else {
    Write("nem prim");
}