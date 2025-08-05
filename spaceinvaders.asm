*=$1001 ;Startadresse RAM

                    BYTE           $0B, $10, $0A, $00, $9E, $34, $31,  $30, $39, $00, $00, $00 ;BASIC PROGRAM TO BOOT MACHINE CODE


;CONSTANS
FONTCOLOR           = $01                    ;COLOR USED FOR SPRITES, TEXTS; 01 = WHITE
BGCOLOR             = $08                    ;SETS BACKGROUND AND BORDER TO BLACK
DDRB                = $9122                  ;DATA DIRECTION REGISTER B; 0 = READ / 1 = WRITE
PRB                 = $9111                  ;OUTPUT REGISTER A CONTAINS UP, DOWN, LEFT, FIRE OF JOYSTICK
PRBR                = $9120                  ; OUTPUT REGISTER B CONTAINS RIGHT OF JOYSTICK

START               LDX            #$00
                    LDY            #$00
                    LDA            #$FF      ;CHANGE POINTER
                    STA            $9005
                    LDA            #%01111111;CHANGE FROM RIGHT TO READ
                    STA            DDRB

COPYLOOP            LDA            $8000,X   ; COPY CHARACTERS FROM ROM BEGINNING AT $8000 FROM ROM
                    STA            $1C00,X   ; SAVE CHARACTERS AT $1C00
                    LDA            $8100,X
                    STA            $1D00,X
                    INX
                    BNE            COPYLOOP

COPYALIEN           LDA            ALIENSPRITE,Y;REPLACE $ WITH ALIENSSPRITE
                    STA            $1C00 + $120,Y
                    INY
                    CPY            #8
                    BNE            COPYALIEN
                    LDY            #$00
                    LDX            #$00

COPYSHIP            LDA            SHIPSPRITE,Y;REPLACE * WITH SHIPSPRITE
                    STA            $1C00 + $150,Y
                    INY
                    CPY            #8
                    BNE            COPYSHIP

COPYSHOT            LDA            SHOTSPRITE,X;REPLACE + WITH SHOT SPRITE
                    STA            $1C00 + $158,X
                    INX
                    CPX            #8
                    BNE            COPYSHOT
                    LDY            #$00
                    LDX            #$00

CLEAR               LDA            #$20      ;LOAD SPACE CHARACTER
                    STA            $1E00,X   ;STORE IN RAM
                    LDA            #FONTCOLOR;LOAD COLOR WHITE
                    STA            $9600,X   ;SET FONT COLOR WHITE
                    INX
                    BNE            CLEAR
                    LDA            #BGCOLOR
                    STA            $900F
                    LDX            #$00

;TITLE SCREEN
PRINTTITLE          LDA            TITLE,X
                    CMP            #0
                    BEQ            SHOWAUTHOR
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTTITLE

SHOWAUTHOR          LDX            #$00
                    LDY            #$00

PRINTAUTHOR         LDA            AUTHOR,X
                    CMP            #0
                    BEQ            PRINTPRESSA
                    STA            $1E2C,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTAUTHOR

PRINTPRESSA         LDA            PRESSA,Y
                    CMP            #0
                    BEQ            SHOWPRESSD
                    STA            $1E6E,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            PRINTPRESSA

SHOWPRESSD          LDX            #$00
                    LDY            #$00

PRINTPRESSD         LDA            PRESSD,X
                    CMP            #0
                    BEQ            PRINTPRESSSP
                    STA            $1E9A,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTPRESSD

PRINTPRESSSP        LDA            PRESSSP,Y
                    CMP            #0
                    BEQ            SHOWPRESSK
                    STA            $1EC6,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            PRINTPRESSSP

SHOWPRESSK          LDX            #$00
                    LDY            #$00

PRINTPRESSK         LDA            PRESSK,X
                    CMP            #0
                    BEQ            AWAITKEY
                    STA            $1F60,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTPRESSK

AWAITKEY                                     ;JSR            $FFE4
                                             ;BEQ            AWAITKEY
                    LDA            PRB
                    AND            #%00100000
                    BNE            AWAITKEY
                    LDY            #0

CLEARSCREEN         LDA            #$20
                    STA            $1E00,Y
                    STA            $1F00,Y
                    INY
                    BEQ            RESETVALUES
                    JMP            CLEARSCREEN


RESETVALUES         LDX            #$00
                    LDY            #$00

