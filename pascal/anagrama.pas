program JuegoAnagrama;

uses crt, sysutils;

const
  TAM = 26; //Asumimos que no hay una plabra mayor a 26 digitos.

type
  TArrayLetras = array[1..TAM] of integer;

//función para convertir una letra a un índice de array (a = 1, b = 2, ..., z = 26)
function indiceLetra(letra: char): integer;
begin
  letra := lowercase(letra); //convierte la letra a minúsculas utilizando sysutils
  indiceLetra := ord(letra) - ord('a') + 1;
end;

//función para inicializar el array de conteo de letras
procedure inicializarArray(var arr: TArrayLetras);
var
  i: integer;
begin
  for i := 1 to TAM do
    arr[i] := 0;
end;

//función para contar las letras de una palabra
procedure contarLetras(palabra: string; var arr: TArrayLetras);
var
  i, indice: integer;
  letra: char;
begin
  inicializarArray(arr); //inicializamos el array con ceros

  for i := 1 to length(palabra) do
  begin
    letra := palabra[i];
    if letra in ['a'..'z', 'A'..'Z'] then
    begin
      indice := indiceLetra(letra);
      arr[indice] := arr[indice] + 1; //aumenta el contador de la letra correspondiente
    end;
  end;
end;

//función para verificar si dos arrays de letras son iguales (mismo conteo de letras)
function sonAnagramas(arr1, arr2: TArrayLetras): boolean; //analiza dos arrays y devuelve el valor
var
  i: integer;
begin
  sonAnagramas := true;
  for i := 1 to TAM do //tam = 26, suponiendo claro que es imposible que exista tal palabra
  begin
    if arr1[i] <> arr2[i] then
    begin
      sonAnagramas := false;
      exit; //si algún contador no coincide, no son anagramas
    end;
  end;
end;

// PROGRAMA PRINCIPAL
var
  palabra1, palabra2: string;
  letras1, letras2: TArrayLetras;
begin
  clrscr;
  TextColor(White);
  writeln('-----------------------------------');
  
  TextColor(Yellow);
  writeln('Juego de Anagramas - Solo palabras'); 
  TextColor(White);
  writeln('-----------------------------------');
  TextColor(Yellow);
  delay(800);
    write('Cargando.');
		delay(800);
		ClrScr;
		write('Cargando..');
		delay(800);
		ClrScr;
		write('Cargando...');
		delay(800);
    writeln();
  //solicitamos las palabras al usuario
  TextColor(White);
  writeln('Introduce la primera palabra:');
  readln(palabra1);
  writeln('-----------------------------------');
  TextColor(White);
  writeln('Introduce la segunda palabra:');

  readln(palabra2);
  TextColor(Yellow);
  delay(800);
    write('Analizando.');
		delay(800);
		ClrScr;
		write('Analizando..');
		delay(800);
		ClrScr;
		write('Analizando...');
		delay(800);
    writeln();

  //verificar si ambas palabras tienen la misma longitud ya que sino entonces no cumple el requisito
  if length(palabra1) <> length(palabra2) then
  begin
    TextColor(Red);
    writeln('Las palabras deben tener la misma longitud.');    
    readln;
    exit;
  end;

  //contar las letras de ambas palabras
  contarLetras(palabra1, letras1);
  contarLetras(palabra2, letras2);

  //verificar si son anagramas
  TextColor(Green);
  if sonAnagramas(letras1, letras2) then
 
    writeln('Las palabras "', palabra1, '" y "', palabra2, '" son anagramas.')
  else
    TextColor(Red);
    writeln('Las palabras "', palabra1, '" y "', palabra2, '" NO son anagramas.');
  writeln('Presione cualquier tecla para salir del programa.');
  readln;
  
end.
