// EJERCICIO 3

function EsV(ch: Char): boolean;
begin
  Result := (ch = 'a') or (ch = 'e') or (ch = 'i') or (ch = 'o') or (ch = 'u')
    or (ch = 'A') or (ch = 'E') or (ch = 'I') or (ch = 'O') or (ch = 'U') or
    (ch = 'á') or (ch = 'é') or (ch = 'í') or (ch = 'ó') or (ch = 'ú') or
    (ch = 'Á') or (ch = 'É') or (ch = 'Í') or (ch = 'Ó') or (ch = 'Ú');
end;

function CVoc(s: string): integer;
var
  k: integer;
begin
  Result := 0;
  k := 1;
  while k <= Length(s) do
  begin
    if EsV(s[k]) then
      Result := Result + 1;
    k := k + 1;
  end;
end;

function ejercicio3(s: string): integer;
var
  i, t: integer;
  P: string;
  x: Char;
begin
  s := s + ' ';
  P := '';
  t := 0;
  i := 1;
  while i <= Length(s) do
  begin
    x := s[i];
    if x <> ' ' then
      P := P + x
    else if P <> '' then
    begin
      if CVoc(P) < 3 then
        t := t + 1;
      P := '';
    end;
    i := i + 1;
  end;
  Result := t;
end;

  // Llamada
  Edit3.Text := IntToStr(ejercicio3(Edit1.Text));