PRINTSCORELABEL     LDA            STATUSSCORE,X
                    CMP            #0
                    BEQ            PRINTSCOREVAL
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTSCORELABEL

PRINTSCOREVAL       LDA            #$30
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    LDA            SCORE
                    CLC
                    ADC            #$30
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    STX            SCOREPOSITION
                    INX
                    LDA            #$20
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX

PRINTLEVELLABEL     LDA            STATUSLEVEL,Y
                    CMP            #0
                    BEQ            PRINTLEVELVAL
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    INY
                    JMP            PRINTLEVELLABEL

PRINTLEVELVAL       LDA            LEVEL
                    CLC
                    ADC            #$30
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    LDA            #$20
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    LDY            #$0

PRINTHPLABEL        LDA            STATUSHP,Y
                    CMP            #0
                    BEQ            PRINTHPVAL
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    INY
                    JMP            PRINTHPLABEL

PRINTHPVAL          LDA            HP
                    CLC
                    ADC            #$30
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    STX            HPPOSITION
                    LDX            #$0
                    LDY            #$0

PRINTSHIP           LDA            SHIPY
                    ASL
                    ASL
                    ASL
                    ADC            SHIPY
                    ADC            SHIPY
                    ADC            SHIPY
                    ASL
                    CLC
                    ADC            SHIPX
                    TAX
                    LDA            #$2A
                    STA            $1E00+256,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    LDY            #0

PRINTALIENS         LDA            ALIENSYPOS,Y
                    CMP            #0
                    BEQ            GAMELOGIC
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ASL
                    CLC
                    ADC            ALIENSXPOS,Y
                    TAX
                    LDA            #$24
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INY
                    JMP            PRINTALIENS

GAMELOGIC           LDA            GAMEOVER
                    BEQ            CONTINUEGL
                    JMP            RESETVAL

CONTINUEGL          JSR            DELAY
                    LDA            COUNTER
                    CMP            #1
                    BEQ            MOVEATMP
                    JSR            ALIENAUTOSHOOT
                    LDA            ALIENSHOTACTIVE
                    BEQ            CHECKPLAYERSHOT
                    JSR            MOVEALIENSHOTUP

CHECKPLAYERSHOT     LDA            SHOTACTIVE
                    BEQ            CHECKJOYSTICK
                    JSR            MOVESHOTUP
                    JMP            GAMELOGIC

ALIENAUTOSHOOT      LDA            ALIENSHOTACTIVE
                    CMP            #40
                    BEQ            ALIENMOVEUP
                    LDA            ALIENSHOTCOUNTER
                    CMP            #10
                    BEQ            KEYASHOT
                    RTS

ALIENMOVEUP         JMP            MOVEALIENSHOTUP

KEYASHOT            JMP            ALIENSHOOT

MOVEATMP            LDA            #0
                    STA            COUNTER
                    JMP            MOVEALIENS

CHECKJOYSTICK       LDA            PRB
                    STA            JOYSTATUS
                    LDA            JOYSTATUS
                    AND            #%00010000
                    BNE            CHECK_RIGHT
                    LDA            MOVECOUNTER
                    CMP            #12
                    BCC            GAMELOGIC
                    JSR            MOVELEFT
                    JMP            GAMELOGIC

CHECK_RIGHT         LDA            PRBR
                    AND            #%10000000
                    BNE            CHECK_FIRE
                    LDA            MOVECOUNTER
                    CMP            #12
                    BCC            GAMELOGIC
                    JSR            MOVERIGHT
                    JMP            GAMELOGIC

CHECK_FIRE          LDA            SHOTACTIVE
                    BNE            GOTOGAMELOGIC
                    LDA            JOYSTATUS
                    AND            #%00100000
                    BNE            GOTOGAMELOGIC
                    JSR            SHOOT
                    LDA            #0
                    STA            JOYSTATUS
                    JMP            GAMELOGIC

;CHECKKEYS           JSR            $FFE4
;                    CMP            #$41      ;A IS PRESSED
;                    BEQ            MOVELEFT
;                    CMP            #$44      ;D IS PRESSED
;                    BEQ            MOVERIGHT
;                    CMP            #$20      ;SPACE IS PRESSED
;                    BEQ            SHOOT
;                    JMP            GAMELOGIC

GOTOGAMELOGIC       JMP            GAMELOGIC

