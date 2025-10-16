import 'dart:io';

void main() {
  print('--------------------------------');
  question_1();
  print('--------------------------------');
  question_2();
  print('--------------------------------');
  question_3();
  print('--------------------------------');
}

void question_1() {
  print('Input Data Diri Mahasiswa');

  stdout.write('Masukkan Nama Lengkap : ');
  String? namaLengkap = stdin.readLineSync();

  stdout.write('Masukkan NIM           : ');
  String? nim = stdin.readLineSync();

  stdout.write('Masukkan Program Studi : ');
  String? prodi = stdin.readLineSync();

  print('\n--------------------------------');
  print('Data Diri Mahasiswa');
  print('--------------------------------');
  print('Nama Lengkap : $namaLengkap');
  print('NIM          : $nim');
  print('Program Studi: $prodi');
}

void question_2() {

  List<String> mataKuliah = [
    'Pemrograman mobile 2',
    'Pemrograman web 1',
    'Bahasa Indonesia',
    'Keamanan Informasi',
    'Keamanan jaringan',
    'Sistem informasi enterprise',
    'Sistem Mikroprosesor'
  ];

  print('\n--------------------------------');
  print('Daftar Mata Kuliah yang Diampu');
  print('--------------------------------');
  for (int i = 0; i < mataKuliah.length; i++) {
    print('${i + 1}. ${mataKuliah[i]}');
  }

  Map<String, String> harapanNilai = {};

  print('\nMasukkan Harapan Nilai untuk Tiap Mata Kuliah:');
  for (var mk in mataKuliah) {
    stdout.write('Harapan nilai untuk $mk: ');
    String? nilai = stdin.readLineSync();
    harapanNilai[mk] = nilai ?? '-';
  }

  print('\n--------------------------------');
  print('Harapan Nilai');
  print('--------------------------------');
  harapanNilai.forEach((mk, nilai) {
    print('$mk : $nilai');
  });
}

void question_3() async {
  print('Menyiapkan kata motivasi...');

  await Future.delayed(Duration(seconds: 2));

  print('\n "Tidak ada yang namanya kegagalan yang ada hanya seseorang yang tidak ingin mencoba"');
}