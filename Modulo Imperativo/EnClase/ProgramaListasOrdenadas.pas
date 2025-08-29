program ProgramaListasOrdenadas;
type
	numeros = record
		numero:integer;
	end;
	
	listaNumeros = ^nodo;
	
	nodo = record
		dato:numeros;
		sig:listaNumeros;
	end;
	
	procedure insertarOrdenado(var l:listaNumeros; numero:integer);
	var 
		nuevo, actual, anterior:listaNumeros;
	begin
		new(nuevo);
		nuevo^.dato.numero:=numero;
		anterior:=nil;
		actual:=l;
		while (actual <> nil) and (numero > actual^.dato.numero) do
		begin
			anterior:= actual;
			actual:= actual^.sig;
		end;
		if(anterior = actual) then
			l:=nuevo
		else
			anterior^.sig:=nuevo;
		nuevo^.sig:=actual;
	end;
	
	procedure cargarListaNumeros(var l:listaNumeros);
	var
		n:integer;
	begin
		n:= random(51) + 100;
		while(n <> 120) do
		begin
			insertarOrdenado(l, n);
			n := random(51) + 100;
		end;
	end;
	
	procedure imprimirLista(l:listaNumeros);
	begin
		while(l <> nil) do
		begin
			writeln('Numero: ', l^.dato.numero);
		l:=l^.sig;
		end;
	end;
	
	function buscarElementoOrdenado(l:listaNumeros; valor:integer):boolean;
	var
		encontrado:boolean;
	begin
		encontrado:= false;
		while(l <> nil) and(l^.dato.numero <= valor) and (not encontrado) do
		begin
			if (l^.dato.numero = valor)then 
				encontrado := true
			else
				l:=l^.sig;
		end;
		buscarElementoOrdenado := encontrado;
	end;
	
var
	valorBuscar:integer;
	lista:listaNumeros;
BEGIN
	lista := nil;
	Randomize;
	cargarListaNumeros(lista);
	imprimirLista(lista);
	writeln('Ingresa valor que desea buscar: ');
	readln(valorBuscar);
	if buscarElementoOrdenado(lista,valorBuscar)then
		writeln('Elemento encontrado.')
	else
		writeln('Elemento no encontrado.');
END.