MOVELEFT            LDA            SHIPX
                    BEQ            GOTOGAMELOGIC
                    SEC
                    SBC            #1
                    STA            SHIPX
                    JSR            CHANGESHIPL
                    JMP            GAMELOGIC

MOVERIGHT           LDA            SHIPX
                    CMP            #21
                    BEQ            GOTOGAMELOGIC
                    CLC
                    ADC            #1
                    STA            SHIPX
                    JSR            CHANGESHIPR
                    JMP            GAMELOGIC

CHANGESHIPL         LDA            SHIPY
                    ASL
                    ASL
                    ASL
                    ADC            SHIPY
                    ADC            SHIPY
                    ADC            SHIPY
                    ASL
                    CLC
                    ADC            SHIPX
                    TAX
                    LDA            #$2A
                    STA            $1F00,X
                    LDA            #$20
                    STA            $1E01+256,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

CHANGESHIPR         LDA            SHIPY
                    ASL
                    ASL
                    ASL
                    ADC            SHIPY
                    ADC            SHIPY
                    ADC            SHIPY
                    ASL
                    CLC
                    ADC            SHIPX
                    TAX
                    LDA            #$2A
                    STA            $1F00,X
                    LDA            #$20
                    STA            $1E00+255,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

SHOOT               LDA            #1
                    STA            SHOTACTIVE
                    LDA            SHIPX
                    STA            SHOTX
                    LDA            SHIPY
                    STA            SHOTY
                    JSR            DRAWSHOT
                    LDA            #208
                    STA            NOTE
                    JSR            PLAYSOUND
                    JMP            GAMELOGIC

PLAYSOUND           LDA            #15       ; MAXIMUM VOLUME (15)
                    STA            $900E     ; VOLUME REGISTER

                    LDA            NOTE      ; MEDIUM FREQUENCY FOR SHOT
                    STA            $900C

                    LDA            #219      ; NOISE SETTING
                    STA            $900D

                    LDX            #40
SOUND_DELAY         LDY            #255
SOUND_INNER         DEY
                    BNE            SOUND_INNER
                    DEX
                    BNE            SOUND_DELAY
                    LDA            #0        ; TURN SOUND OFF
                    STA            $900C
                    STA            $900D
                    RTS

DRAWSHOT            LDA            SHOTACTIVE
                    BEQ            ENDDRAWSHOT
                    LDA            SHOTY
                    CMP            #2
                    BCC            ENDRESET
                    SEC
                    SBC            #1
                    STA            SHOTY
                    LDA            SHOTY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            SHOTY
                    ADC            SHOTY
                    ADC            SHOTY
                    ASL
                    CLC
                    ADC            SHOTX
                    TAX
                    LDA            SHOTY
                    CMP            #12
                    BCC            DRAWUPHALF
                    JMP            DRAWDOWNHALF

ENDDRAWSHOT         JMP            GAMELOGIC

ENDRESET            JMP            RESETSHOT

MOVESHOTUP          LDA            ALIENSHOTACTIVE
                    CMP            #1
                    BEQ            ALIENTWOMOVE
                    LDA            SHOTY
                    CMP            #2
                    BCC            RESETSHOT
                    JSR            CHECKCOLLISION
                    JSR            ERASESHOTPOS
                    JSR            DRAWSHOT
                    RTS

ALIENTWOMOVE        JMP            MOVEALIENSHOTUP

ERASESHOTPOS        LDA            SHOTY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            SHOTY
                    ADC            SHOTY
                    ADC            SHOTY
                    ASL
                    CLC
                    ADC            SHOTX
                    TAX
                    LDA            SHOTY
                    CMP            #12
                    BCC            EREASEUPHALF
                    JMP            EREASEDOWNHALF

DRAWUPHALF          CPX            255
                    BCC            BEENDEN
                    LDA            #$2B
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    RTS

DRAWDOWNHALF        CPX            242
                    BCC            BEENDEN
                    LDA            #$2B
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

BEENDEN             RTS

EREASEUPHALF        CPX            255
                    BCC            BEENDEN
                    LDA            #$20
                    STA            $1E00,X
                    RTS

EREASEDOWNHALF      CPX            242
                    BCC            BEENDEN
                    LDA            #$20
                    STA            $1F00,X
                    RTS

RESETSHOT           JSR            ERASESHOTPOS;DELETE SHOT BEFORE RESETING
                    LDA            #0
                    STA            SHOTACTIVE
                    RTS

CHECKCOLLISION      LDX            #0
                    LDY            #0

