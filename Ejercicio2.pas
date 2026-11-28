// EJERCICIO 2
function ejercicio2(n: integer): String;
var
  a, b, t, i: integer;
  r: String;
begin
  a := 1;
  b := 0;
  r := '';
  for i := 1 to n do
  begin
    t := a + b; // 1+0 = 1
    a := b;
    b := t;
    r := IntToStr(t) + ',' + r;
  end;
  Result := r;
end;


  // Llamada
  Edit3.Text := (ejercicio2(StrToInt(Edit1.Text)));
