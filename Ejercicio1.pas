// EJERCICIO 1
function EsPrimo(d: integer): boolean;
begin
  EsPrimo := (d = 2) or (d = 3) or (d = 5) or (d = 7);
end;

function Invertir(n: integer): integer;
var
  r, dig: integer;
begin
  r := 0;
  while n > 0 do
  begin
    dig := n mod 10;
    r := r * 10 + dig;
    n := n div 10;
  end;
  Invertir := r;
end;

function Ejercicio1(a, b: integer): integer;
var
  r, dig: integer;
begin
  r := 0;
  a := Invertir(a);
  b := Invertir(b);

  while (a > 0) do
  begin
    if a > 0 then
    begin
      dig := a mod 10;
      if EsPrimo(dig) then
      begin
        r := r * 10 + dig;

      end;

      a := a div 10;
    end;

  end;
  while (b > 0) do
  begin

    if b > 0 then
    begin
      dig := b mod 10;
      if EsPrimo(dig) then
      begin
        r := r * 10 + dig;

      end;

      b := b div 10;
    end;
  end;

  Result := r;
end;


  // Llamada
  Edit3.Text := IntToStr(Ejercicio1(StrToInt(Edit1.Text),
    StrToInt(Edit2.Text)));


    
