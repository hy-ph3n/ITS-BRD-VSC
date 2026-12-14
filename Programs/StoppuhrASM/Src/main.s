
    EXTERN GUI_init
    EXTERN TP_Init
    EXTERN initTimer
    EXTERN lcdSetFont
    EXTERN lcdGotoXY
    EXTERN lcdPrintS
    EXTERN lcdPrintC
    EXTERN Delay

;********************************************
; Data section
;********************************************
    AREA MyData, DATA, align = 2

DEFAULT_BRIGHTNESS DCW 800
MY_TEXT DCB "Stoppuhr", 0

;********************************************
; Code section
;********************************************
    AREA |.text|, CODE, READONLY, ALIGN = 3

    EXPORT main [CODE]

main PROC

    ; Hardware initialisieren
    BL initITSboard

    LDR R1, =DEFAULT_BRIGHTNESS
    LDRH R0, [R1]
    BL GUI_init

    BL initTimer

    LDR R1, =TIM2_PSC
    MOV R0, #(90*10-1)
    STRH R0, [R1]

    LDR R1, =TIM2_ERG
    MOV R0, #0x01
    STRH R0, [R1]

    MOV R0, #24
    BL lcdSetFont

    ;----------------------------------------
    ; Ihre Initialisierung
    ;----------------------------------------

    ; LEDs ausschalten
    BL LEDs_Off

    ;----------------------------------------
    ; Hauptschleife
    ;----------------------------------------

superloop

    ; Taster einlesen
    BL Read_Buttons

    ; S5 gedrückt?
    TST R0, #(1 << 5)
    BEQ Button_S5

    ; S6 gedrückt?
    TST R0, #(1 << 6)
    BEQ Button_S6

    ; S7 gedrückt?
    TST R0, #(1 << 7)
    BEQ Button_S7

    B superloop


Button_S5

    ; S5: INIT
    ; D8 und D9 ausschalten
    BL LEDs_Off

    B superloop


Button_S6

    ; S6: HOLD
    ; D8 und D9 einschalten
    BL LEDs_Hold

    B superloop


Button_S7

    ; S7: RUNNING
    ; D8 einschalten, D9 ausschalten
    BL LEDs_Running

    B superloop

    ENDP


;********************************************
; Taster einlesen
;********************************************

Read_Buttons PROC

    LDR R0, =GPIO_F_PIN
    LDRH R0, [R0]

    AND R0, R0, #0xFF

    BX LR

    ENDP


;********************************************
; Beide LEDs ausschalten
;********************************************

LEDs_Off PROC

    LDR R1, =GPIO_D_CLR

    MOV R0, #0x03
    STRH R0, [R1]

    BX LR

    ENDP


;********************************************
; RUNNING: D8 an, D9 aus
;********************************************

LEDs_Running PROC

    ; D8 einschalten
    LDR R1, =GPIO_D_SET
    MOV R0, #0x01
    STRH R0, [R1]

    ; D9 ausschalten
    LDR R1, =GPIO_D_CLR
    MOV R0, #0x02
    STRH R0, [R1]

    BX LR

    ENDP


;********************************************
; HOLD: D8 an, D9 an
;********************************************

LEDs_Hold PROC

    LDR R1, =GPIO_D_SET

    MOV R0, #0x03
    STRH R0, [R1]

    BX LR

    ENDP


    ALIGN
    END
