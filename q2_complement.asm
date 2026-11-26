Full Name : Abdelhamid Ahmed Abdelhamid
Student Id : 2025003702
Section : S6
Question : 2

        LDA  2500H      ; A = input number
        CMA             ; A = 1's complement
        STA  2501H      ; store 1's complement
        ADI  01H        ; A = 1's complement + 1 = 2's complement
        STA  2502H      ; store 2's complement
        HLT
