[double]${a} = Read-Host "Add meg az a-t";
[double]${b} = Read-Host "Add meg az b-t";
[double]${c} = Read-Host "Add meg az c-t";

${x1} = (-${b} + [Math]::Sqrt(${b} * ${b} - 4 * ${a} * ${c})) / (2 * ${a});
${x2} = (-${b} - [Math]::Sqrt(${b} * ${b} - 4 * ${a} * ${c})) / (2 * ${a});

Write(${x1});
Write(${x2});