
    EXPORT main         ; we need this for the linker
                        ;- In this context it set the entry point,too


    AREA |.data|, DATA, READWRITE, ALIGN = 2

PrimzahlenFeld FILL 1001,1,1                           ;1001 anzahl der Elemente 1 wert der elemnte 1 größe der elemente(byte)
PrimzahlenSpeicherFeld  FILL 168,0,4


;* We need minimal memory setup of InRootSection placed in Code Section
    AREA  |.text|, CODE, READONLY, ALIGN = 3
    ALIGN


main
 
                LDR     r0, =PrimzahlenFeld             ;lädt die Startadresse von PrimzahlenFeld
                MOV     r1,#0                           ;r1 entspricht false
                MOV     r5,#1001
                STRB    r1,[r0]                         
                STRB    r1,[r0,#1]                      ;0 und 1 werden auf false(0) gesetzt


                MOV     r2,#2                           ;r2 entspricht i (Index) aus dem Java-Code

For_01
                MUL     r4,r2,r2                        ;berechnet das Quadrat von i, um die Schleife bis zur Quadratwurzel von 1000 laufen zu lassen
                CMP     r4,r5                           ;vergleicht das Quadrat von i mit 1001
                BGE     endFor_01                       ;springt zum Ende der äußeren Schleife, wenn i*i größer oder gleich 1001 ist
If_01
                LDRB    r4,[r0,r2]                      ;lädt den Wert beim aktuellen Index aus dem Feld
                CMP     r4,#1                           ;überprüft, ob beim aktuellen Index eine Primzahl markiert ist
                BNE     endIf_01                        ;springt bei false (r4 == 0) zum Ende der if-Abfrage
                MUL     r3,r2,r2                        ;berechnet das erste Vielfache für die nächste for-Schleife (i*i)
For_02

                CMP     r3,r5                           ;vergleicht das aktuelle Vielfache mit 1001
                BGE     endFor_02                       ;springt zum Ende der inneren Schleife, wenn j >= 1001

                STRB    r1,[r0,r3]                      ;setzt das aktuelle Vielfache im Feld auf false
                ADD     r3,r3,r2                        ;erhöht das Vielfache um i (j += i)
                B       For_02                          ;springt zum Anfang der inneren Schleife
endFor_02             
endIf_01
                ADD     r2,r2,#1                        ;erhöht i um 1
                B       For_01                          ;springt zum Anfang der äußeren Schleife
endFor_01

;Zählung der Anzahl von Primzahlen

                MOV     r6,#0                           ;r6 entspricht anzahl gezählter werte
                MOV     r2,#0                           ;r2 entspricht i (Index)

For_03
                CMP     r2,r5                           ;vergleicht i mit 1001
                BGE     endFor_03                       ;beendet die Schleife, wenn i >= 1001

                LDRB    r4,[r0,r2]                      ;lädt den aktuellen Wert aus dem Feld
                CMP     r4,#1                           ;prüft, ob der Wert 1 ist
                BNE     endIf_02                        ;überspringt das Zählen, wenn der Wert 0 ist

                ADD     r6,r6,#1                        ;erhöht PrimZähler um 1

endIf_02
                ADD     r2,r2,#1                        ;erhöht den Index i um 1
                B       For_03                          ;springt zum Anfang der Schleife

endFor_03


;Speicherung der Primzahlen

                MOV     r2,#0                           ;index für PrimzahlenFeld
                MOV     r3,#0                           ;index für PrimzahlenSpeicherFeld
                MOV     r5,#1001
                LDR     r1,= PrimzahlenSpeicherFeld     ;lädt die Startadresse des Ergebnisfeldes

For_04
                CMP     r2,r5                           ;vergleicht i mit 1001
                BGE     endFor_04                       ;beendet die Schleife, wenn i >= 1001

If_03
                LDRB    r4,[r0,r2]                      ;lädt den aktuellen Wert aus dem Primzahlenfeld
                CMP     r4,#1                           ;prüft, ob die aktuelle Zahl eine Primzahl ist
                BNE     endIf_03                        ;überspringt das Speichern, wenn keine Primzahl

                STR     r2,[r1,r3]                         ;speichert den Index i im Ergebnisfeld
                ADD     r3,r3,#4                        ;erhöht den Schreibindex um 1

endIf_03
                ADD     r2,r2,#1                        ;erhöht den Index i um 1
                B       For_04                          ;springt zum Anfang der Schleife

endFor_04



Forever
                B   Forever

    

    ALIGN
    END

