program administradorDeEdificio;
const 
  dimF = 300;

type
  oficinas = 1..dimF;
  oficina = record
    identificacion: integer;
    dniPropietario: integer;
    expensa: real;
  end;
  vectorOficinas = array[oficinas] of oficina;

procedure leerOficina(var o:oficina);
begin
  writeln('Ingresa identificacion: ');
  readln(o.identificacion);
  if (o.identificacion <> -1) then 
  begin
    writeln('Ingresa dni del propietario: ');
    readln(o.dniPropietario);
    writeln('Ingresa valor de las expensas: ');
    readln(o.expensa);
  end;
end;

procedure cargarVectorOficinas(var v:vectorOficinas; var dimL:integer);
var 
  o:oficina;
begin
  dimL := 0;
  leerOficina(o);
  while (o.identificacion <> -1) and (dimL < dimF) do
  begin
    dimL := dimL + 1;
    v[dimL] := o;
    leerOficina(o);
  end;
end;

procedure ordenarPorInserccion(var v:vectorOficinas; dimL:integer);
var 
  indiceAct, indiceComp:integer;
  valorAInsertar:oficina;
begin
  for indiceAct := 2 to dimL do
  begin
    valorAInsertar := v[indiceAct];
    indiceComp := indiceAct - 1;
    while (indiceComp >= 1) and (v[indiceComp].identificacion > valorAInsertar.identificacion) do
    begin
      v[indiceComp+1] := v[indiceComp];
      indiceComp := indiceComp - 1;
    end;
    v[indiceComp+1] := valorAInsertar;
  end;
end;

procedure ordenarPorSeleccion(var v:vectorOficinas; dimL:integer);
var
  indiceAct, indiceMin, indiceComp: integer;
  valorMin: oficina;
begin
  for indiceAct := 1 to (dimL - 1) do
  begin
    indiceMin := indiceAct;
    for indiceComp := indiceAct + 1 to dimL do
    begin
      if (v[indiceComp].identificacion < v[indiceMin].identificacion) then
        indiceMin := indiceComp;
    end;
    valorMin := v[indiceMin];
    v[indiceMin] := v[indiceAct];
    v[indiceAct] := valorMin;
  end;
end;

var
  v:vectorOficinas;
  dimL:integer;
BEGIN
  cargarVectorOficinas(v, dimL);
  writeln('Ordenando por inserción...');
  ordenarPorInserccion(v, dimL);
  writeln('Ordenando por selección...');
  ordenarPorSeleccion(v, dimL);
END.