CHECKCOLLISIONY     LDA            ALIENSYPOS,Y
                    CMP            SHOTY
                    BEQ            CHECKCOLLISIONX
                    INY
                    CPY            #10
                    BNE            CHECKCOLLISIONY
                    RTS

CHECKCOLLISIONX     LDA            ALIENSXPOS,Y
                    CMP            SHOTX
                    BEQ            CHECKALIVE
                    INY
                    CPY            #10
                    BNE            CHECKCOLLISIONY
                    RTS

CHECKALIVE          LDA            ALIENSALIVE,Y
                    CMP            #1
                    BEQ            ADDSCORE
                    RTS

ADDSCORE            LDA            #0
                    STA            ALIENSALIVE,Y
                    LDA            SCORE
                    CLC
                    ADC            #1
                    STA            SCORE
                    CMP            #10
                    BEQ            SCORETENDIGIT
                    LDX            SCOREPOSITION
                    CLC
                    ADC            #$30
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    LDX            #0
                    LDY            #0
                    JSR            ERASESHOTPOS
                    LDA            #0
                    STA            SHOTACTIVE
                    LDA            #237
                    STA            NOTE
                    JSR            PLAYSOUND
                    RTS

SCORETENDIGIT       LDA            #$31
                    LDX            SCOREPOSITION
                    DEX
                    STA            $1E00,X
                    LDA            #$30
                    INX
                    STA            $1E00,X
                    LDA            SCOREFIRST
                    CLC
                    ADC            #1
                    STA            SCOREFIRST
                    LDA            SCORE
                    SEC
                    SBC            #10
                    STA            SCORE
                    LDA            #1
                    STA            GAMEOVER
                    RTS


;DELAY SO SHOT ISNT TOO FAST
DELAY               LDX            #$20
DELAY_OUTER         LDY            #$FF
DELAY_INNER         DEY
                    BNE            DELAY_INNER
                    DEX
                    BNE            DELAY_OUTER
                    LDA            COUNTER
                    CLC
                    ADC            #1
                    STA            COUNTER
                    SED
                    CLC
                    LDA            MOVECOUNTER
                    ADC            $1
                    STA            MOVECOUNTER
                    CLD
                    LDA            ALIENSHOTCOUNTER
                    CLC
                    ADC            #1
                    STA            ALIENSHOTCOUNTER
                    LDA            SHOOTINGALIEN
                    CLC
                    ADC            #1
                    STA            SHOOTINGALIEN
                    CMP            #10
                    BEQ            RESETSHOOTING
                    RTS

END                 JMP            RESETVAL

RESETSHOOTING       LDA            #0
                    STA            SHOOTINGALIEN
                    RTS

MOVEALIENS          LDA            GAMEOVER
                    CMP            #1
                    BEQ            END
                    LDY            #0
                    JSR            CHECKBOUNDARIES

                    LDY            #0
MOVEALIEN_LOOP      LDA            ALIENSALIVE,Y
                    BEQ            NEXT_ALIEN
                    JSR            EREASEALIEN
                    LDA            MOVEDIRALIEN
                    BEQ            MOVE_RIGHT
                                             ;MOVE LEFT
                    LDA            ALIENSXPOS,Y
                    SEC
                    SBC            #1
                    STA            ALIENSXPOS,Y
                    JMP            DRAW_ALIEN

MOVE_RIGHT          LDA            ALIENSXPOS,Y
                    CLC
                    ADC            #1
                    STA            ALIENSXPOS,Y

DRAW_ALIEN          JSR            CALCMOVEALIEN

NEXT_ALIEN          INY
                    CPY            #10
                    BNE            MOVEALIEN_LOOP
                    JMP            GAMELOGIC


CHECKBOUNDARIES     LDX            #0
CHECK_LOOP          LDA            ALIENSALIVE,X
                    BEQ            NEXT_CHECK

                    LDA            ALIENSXPOS,X
                    CMP            #21
                    BEQ            PREPARE_CHANGE
                    CMP            #0
                    BEQ            PREPARE_CHANGE

NEXT_CHECK          INX
                    CPX            #10
                    BNE            CHECK_LOOP
                    RTS

;DELETE ALL ALIENS BEFORE MOVING
PREPARE_CHANGE      LDX            #0
ERASE_ALL_LOOP      LDA            ALIENSALIVE,X
                    BEQ            NEXT_ERASE

                    TXA                      ;COPY X TO A
                    PHA                      ;SAVE A ON STACK
                    TYA
                    PHA

                    TXA
                    TAY
                    JSR            EREASEALIEN

                    PLA
                    TAY
                    PLA
                    TAX

