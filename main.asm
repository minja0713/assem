OPTION CASEMAP:NONE

EXTERN GetStdHandle:PROC
EXTERN ReadConsoleA:PROC
EXTERN WriteConsoleA:PROC
EXTERN ExitProcess:PROC

includelib kernel32.lib

STD_INPUT_HANDLE  EQU -10
STD_OUTPUT_HANDLE EQU -11

.data
    hInput       QWORD ?
    hOutput      QWORD ?
    charsRead    DWORD ?
    charsWritten DWORD ?
    inputBuffer  BYTE 64 DUP(?)
    attempts     DWORD 3

    password     BYTE "ASM7", 0

    introMsg     BYTE "Password check (3 attempts).", 13, 10
    introLen     EQU ($ - introMsg)

    promptMsg    BYTE "Enter password: "
    promptLen    EQU ($ - promptMsg)

    wrongMsg     BYTE "Incorrect password.", 13, 10
    wrongLen     EQU ($ - wrongMsg)

    successMsg   BYTE "Access granted!", 13, 10
    successLen   EQU ($ - successMsg)

    lockedMsg    BYTE "No attempts left. Access denied.", 13, 10
    lockedLen    EQU ($ - lockedMsg)

.code

; RCX = 출력할 문자열 주소
; EDX = 문자열 길이
PrintString PROC
    sub rsp, 28h

    mov r8d, edx
    mov rdx, rcx
    mov rcx, QWORD PTR [hOutput]
    lea r9, charsWritten

    ; WriteConsoleA의 다섯 번째 인자
    mov QWORD PTR [rsp+20h], 0
    call WriteConsoleA

    add rsp, 28h
    ret
PrintString ENDP

PUBLIC asm_start

asm_start PROC
    sub rsp, 28h

    ; 표준 입력 핸들 가져오기
    mov ecx, STD_INPUT_HANDLE
    call GetStdHandle
    mov QWORD PTR [hInput], rax

    ; 표준 출력 핸들 가져오기
    mov ecx, STD_OUTPUT_HANDLE
    call GetStdHandle
    mov QWORD PTR [hOutput], rax

    ; 안내 문구 출력
    lea rcx, introMsg
    mov edx, introLen
    call PrintString

ask_password:
    ; 입력 안내 출력
    lea rcx, promptMsg
    mov edx, promptLen
    call PrintString

    ; 한 줄 입력받기
    mov rcx, QWORD PTR [hInput]
    lea rdx, inputBuffer
    mov r8d, SIZEOF inputBuffer
    lea r9, charsRead

    ; ReadConsoleA의 다섯 번째 인자
    mov QWORD PTR [rsp+20h], 0
    call ReadConsoleA

    ; 정답 문자열과 입력 문자열의 시작 주소
    lea r10, password
    lea r11, inputBuffer
    mov ecx, DWORD PTR [charsRead]

compare_chars:
    ; 입력 문자를 모두 확인했으면 비교 종료
    test ecx, ecx
    jz input_finished

    mov dl, BYTE PTR [r11]

    ; Enter 키의 줄바꿈 문자를 만나면 입력 끝
    cmp dl, 13
    je input_finished
    cmp dl, 10
    je input_finished

    ; 정답 문자열이 먼저 끝났으면 입력이 더 긴 것
    mov al, BYTE PTR [r10]
    cmp al, 0
    je wrong_password

    ; 현재 문자가 다른지 비교
    cmp al, dl
    jne wrong_password

    ; 다음 문자로 이동
    inc r10
    inc r11
    dec ecx
    jmp compare_chars

input_finished:
    ; 입력이 정답 문자열 끝까지 일치하는지 확인
    cmp BYTE PTR [r10], 0
    jne wrong_password

    jmp access_granted

wrong_password:
    dec DWORD PTR [attempts]
    cmp DWORD PTR [attempts], 0
    je no_attempts_left

    lea rcx, wrongMsg
    mov edx, wrongLen
    call PrintString
    jmp ask_password

access_granted:
    lea rcx, successMsg
    mov edx, successLen
    call PrintString
    jmp program_exit

no_attempts_left:
    lea rcx, lockedMsg
    mov edx, lockedLen
    call PrintString

program_exit:
    mov ecx, 0
    call ExitProcess

asm_start ENDP
END