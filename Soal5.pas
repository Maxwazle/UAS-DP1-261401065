program Soal5;
uses crt;
var 
    pilihan, n, i, f, x,n1, n2, n3 : integer;
    rata_rata : real;

begin
    clrscr;
    repeat
        writeln('MENU PILIHAN');
        writeln('1. Hitung faktorial');
        writeln('2. Cek bilangan ganjil/genap');
        writeln('3. Hitung rata-rata 3 nilai');
        writeln('4. Keluar');
        write('Masukkan pilihan : ');
        readln(pilihan);
        writeln;

        case pilihan of

            1 : begin
                write('Masukkan bilangan : ');
                readln(n);
                f := 1;                                     
                for i := 2 to n do
                f := f * i;                           
                writeln(n, '! = ', f);
                writeln;
            end;

            2 : begin
                write('Masukkan bilangan : ');
                readln(x);
                if x mod 2 = 0 then
                    writeln('Bilangan ini genap')
                else 
                    writeln('Bilangan ini ganjil');
                writeln;
            end;

            3 : begin
                write('Masukkan bilangan pertama : ');
                readln(n1);
                write('Masukkan bilangan kedua : ');
                readln(n2);
                write('Masukkan bilangan ketiga : ');
                readln(n3);

                rata_rata := (n1 + n2 + n3)/3;
                writeln('Rata-rata ketiga bilangan = ',rata_rata:0:20);
                writeln;
            end;

            4 : begin
                writeln('Program selesai');
            end;
        else
            writeln('Masukkan ulang!');
        end;

    until (pilihan = 4);
    readln;
end.