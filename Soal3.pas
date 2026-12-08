program Soal3;
uses crt;
var 
    nama : string;
    tugas, uas : real;
    nilai : real;

function hitungnilaiakhir(tugas, uas : real) : real;
begin
    hitungnilaiakhir := tugas * 0.4 + uas * 0.6;
end;

procedure cekkelulusan(nama : string; nilai : real);
begin
    if nilai >= 65 then
        writeln('Lulus')
    else 
        writeln('Tidak Lulus');
end;

begin
    clrscr;
    write('Masukkan nama : ');
    readln(nama);
    write('Masukkan nilai tugas : ');
    readln(tugas);
    write('Masukkan nilai UAS : ');
    readln(uas);
    hitungnilaiakhir(tugas,uas);
    nilai := hitungnilaiakhir(tugas,uas);
    write('Status kelulusan : ');
    cekkelulusan(nama, nilai);
    readln;
end.