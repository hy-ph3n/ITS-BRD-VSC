
; Initialisiere das ITSBoard

; Lege die maximale Zahl fest (1001)

; Reserviere Speicherplatz für ein Array mit 1001 Elementen

; Setze alle Elemente des Arrays auf TRUE

; Setze die Elemente für die Zahlen 0 und 1 auf FALSE

; Durchlaufe alle Zahlen ab 2 bis zur Wurzel der maximalen Zahl

    ; Prüfe, ob die aktuelle Zahl noch als Primzahl markiert ist

        ; Streiche alle Vielfachen der aktuellen Zahl ab ihrem Quadrat

        ; Setze die entsprechenden Array-Elemente auf FALSE


; Zähle alle noch als Primzahl markierten Zahlen

    ; Durchlaufe das erste Array

    ; Prüfe, ob das aktuelle Element noch TRUE ist

        ; Erhöhe den Primzahlzähler um eins


; Reserviere Speicherplatz für ein zweites Array
; mit genau so vielen Elementen wie gefundenen Primzahlen

; Setze den Schreibindex für das zweite Array auf 0

; Durchlaufe das erste Array

    ; Prüfe, ob das aktuelle Element noch TRUE ist

        ; Speichere den Index des Elements im zweiten Array

        ; Erhöhe den Schreibindex für das zweite Array um eins


; Halte das Programm in einer Endlosschleife

PrimzahlenFeld     FILL         1001,1,1


                LDR     r0, =PrimzahlenFeld             ;lädt die Startadresse von PrimzahlenFeld
                MOV     r1,#0                           ;r1 entspricht false
                STRB    r1,[r0]                         
                STRB    r1,[r0,#1]                      ;0 und 1 werden auf false gesetzt


                MOV     r2,#2                           ;r2 entspricht i (Index) aus dem Java-Code

For_01
                MUL     r4,r2,r2                        ;berechnet das Quadrat von i, um die Schleife bis zur Quadratwurzel von 1000 laufen zu lassen
                CMP     r4,#1001                        ;vergleicht das Quadrat von i mit 1001
                BGE     endFor_01                       ;springt zum Ende der äußeren Schleife, wenn i*i größer oder gleich 1001 ist
If_01
                LDRB    r4,[r0,r2]                      ;lädt den Wert beim aktuellen Index aus dem Feld
                CMP     r4,#1                           ;überprüft, ob beim aktuellen Index eine Primzahl markiert ist
                BNE     endIf_01                        ;springt bei false (r4 == 0) zum Ende der if-Abfrage
                MUL     r3,r2,r2                        ;berechnet das erste Vielfache für die nächste for-Schleife (i*i)
For_02
                CMP     r3,#1001                        ;vergleicht das aktuelle Vielfache mit 1001
                BGE     endFor_02                       ;springt zum Ende der inneren Schleife, wenn j >= 1001

                STRB    r1,[r0,r3]                      ;setzt das aktuelle Vielfache im Feld auf false
                ADD     r3,r3,r2                        ;erhöht das Vielfache um i (j += i)
                B       For_02                          ;springt zum Anfang der inneren Schleife
endFor_02             
endIf_01
                ADD     r2,r2,#1                        ;erhöht i um 1
                B       For_01                          ;springt zum Anfang der äußeren Schleife
endFor_01