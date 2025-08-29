program ProgramaListas;
type
	numeros = record
		numero:integer;
	end;
	
	listaNumeros = ^nodo;
	 
	 nodo = record
		dato:numeros;
		sig:listaNumeros;
	 end;
	 
	 procedure agregarAlFinal(var l, ult:listaNumeros; numero:numeros);
	 var
		nuevo:listaNumeros;
	 begin
		new(nuevo);
		nuevo^.dato := numero;
		nuevo^.sig := nil;
		if (l = nil) then	
			l:=nuevo
		else 
			ult^.sig:= nuevo;
		ult:=nuevo;
	 end;
	
	procedure cargarLista(var l, ult:listaNumeros);
	var 
		n:numeros;
	begin
		repeat 
			n.numero := random (150 -100 +1) +100;
			agregarAlFinal(l, ult, n);
		until (n.numero = 120)
	end;
	
	procedure imprimirListaNumeros(l:listaNumeros);
	begin
		while (l <> nil) do
		begin
			writeln('El nuemro es ', l^.dato.numero);
		l:= l^.sig;
		end;
	end;
	
	function buscarElemento(l:listaNumeros; valor:integer):boolean;
	var 
		encontrado:boolean;
	begin
		encontrado:=false;
		while (l <> nil) and (not encontrado) do 
		begin
			if (l^.dato.numero = valor)then 
				encontrado := true
			else
				l:=l^.sig;
		end;
		buscarElemento:= encontrado;
	end;
	
var 
	lista,ultimo: listaNumeros;
	valorBuscar:integer;
BEGIN
	Randomize;
	lista:= nil;
	cargarLista(lista, ultimo);
	imprimirListaNumeros(lista);
	writeln('Numero a buscar');
	readln(valorBuscar);
	buscarElemento(lista,valorBuscar);
	
	
END.