NEXT_ERASE          INX
                    CPX            #10
                    BNE            ERASE_ALL_LOOP
                    JMP            CHANGE_ALL


CHANGE_ALL          LDA            MOVEDIRALIEN
                    EOR            #1
                    STA            MOVEDIRALIEN


                    LDX            #0
DOWN_LOOP           LDA            ALIENSALIVE,X
                    BEQ            NEXT_DOWN

                    LDA            ALIENSYPOS,X
                    CLC
                    ADC            #1
                    STA            ALIENSYPOS,X

NEXT_DOWN           INX
                    CPX            #10
                    BNE            DOWN_LOOP
                    RTS
CALCMOVEALIEN       LDA            ALIENSYPOS,Y
                    CMP            #11
                    BEQ            ALIENADDY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ASL
                    CLC
                    ADC            ALIENSXPOS,Y
                    TAX

                    LDA            ALIENSALIVE,Y
                    CMP            #1
                    BEQ            DRAWALIEN
                    RTS

ALIENADDY           LDA            ALIENSYPOS,Y
                    CLC
                    ADC            #1
                    STA            ALIENSYPOS,Y
                    JMP            CALCMOVEALIEN


EREASEALIEN         LDA            ALIENSYPOS,Y
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ASL
                    CLC
                    ADC            ALIENSXPOS,Y
                    TAX
                    LDA            ALIENSYPOS,Y
                    CMP            #11
                    BCC            EREASEUPALIEN
                    JMP            EREASEDOWNALIEN
                    RTS

DRAWALIEN           LDA            ALIENSYPOS,Y
                    CMP            #21
                    BCC            CONTINUEDRAWING
                    LDA            #1
                    STA            GAMEOVER

CONTINUEDRAWING     CMP            #11
                    BCC            DRAWUPALIEN
                    JMP            DRAWDOWNALIEN

DRAWUPALIEN         LDA            #$24
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    RTS

DRAWDOWNALIEN       LDA            #$24
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

EREASEUPALIEN       LDA            #$20
                    STA            $1E00,X
                    RTS

EREASEDOWNALIEN     LDA            #$20
                    STA            $1F00,X
                    RTS

;ALIENSHOOT

ALIENSHOOT          LDA            ALIENSHOTACTIVE
                    BNE            ALIENSSHOTEND
                    LDA            #135
                    STA            NOTE
                    JSR            PLAYSOUND
                    LDA            #233
                    STA            NOTE
                    JSR            PLAYSOUND

                    LDY            SHOOTINGALIEN
FINDALIVEALIEN      LDA            ALIENSALIVE,Y
                    CMP            #1
                    BEQ            FOUNDALIVEALIEN
                    INY
                    CPY            #10
                    BNE            FINDALIVEALIEN
                    JMP            ALIENSSHOTEND

FOUNDALIVEALIEN     LDA            #1
                    STA            ALIENSHOTACTIVE
                    LDA            ALIENSXPOS,Y
                    STA            ALIENSHOTX
                    LDA            ALIENSYPOS,Y
                    CLC
                    ADC            #1
                    STA            ALIENSHOTY
                    JSR            DRAWALIENSHOT
ALIENSSHOTEND       JMP            GAMELOGIC

JUMPRESET           JMP            RESETALIENSHOT

DRAWALIENSHOT       LDA            ALIENSHOTACTIVE
                    BEQ            ENDDRAWALIENSHOT
                    LDA            ALIENSHOTY
                    CMP            #22
                    BCS            JUMPRESET
                    CLC
                    ADC            #1
                    STA            ALIENSHOTY
                    LDA            ALIENSHOTY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSHOTY
                    ADC            ALIENSHOTY
                    ADC            ALIENSHOTY
                    ASL
                    CLC
                    ADC            ALIENSHOTX
                    TAX
                    LDA            ALIENSHOTY
                    CMP            #12
                    BCC            DRAWUPHALFALIEN
                    JMP            DRAWDOWNHALFALIEN

ENDDRAWALIENSHOT    JMP            GAMELOGIC

MOVEALIENSHOTUP     LDA            ALIENSHOTY
                    CMP            #23
                    BCS            JUMPRESET
                    JSR            CHECKALIENSHIPCOLLISION
                    JSR            ERASEALIENSHOTPOS
                    JSR            DRAWALIENSHOT
                    RTS

