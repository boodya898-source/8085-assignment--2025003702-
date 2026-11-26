Full Name : Abdelhamid Ahmed Abdelhamid
Student Id : 2025003702
Section : S6
Question : 3

        LDA  2500H      ; A = N
        MOV  D, A       ; D = loop counter
        LXI  H, 2501H   ; HL points to array start
        MVI  B, 00H     ; B = even count
        MVI  C, 00H     ; C = odd count

LOOP:   MOV  A, M       ; A = current element
        ANI  01H        ; test bit 0
        JZ   EVEN       ; bit 0 = 0 -> even
        INR  C          ; odd count++
        JMP  NEXT
EVEN:   INR  B          ; even count++
NEXT:   INX  H          ; next element
        DCR  D          ; counter--
        JNZ  LOOP       ; repeat until counter = 0

        MOV  A, B
        STA  2600H      ; store even count
        MOV  A, C
        STA  2601H      ; store odd count
        HLT
