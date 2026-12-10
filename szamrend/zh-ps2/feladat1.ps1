[int]${bemenet} = [int]${args}[0];

[int]${szamlalo} = 1;
for (${i} = 1; ${i} -le ${bemenet}; ${i}++) {
    ${szamlalo} = ${szamlalo} * ${i};
}
Write(${szamlalo});