CHECKALIENSHIPCOLLISION
                    LDA            ALIENSHOTY
                    CMP            SHIPY
                    BCC            NOCOLLISIONSHIP
                    LDA            ALIENSHOTX
                    CMP            SHIPX
                    BNE            NOCOLLISIONSHIP
                    LDA            HP
                    SEC
                    SBC            #1
                    STA            HP
                    LDX            HPPOSITION
                    LDA            HP
                    CLC
                    ADC            #$30      ; CONVERT TO ASCII DIGIT
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    JSR            RESETALIENSHOT
                    LDA            HP
                    BEQ            SETGAMEOVER
                    LDA            #231
                    STA            NOTE
                    JSR            PLAYSOUND
                    LDA            #175
                    STA            NOTE
                    JSR            PLAYSOUND

NOCOLLISIONSHIP     RTS

DRAWUPHALFALIEN     CPX            255
                    BCC            BEENDENALIEN
                    LDA            #$21
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    LDY            #0
                    JSR            PRINTALIENSAFH
                    RTS

DRAWDOWNHALFALIEN   CPX            242
                    BCC            BEENDENALIEN
                    LDA            #$21
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    LDY            #0
                    JSR            PRINTALIENSAFH
                    RTS

SETGAMEOVER         LDA            #1
                    STA            GAMEOVER
                    RTS

ENDALIENRESET       JMP            RESETSHOT


ERASEALIENSHOTPOS   LDA            ALIENSHOTY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSHOTY
                    ADC            ALIENSHOTY
                    ADC            ALIENSHOTY
                    ASL
                    CLC
                    ADC            ALIENSHOTX
                    TAX
                    LDA            ALIENSHOTY
                    CMP            #12
                    BCC            EREASEALIENUPHALF
                    JMP            EREASEALIENDOWNHALF

BEENDENALIEN        RTS

EREASEALIENUPHALF   CPX            255
                    BCC            BEENDENALIEN
                    LDA            #$20
                    STA            $1E00,X
                    RTS

EREASEALIENDOWNHALF CPX            242
                    BCC            BEENDENALIEN
                    LDA            #$20
                    STA            $1F00,X
                    JSR            PRINTSHIPAFH
                    RTS

RESETALIENSHOT      JSR            ERASEALIENSHOTPOS
                    LDA            #0
                    STA            ALIENSHOTACTIVE
                    RTS

PRINTSHIPAFH        LDA            SHIPY
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            SHIPY
                    ADC            SHIPY
                    ADC            SHIPY
                    ASL
                    CLC
                    ADC            SHIPX
                    TAX
                    LDA            #$2A
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

PRINTALIENSAFH      LDA            ALIENSYPOS,Y
                    ASL
                    ASL
                    ASL
                    CLC
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ADC            ALIENSYPOS,Y
                    ASL
                    CLC
                    ADC            ALIENSXPOS,Y
                    TAX
                    JSR            PRINTIFALIVE
                    INY
                    CPY            #10
                    BEQ            JUSTRTS
                    JMP            PRINTALIENSAFH

PRINTIFALIVE        LDA            ALIENSALIVE,Y
                    BNE            ALIVEPRINT
                    RTS

ALIVEPRINT          LDA            ALIENSYPOS,Y
                    CMP            #11
                    BCC            DRAWALIVEUP
                    JMP            DRAWALIVEDOWN

DRAWALIVEUP         LDA            #$24
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    RTS

DRAWALIVEDOWN       LDA            #$24
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9700,X
                    RTS

JUSTRTS             RTS


GOTTAWIN            JMP            RESTWIN

;GAMEOVER SCREEN
RESETVAL            LDX            #0
                    LDY            #0
                    LDA            #1
                    STA            GAMEOVER
                    LDA            SCOREFIRST
                    CMP            #1
                    BEQ            GOTTAWIN

CLEAREND            LDA            #$20
                    STA            $1E00,X
                    LDA            #$20
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    BNE            CLEAREND
                    LDA            #BGCOLOR
                    STA            $900F
                    LDX            #$00

PRINTGAMEOVER       LDA            GAMEOVERTEXT,X
                    CMP            #0
                    BEQ            GAMEOVERSCORE
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTGAMEOVER

