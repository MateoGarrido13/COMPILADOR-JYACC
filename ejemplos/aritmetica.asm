.386
.model flat, stdcall
option casemap:none
include \masm32\include\masm32rt.inc

.data
    a_main DD ?
    b_main DD ?
    c_main DD ?
    c_10_ul_ul DD 10
    c_3_ul_ul DD 3
    c_2_ul_ul DD 2
    @aux5 DD ?
    @aux6 DD ?
    fmt_ulongint DB "%u",0
    msg_overflow_suma DB "Error: overflow en suma de ulongint",0

.code
start:
    jmp main_inicio
main_inicio:
    mov eax, c_10_ul_ul
    mov a_main, eax
    mov eax, c_3_ul_ul
    mov b_main, eax
    mov eax, c_2_ul_ul
    mov c_main, eax
    mov eax, b_main
    imul eax, c_main
    mov @aux5, eax
    mov eax, a_main
    add eax, @aux5
    jc error_overflow_suma
    mov @aux6, eax
    invoke crt_printf, offset fmt_ulongint, @aux6
    jmp fin_normal
error_overflow_suma:
    invoke crt_printf, offset msg_overflow_suma
    invoke ExitProcess, 1
fin_normal:
    invoke ExitProcess, 0
end start
