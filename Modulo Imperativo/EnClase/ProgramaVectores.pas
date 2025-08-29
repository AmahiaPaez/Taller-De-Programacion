program programaVectores;
const
	valoresMax = 50;
type
	
	vector = array [1.. valoresMax] of integer;

procedure cargarVectorNumeros(var v:vector; var dv:integer; minimo, maximo:integer);
var
	numeroAleatorio:integer;
begin
	dv:=0;
	repeat
		numeroAleatorio := random(maximo - minimo + 1) + minimo;
		if (dv < valoresMax) then
		begin
			dv := dv + 1;
			v[dv] := numeroAleatorio;
		end;
	until (numeroAleatorio = 0) or (dv = valoresMax);
end;
	
procedure imprimirVector(v:vector; dv: integer);
var 
	i:integer;
begin
	writeln('--- Vector en orden normal: ---');
	for i := 1 to dv do
	begin
		writeln('Numero: ', v[i], ' en posicion ', i);
	end;
end;
	
procedure imprimirVectorInverso(v:vector; dv:integer);
var
	i:integer;
begin
	writeln('--- Vector en orden inverso: ---');
	for i := dv downto 1 do
	begin
		writeln('Numero ', v[i], ' en posicion ', i);
	end;
end;
	
var 
	v:vector;
	dv:integer;
	minimo, maximo:integer;
BEGIN
	Randomize;
	writeln('Ingresa un maximo: ');
	readln(maximo);
	writeln('Ingresa un minimo: ');
	readln(minimo);
	
	cargarVectorNumeros(v,dv,minimo,maximo);
	imprimirVector(v, dv);
	imprimirVectorInverso(v,dv);
	
END.

