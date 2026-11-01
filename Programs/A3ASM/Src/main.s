
;************************************************
;* Beginn der globalen Daten *
;************************************************
                   AREA MyData, DATA, align = 2
Base
;Define Constant Word  2 Byte
VariableA          DCW 0x1234
VariableB          DCW 0x4711
;Define Constant Doubleword  4 Byte
VariableC          DCD  0

MeinHalbwortFeld   DCW 0x22 , 0x3e , -52, 78 , 0x27 , 0x45

MeinWortFeld       DCD 0x12345678 , 0x9dca5986
                   DCD -872415232 , 1308622848
                   DCD 0x27000000
                   DCD 0x45000000

;Define Constant Byte  1 Byte
MeinTextFeld       DCB "ABab0123",0

                   EXPORT VariableA
                   EXPORT VariableB
                   EXPORT VariableC
                   EXPORT MeinHalbwortFeld
                   EXPORT MeinWortFeld
                   EXPORT MeinTextFeld

;***********************************************
;* Beginn des Programms *
;************************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3
; ----- S t a r t des Hauptprogramms -----
                EXPORT main
                EXTERN initITSboard
main            PROC
                bl    initITSboard                 ; HW Initialisieren

; Laden von Konstanten in Register
                ; Lädt einen Zahlenwert in R0.
                mov   r0,#0x12                      ; Anw-01
                mov   r1,#-128                      ; Anw-02
                ; Lädt einen 32 Bit Wert in R2.
                ldr   r2,=0x12345678                ; Anw-03

; Zugriff auf Variable
                ; Lädt die Speicheradresse von VariableA in R0.
                ldr   r0,=VariableA                 ; Anw-04
                ; Lädt ein Halbwort von der Adresse in R0.
                ldrh  r1,[r0]                       ; Anw-05
                ; Lädt ein 32 Bit Wort von der Adresse in R0.
                ldr   r2,[r0]                       ; Anw-06
                ; Speichert R2 an der berechneten Zieladresse.
                str   r2,[r0,#VariableC-VariableA]  ; Anw-07

; Zugriff auf Felder (Speicherzellen)
                ldr   r0,=MeinHalbwortFeld          ; Anw-08
                ldrh  r1,[r0]                       ; Anw-09
                ldrh  r2,[r0,#2]                    ; Anw-10
                mov   r3,#10                        ; Anw-11
                 ; Verwendet einen Registerwert als Adressoffset.
                ldrh  r4,[r0,r3]                    ; Anw-12
                 ; Erhöht R0 vor dem Laden um 2 und speichert die neue Adresse in R0.
                ldrh  r5,[r0,#2]!                   ; Anw-13
                ldrh  r6,[r0,#2]!                   ; Anw-14
                 ; Speichert ein Halbwort an der Zieladresse.
                strh  r6,[r0,#2]!                   ; Anw-15

; Addition und Subtraktion von unsigned / signed Integer-Werten
                ldr  r0,=MeinWortFeld               ; Anw-16
                ldr  r1,[r0]                        ; Anw-17
                ldr  r2,[r0,#4]                     ; Anw-18
                 ; Addiert R1 und R2 und aktualisiert die Statusflags.
                adds r3,r1,r2                       ; Anw-19

                ldr  r4,[r0,#8]                     ; Anw-20
                ldr  r5,[r0,#12]                    ; Anw-21
                 ; Subtrahiert R5 von R4 und aktualisiert die Statusflags.
                subs r6,r4,r5                       ; Anw-22

                ldr  r7,[r0,#16]                    ; Anw-23
                ldr  r8,[r0,#20]                    ; Anw-24
                subs r9,r7,r8                       ; Anw-25

forever         b   forever                         ; Anw-26
                ENDP
                END