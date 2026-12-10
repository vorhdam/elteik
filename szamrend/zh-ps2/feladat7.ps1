[int]${elso} = [int]${args}[0]; # 16
[int]${masodik} = [int]${args}[1]; # 24

[int]${lnko} = 1;
for (${i} = 1; ${i} -le ${elso}; ${i}++) {
    if ((${elso} % ${i} -eq 0) -and (${masodik} % ${i} -eq 0)) {
        ${lnko} = ${i};
    }
}

Write(${lnko});