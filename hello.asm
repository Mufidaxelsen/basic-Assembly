; Program Biodata + Penjumlahan & Pengurangan Dua Bilangan
section .data
    ; Data Aritmatika
    angka1        dd 2
    angka2        dd 3
    hasil         dd 0
    hasilKurang   dd 0

    teksHasil     db "Hasil 2 + 3 = ", 0
    teksHasilLen  equ $ - teksHasil

    teksKurang    db "Hasil 3 - 2 = ", 0
    teksKurangLen equ $ - teksKurang

    newline       db 10

    ; Biodata
    nama          db "Nama   : Muhammad Mufid Azhar", 10
    namaLen       equ $ - nama

    usia          db "Usia   : 19", 10
    usiaLen       equ $ - usia

    alamat1       db "Alamat :", 10
    alamat1Len    equ $ - alamat1

    alamat2       db "- jalan Pribadi", 10
    alamat2Len    equ $ - alamat2

    alamat3       db "- RT|RW 04/07", 10
    alamat3Len    equ $ - alamat3

    alamat4       db "- Beji", 10
    alamat4Len    equ $ - alamat4

    alamat5       db "- Beji, Depok", 10
    alamat5Len    equ $ - alamat5

    alamat6       db "- Jawa Barat", 10
    alamat6Len    equ $ - alamat6

section .bss
    buffer resb 10      ; buffer untuk konversi angka ke string

section .text
    global _start

_start:
    ; --- Proses Penjumlahan (2 + 3) ---
    mov eax, [angka1]
    add eax, [angka2]
    mov [hasil], eax

    ; Print teks hasil penjumlahan
    mov ecx, teksHasil
    mov edx, teksHasilLen
    call print_string

    ; Konversi hasil ke ASCII & print
    mov eax, [hasil]
    add eax, '0'
    mov [buffer], eax

    mov ecx, buffer
    mov edx, 1
    call print_string

    ; Print newline
    mov ecx, newline
    mov edx, 1
    call print_string

    ; --- Proses Pengurangan (3 - 2) ---
    mov eax, [angka2]
    sub eax, [angka1]
    mov [hasilKurang], eax

    ; Print teks hasil pengurangan
    mov ecx, teksKurang
    mov edx, teksKurangLen
    call print_string

    ; Konversi hasil pengurangan ke ASCII & print
    mov eax, [hasilKurang]
    add eax, '0'
    mov [buffer], eax

    mov ecx, buffer
    mov edx, 1
    call print_string

    ; Print newline
    mov ecx, newline
    mov edx, 1
    call print_string

    ; --- Print Biodata (pakai fungsi print_string) ---
    mov ecx, nama
    mov edx, namaLen
    call print_string

    mov ecx, usia
    mov edx, usiaLen
    call print_string

    mov ecx, alamat1
    mov edx, alamat1Len
    call print_string

    mov ecx, alamat2
    mov edx, alamat2Len
    call print_string

    mov ecx, alamat3
    mov edx, alamat3Len
    call print_string

    mov ecx, alamat4
    mov edx, alamat4Len
    call print_string

    mov ecx, alamat5
    mov edx, alamat5Len
    call print_string

    mov ecx, alamat6
    mov edx, alamat6Len
    call print_string

    ; Exit program
    mov eax, 1
    xor ebx, ebx
    int 0x80

; --- Subroutine / Fungsi untuk mencetak string ---
; Input: ecx = alamat string, edx = panjang string
print_string:
    mov eax, 4
    mov ebx, 1
    int 0x80
    ret