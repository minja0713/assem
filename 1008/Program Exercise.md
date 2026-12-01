When you write programs to solve the programming exercises, use multiple procedures when
possible. Follow the style and naming conventions used in this book, unless instructed otherwise
by your instructor. Use explanatory comments in your programs at the beginning of each procedure and next to nontrivial statements.


1. Draw Text Colors
Write a program that displays the same string in four different colors, using a loop.
Call the SetTextColor procedure from the book’s link library.
Any colors may be chosen, but you may find it easiest to change the foreground color.
요구사항: 동일한 문자열을 네 가지 색상으로 출력한다. SetTextColor 프로시저를 호출하고 반복문을 사용한다.

    INCLUDE Irvine32.inc

    .data
        message BYTE "Assembly Programming", 0

        ; Four foreground colors
        colors DWORD lightRed, lightGreen, lightBlue, yellow

    .code
    main PROC
        mov esi, OFFSET colors
        mov ecx, LENGTHOF colors

    L1:
        ; Set the foreground color for the current iteration
        mov eax, [esi]
        call SetTextColor

        ; Display the same string in the selected color
        mov edx, OFFSET message
        call WriteString
        call Crlf

        add esi, TYPE colors
        loop L1

        ; Restore the default text color
        mov eax, lightGray + (black * 16)
        call SetTextColor

        exit
    main ENDP

    END main


2. Linking Array Items
Suppose you are given three data items that indicate a starting index in a list, an array of characters, and an array of link index. 
You are to write a program that traverses the links and locates the characters in their correct sequence. 
For each character you locate, copy it to a new array.
Suppose you used the following sample data, and assumed the arrays use zero-based indexes:

    start = 1
    chars:     H  A  C  E  B  D  F  G
    links:     0  4  5  6  2  3  7  0 

Then the values copied (in order) to the output array would be A,B,C,D,E,F,G,H.
Declare the character array as type BYTE, and to make the problem more interesting, declare the links array type DWORD.
요구사항: start에서 시작해 links 배열이 가리키는 인덱스를 순서대로 따라가고, 해당 위치의 문자를 새로운 배열에 복사한다.

  INCLUDE Irvine32.inc

    .data
    start = 1

    chars BYTE 'H', 'A', 'C', 'E', 'B', 'D', 'F', 'G'
    links BYTE 0, 4, 5, 6, 2, 3, 7, 0

    output BYTE 8 DUP(?)

    .code
    main PROC
        mov esi, start                   ; ESI = 시작 인덱스 = 1
        mov edi, 0                       ; EDI = 출력 배열 인덱스
        mov ecx, 8                       ; 반복 횟수 = 8

    L1:
        movzx eax, chars[esi]            ; AL = chars[esi]
        mov output[edi], al              ; output[edi] = chars[esi]

        movzx esi, links[esi]            ; ESI = links[esi] (다음 인덱스)

        inc edi                          ; 출력 배열 인덱스 증가
        loop L1

        ; 출력 배열 출력
        lea edx, output
        call WriteString
        call Crlf

        exit
    main ENDP

    END main

    실행 결과: A.B.C.D.E.F.G.H


3. Simple Addition (1)
Write a program that clears the screen, locates the cursor near the middle of the screen, 
prompts the user for two integers, adds the integers, and displays their sum.


4. Simple Addition (2)
Use the solution program from the preceding exercise as a starting point. Let this new program
repeat the same steps three times, using a loop. Clear the screen after each loop iteration.


5. BetterRandomRange Procedure
The RandomRange procedure from the Irvine32 library generates a pseudorandom integer between 0 and N  1. 
Your task is to create an improved version that generates an integer between M and N1. 
Let the caller pass M in EBX and N in EAX. If we call the procedure BetterRandomRange, 
the following code is a sample test:

    mov   ebx,-300            ; lower bound
    mov   eax,100             ; upper bound
    call  BetterRandomRange

Write a short test program that calls BetterRandomRange from a loop that repeats 50 times.
Display each randomly generated value


6. Random Strings
Create a procedure that generates a random string of length L, containing all capital letters.
When calling the procedure, pass the value of L in EAX, and pass a pointer to an array of byte
that will hold the random string. Write a test program that calls your procedure 20 times and displays the strings in the console window.


7. Random Screen Locations
Write a program that displays a single character at 100 random screen locations, using a timing delay of 100 milliseconds. 
Hint: Use the GetMaxXY procedure to determine the current size of the console window.


8. Color Matrix
Write a program that displays a single character in all possible combinations of foreground and background colors (16  16  256). 
The colors are numbered from 0 to 15, so you can use a nested loop to generate all possible combinations.


9. Recursive Procedure
Direct recursion is the term we use when a procedure calls itself. 
Of course, you never want to let a procedure keep calling itself forever, because the runtime stack would fill up. 
Instead, you must limit the recursion in some way. Write a program that calls a recursive procedure. 
Inside this procedure, add 1 to a counter so you can verify the number of times it executes. 
Run your program with a debugger, and at the end of the program, check the counter’s value. 
Put a number in ECX that specifies the number of times you want to allow the recursion to continue. 
Using only the LOOP instruction (and no other conditional statements from later chapters), 
find a way for the recursive procedure to call itself a fixed number of times.


10. Fibonacci Generator
Write a procedure that produces N values in the Fibonacci number series and stores them in an array of doubleword. 
Input parameters should be a pointer to an array of doubleword, a counter of the number of values to generate. 
Write a test program that calls your procedure, passing N = 47. 
The first value in the array will be 1, and the last value will be 2,971,215,073. 
Use the Visual Studio debugger to open and inspect the array contents.


11. Finding Multiples of K
In a byte array of size N, write a procedure that finds all multiples of K that are less than N. 
Initialize the array to all zeros at the beginning of the program, and then whenever a multiple is found, 
set the corresponding array element to 1. 
Your procedure must save and restore any registers it modifies. 
Call your procedure twice, with K = 2, and again with K = 3. Let N equal to 50.
Run your program in the debugger and verify that the array values were set correctly. 
Note: This procedure can be a useful tool when finding prime integers. 
An efficient algorithm for finding prime numbers is known as the Sieve of Eratosthenes. 
You will be able to implement this algorithm when conditional statements are covered in Chapter 6.