GAMEOVERSCORE       LDA            STATUSSCORE,Y
                    CMP            #0
                    BEQ            GAMEOVERSCOREVAL
                    STA            $1E2C,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            GAMEOVERSCORE

GAMEOVERSCOREVAL    INY
                    LDA            SCOREFIRST
                    CLC
                    ADC            #$30
                    STA            $1E2C,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    LDA            SCORE
                    CLC
                    ADC            #$30
                    STA            $1E2C,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y

RESETRES            LDX            #0
                    LDY            #0

BETTERLUCKTEXT      LDA            LUCKTEXT,Y 
                    CMP            #0
                    BEQ            PLAYLOSING
                    STA            $1F60,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            BETTERLUCKTEXT

SETXZERO            LDX            #0
                    JMP            PLAYLOSING

PLAYLOSING          LDA            LOSE_NOTESUP,X
                    CMP            #0
                    BEQ            ENDPLAYLOSE
                    LDA            LOSE_NOTESUP,X
                    CMP            #1
                    BEQ            LOOSEPAUSE
                    LDA            #15
                    STA            $900E
                    LDA            LOSE_NOTESUP,X
                    STA            $900B
                    LDA            LOSE_NOTESDOWN,X
                    STA            $900C
                    TXA                      ;COPY X TO A
                    PHA
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    PLA
                    TAX
                    INX
                    JMP            PLAYLOSING

LOOSEPAUSE          TXA
                    PHA
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    PLA
                    TAX
                    INX
                    JMP            PLAYLOSING

ENDPLAYLOSE         LDA            #0        ; TURN SOUND OFF
                    STA            $900C
                    STA            $900D
                    STA            $900B
                    JMP            AWAITEND

AWAITEND            JSR            $FFE4
                    BEQ            AWAITEND

ENDEND              RTS

;WINNING SCREEN
RESTWIN             LDX            #0
                    LDY            #0
                    LDA            #1
                    STA            GAMEOVER
CLEARWIN            LDA            #$20
                    STA            $1E00,X
                    LDA            #$20
                    STA            $1F00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    BNE            CLEARWIN
                    LDA            #BGCOLOR
                    STA            $900F
                    LDX            #$00

PRINTCONGRATS       LDA            CONGRATS,X
                    CMP            #0
                    BEQ            PRINTYOUWON
                    STA            $1E00,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTCONGRATS

PRINTYOUWON         LDA            YOUWONTEXT,Y
                    CMP            #0
                    BEQ            RESETXY
                    STA            $1E2C,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            PRINTYOUWON

RESETXY             LDX            #0
                    LDY            #0

WINSCORE            LDA            STATUSSCORE,Y
                    CMP            #0
                    BEQ            WINSCOREVAL
                    STA            $1EC6,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    JMP            WINSCORE

WINSCOREVAL         INY
                    LDA            SCOREFIRST
                    CLC
                    ADC            #$30
                    STA            $1EC6,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y
                    INY
                    LDA            SCORE
                    CLC
                    ADC            #$30
                    STA            $1EC6,Y
                    LDA            #FONTCOLOR
                    STA            $9600,Y

PRINTTHANKS         LDA            THANKSTEXT,X
                    CMP            #0
                    BEQ            RESETX
                    STA            $1F60,X
                    LDA            #FONTCOLOR
                    STA            $9600,X
                    INX
                    JMP            PRINTTHANKS

RESETX              LDX            #0
                    LDY            #0
                    JMP            PLAYWINNIG

PLAYWINNIG          LDA            WON_NOTES,X
                    CMP            #0
                    BEQ            ENDPLAYWIN
                    LDA            WON_NOTES,X
                    CMP            #1
                    BEQ            WINPAUSE
                    LDA            #15
                    STA            $900E
                    LDA            WON_NOTES,X
                    STA            $900C
                    TXA                      ;COPY X TO A
                    PHA
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    PLA
                    TAX
                    INX
                    JMP            PLAYWINNIG

WINPAUSE            TXA
                    PHA
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    JSR            DELAY
                    PLA
                    TAX
                    INX
                    JMP            PLAYWINNIG

ENDPLAYWIN          LDA            #0        ; TURN SOUND OFF
                    STA            $900C
                    STA            $900D
                    JMP            WINWAIT

WINWAIT             JSR            $FFE4
                    BEQ            WINWAIT

