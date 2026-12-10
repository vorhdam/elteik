[int]${elso} = [int]${args}[0];
[int]${masodik} = [int]${args}[1];

function prim_e(${szam}) {
    [bool]${prim} = ${True};
    [int]${i} = 2;

    while (${i} -lt ${szam}) {
        if (${szam} % ${i} -eq 0) {
            ${prim} = ${False};
        }
        ${i}++;
    }

    return ${prim};
}

for(${i} = ${elso}; ${i} -le ${masodik}; ${i}++) {
    if (prim_e(${i}) -eq ${True}) {
        Write(${i});
    }
}