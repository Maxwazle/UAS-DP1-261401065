program Soal4;
uses crt;
type
    Tmahasiswa = record
    nama : string[30];
    nim : string[9];
    nilai_tugas : integer;
    nilai_UAS : integer;
    nilai_akhir : real;
    Lulus : string;
    end;

var 
    i, n : integer;
    mahasiswa : array[1..30] of Tmahasiswa;

begin
    clrscr;
    repeat
        write('Masukkan jumlah mahasiswa : ');
        readln(n);
        if (n < 1) or (n > 30) then
        begin
            writeln('Jumlah harus diantara 1-30, silakan input ulang!');
            writeln;
        end;
    until (n >= 1) and (n <= 30);

    for i := 1 to n do 
    begin
        write('Nama : ');
        readln(mahasiswa[i].nama);

        repeat
            write('Nilai UTS : ');
            readln(mahasiswa[i].nilai_tugas);
            if (mahasiswa[i].nilai_tugas < 0) or (mahasiswa[i].nilai_tugas > 100) then
                writeln('Masukkan ulang nilai!');
        until (mahasiswa[i].nilai_tugas >= 0) and (mahasiswa[i].nilai_tugas <= 100);

        repeat
            write('Nilai UAS : ');
            readln(mahasiswa[i].nilai_UAS);
            if (mahasiswa[i].nilai_UAS < 0) or (mahasiswa[i].nilai_UAS > 100) then
                writeln('Masukkan ulang nilai!');
        until (mahasiswa[i].nilai_UAS >= 0) and (mahasiswa[i].nilai_UAS <= 100);
        writeln;
    end;

    for i := 1 to n do 
    begin
        mahasiswa[i].nilai_akhir := (4*mahasiswa[i].nilai_tugas + 6*mahasiswa[i].nilai_UAS) / 10;
        if mahasiswa[i].nilai_akhir >= 65 then
            mahasiswa[i].Lulus := 'Lulus'
        else 
            mahasiswa[i].Lulus := 'Tidak Lulus';
    end;

    write('Daftar Mahasiswa Lulus : ');
    for i := 1 to n do 
    begin
        if mahasiswa[i].Lulus = 'Lulus' then
        begin
            writeln(mahasiswa[i].nama);
        end;
    end;
    readln;
end.