WINEND              RTS
;LABELS
SCORE               BYTE           0
SCOREFIRST          BYTE           0
LEVEL               BYTE           1
HP                  BYTE           3
ALIENSALIVE         BYTE           1,1,1,1,1,1,1,1,1,1
ALIENSXPOS          BYTE           3,7,11,15,19,3,7,11,15,19,0
ALIENSYPOS          BYTE           3,3,3,3,3,5,5,5,5,5,0
SHIPX               BYTE           11
SHIPY               BYTE           22
SHOTX               BYTE           0
SHOTY               BYTE           0
SHOTACTIVE          BYTE           0
SCOREPOSITION       BYTE           0
MOVEDIRALIEN        BYTE           0 ;MOVE DIRECTION FOR ALIENS 0 is right 1 is left
COUNTER             BYTE           0 ;TIMER TO MOVE ALIENS
GAMEOVER            BYTE           0
ALIENSHOTACTIVE     BYTE           0
ALIENSHOTX          BYTE           0
ALIENSHOTY          BYTE           0
ALIENSHOTCOUNTER    BYTE           0
HPPOSITION          BYTE           0
SHOOTINGALIEN       BYTE           0
NOTE                BYTE           0
WON_NOTES           BYTE           209,215,219,215,219,223,225,1,215,207,1,209,215,219,215,219,223,225,1,215,1,209,215,219,215,219,223,225,1,215,207,1,235,232,231,228,1,231,225,1,240,1,0
;LOSE_NOTES          BYTE           196, 1, 165, 1, 110, 1, 175, 1, 131, 1, 147, 1, 123, 1, 0
LOSE_NOTESUP        BYTE           225, 1, 1, 215, 1, 207, 1, 219, 1, 223, 1, 219, 1, 217, 1, 221, 1, 217, 1, 215, 1, 1, 1, 0
LOSE_NOTESDOWN      BYTE           207, 1, 1, 195, 1, 175, 1, 209, 1, 1, 1, 1, 1, 1, 209, 1, 1, 1, 1, 1, 1, 207,201, 207, 1, 1, 1, 1, 0
;LOSE_NOTEBASS       BYTE           215, 1, 1, 207, 1, 195,1, 209, 1, 1, 1, 1, 1, 1, 199, 1, 1, 1, 1, 1, 1, 195, 1, 1, 1, 1, 1, 1, 0
JOYSTATUS           BYTE           0
MOVECOUNTER         BYTE           0


;TEXT
TITLE               TEXT           'SPACE INVADERS'
                    BYTE           0

AUTHOR              TEXT           'BY ARNOLD STRECK'
                    BYTE           0

PRESSA              TEXT           'PRESS A TO MOVE LEFT'
                    BYTE           0

PRESSD              TEXT           'PRESS D TO MOVE RIGHT'
                    BYTE           0

PRESSSP             TEXT           'PRESS SPACE TO SHOOT'
                    BYTE           0

PRESSK              TEXT           'PRESS ANY KEY...'
                    BYTE           0

STATUSSCORE         TEXT           'SCORE:'
                    BYTE           0

STATUSLEVEL         TEXT           'LEVEL:'
                    BYTE           0

STATUSHP            TEXT           'HP:'
                    BYTE           0

GAMEOVERTEXT        TEXT           'GAME OVER'
                    BYTE           0

LUCKTEXT            TEXT           'BETTER LUCK NEXT TIME!'
                    BYTE           0

CONGRATS            TEXT           'CONGRATULATIONS'
                    BYTE           0

YOUWONTEXT          TEXT           'YOU WON!!!!!!!!'
                    BYTE           0

THANKSTEXT          TEXT           'THANK YOU FOR PLAYING'
                    BYTE           0

;SPRITES

ALIENSPRITE         BYTE           %00100100
                    BYTE           %00011000
                    BYTE           %00111100
                    BYTE           %01011010
                    BYTE           %11111111
                    BYTE           %10111101
                    BYTE           %10100101
                    BYTE           %00011000

SHIPSPRITE          BYTE           %00011000
                    BYTE           %00111100
                    BYTE           %00111100
                    BYTE           %01111110
                    BYTE           %00111100
                    BYTE           %00111100
                    BYTE           %01011010
                    BYTE           %01011010

SHOTSPRITE          BYTE           %00111100
                    BYTE           %01111110
                    BYTE           %01111110
                    BYTE           %01111110
                    BYTE           %00111100
                    BYTE           %00011000
                    BYTE           %00011000
                    BYTE           %00011000