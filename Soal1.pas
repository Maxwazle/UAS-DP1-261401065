program Soal1;
uses crt;
var
  n, i, j: integer;

begin
    clrscr;
    repeat
        write('Masukkan tinggi pola: ');
        readln(n);
        if (n<1) or (n>20) then
            writeln('Silakan masukkan ulang');
    until (n>=1) and (n<=20);

    for i := 1 to n do                       
    begin
        write('1');
        for j := 2 to i do
            if j mod 2 = 0 then
                write('0')
            else 
                write('1');                             
        writeln;                                  
    end;
end.