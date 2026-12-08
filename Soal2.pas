program Soal2;
uses crt;
var 
    nilai_ujian : array[1..50] of integer;
    n, i, total, nilai_tertinggi, nilai_terendah, tertinggi, terendah : integer;
    rata_rata : real;
    
begin
    clrscr;
    repeat
    write('Masukkan jumlah mahasiswa : ');
    readln(n);
    if (n<1) or (n>50) then
        writeln('Jumlah maks 50');
    until (n>=1) and (n<=50);

    for i := 1 to n do 
    begin
        write('Masukkan nilai ujian mahasiswa ke-',i,' : ');
        readln(nilai_ujian[i]);
    end;

    total := 0;
    tertinggi := nilai_ujian[1];
    terendah := nilai_ujian[1];
    nilai_tertinggi := 1;
    nilai_terendah := 1;

    for i := 1 to n do 
    begin
        total := total + nilai_ujian[i];

        if nilai_ujian[i] > tertinggi then
        begin
            tertinggi := nilai_ujian[i];
            nilai_tertinggi := i;
        end;

        if nilai_ujian[i] < terendah then
        begin
            terendah := nilai_ujian[i];
            nilai_terendah := i;
        end;
    end;

    rata_rata := total/n;

    writeln('Rata-rata kelas : ',rata_rata:0:2);
    writeln('Nilai tertinggi  : ',tertinggi,' (Mahasiswa ke-',nilai_tertinggi,')');
    writeln('Nilai terendah  : ',terendah,' (Mahasiswa ke-',nilai_terendah,')');
    readln;
end.