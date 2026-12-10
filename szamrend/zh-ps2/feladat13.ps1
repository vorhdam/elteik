try {
    [int]${szamlalo} = [int]${args}[0];
    [int]${nevezo} = [int]${args}[1];

    try {
        [double]${eredmeny} = ${szamlalo} / ${nevezo};
        Write(${eredmeny});
    }
    catch {
        Write("Nevezo nulla");
    }
}
catch {
    Write("Nem egész szám");
}
