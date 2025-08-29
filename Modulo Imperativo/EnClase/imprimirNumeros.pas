program ActMaquina1;

procedure imprimir20Numeros;
var 
	i, numero:integer;
begin
	for i := 1 to 20 do
	begin
		numero := random(101);
		writeln('Numero: ', numero);
	end;
end;

procedure nNumerosAleatorios(N, A, B:integer);
var
	i, numero:integer;
begin
	for i:= 1 to N do
	begin
		numero := random(B - A + 1) + A;
		writeln('Numero: ', numero);
	end;
end;

procedure imprimirHastaF(A, B, F :integer);
var
	numeroAleatorio:integer;
begin
	repeat
		numeroAleatorio := random (B - A +1) + A;
		if (numeroAleatorio <> F)then
			writeln('Numero: ', numeroAleatorio);
	until (numeroAleatorio = F);
end;


var 
	parametro1, parametro2, parametro3, parametro4, parametro5, parametro6:integer;
 begin
	randomize;
	writeln('--------- 20 Numeros Aleatorios ---------');
	imprimir20Numeros();
	writeln('--------- N Numeros Aleatorios ---------');
	writeln('Ingresa un numero: ');
	readln(parametro1);
	writeln('Ingresa otro numero: ');
    readln(parametro2);
    writeln('Ingresa un tercer numero: ');
    readln(parametro3);
    nNumerosAleatorios(parametro1, parametro2, parametro3);
    writeln('--------- Numeros Aleatorios hasta F ---------');
    writeln('Ingresa un numero: ');
    readln(parametro4);
    writeln('Ingresa otro numero: ');
    readln(parametro5);
    writeln('Ingresa otro numero');
    readln(parametro6);
 end.
