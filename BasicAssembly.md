# Basic-Assembly

Repositori ini berisi catatan dan latihan dasar pemrograman menggunakan bahasa **Assembly (x86 32-bit, sintaks NASM)** di lingkungan Linux.

Dibuat sebagai bagian dari perjalanan belajar untuk memahami cara kerja komputer di tingkat paling dasar—mulai dari manajemen memori, *register*, operasi aritmatika, hingga *system call* kernel Linux.

## 🛠️ Prasyarat (Tools)

Untuk melakukan *compile* dan menjalankan kode di repositori ini, kamu memerlukan:
* **NASM** (Netwide Assembler)
* **GNU Linker (`ld`)**
* Sistem operasi **Linux** (atau WSL di Windows)

Di Ubuntu/Debian, kamu bisa menginstalnya dengan perintah:
```bash
sudo apt update && sudo apt install nasm binutils
```

## 🚀 Cara Menjalankan Program

Sebagai contoh, untuk menjalankan file `hello.asm`:

1. **Assemble** (ubah kode Assembly menjadi *object file*):
   ```bash
   nasm -f elf32 hello.asm -o hello.o
   ```
2. **Link** (ubah *object file* menjadi *executable*):
   ```bash
   ld -m elf_i386 hello.o -o hello
   ```
3. **Jalankan program**:
   ```bash
   ./hello
   ```

## 📂 Daftar File & Pembelajaran

### `hello.asm`
Program sederhana yang menampilkan biodata serta hasil operasi aritmatika dua bilangan.

**Konsep yang dipelajari:**
* Struktur dasar Assembly: `section .data`, `section .bss`, dan `section .text`
* Definisi tipe data (`db`, `dd`, `resb`) dan perhitungan panjang *string* otomatis (`equ $ - label`)
* Operasi aritmatika dasar menggunakan *register* (`add` untuk penjumlahan, `sub` untuk pengurangan)
* Konversi angka *single-digit* ke karakter ASCII
* Penggunaan *subroutine* / fungsi (`call` dan `ret`) agar kode *reusable* dan lebih bersih
* Pemanggilan *system call* Linux 32-bit (`int 0x80` untuk `sys_write` dan `sys_exit`)

## 🎯 Rencana Selanjutnya (To-Do)

* [ ] Mencetak angka lebih dari 1 digit (konversi integer multi-digit ke string)
* [ ] Implementasi perulangan (*loop*)
* [ ] Implementasi percabangan (*conditional jump*: `cmp`, `je`, `jne`, dll.)
* [ ] Membaca input langsung dari pengguna (`sys_read`)

---
*Dibuat oleh Muhammad Mufid Azhar.*