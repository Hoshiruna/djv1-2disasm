; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (Japan).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $009", ROMX[$4000], BANK[$9]

INCLUDE "mono.asm"

; BEGIN MODULE ui_map_refs.asm
; Original zero-based UI resource index.
UiMapRefs:
    dw UiMapCopyrightNotice
    dw UiMapTitle
    dw UiMapSaveSelection
    dw UiMapGameHud
    dw UiMapDeveloperLogo
    dw UiMapBlackjackTable
    dw UiMapBlankTextPanel
; END MODULE ui_map_refs.asm
; BEGIN MODULE ui_maps.asm
; Bank-nine UI maps: $17 header followed by tile/attribute RLE.

; 20x18 cells, 172 stored bytes.
; Copyright BG map reached by the boot sequence's zero-index fallthrough.
UiMapCopyrightNotice:
UiMap0:
    db MapFormatRlePair, $14, $12, $01, $01, $fe, $15, $60, $61, $62, $63, $64, $65, $66, $67, $68
    db $69, $6a, $6b, $6c, $6d, $6e, $01, $fe, $18, $6f, $70, $71, $72, $73, $74, $75
    db $76, $77, $78, $79, $7a, $7b, $7c, $7d, $7e, $01, $fe, $17, $7f, $80, $81, $82
    db $83, $84, $85, $86, $87, $88, $89, $8a, $8b, $8c, $8d, $8e, $8f, $01, $fe, $16
    db $7f, $80, $81, $82, $83, $84, $90, $91, $92, $93, $94, $95, $96, $01, $fe, $1a
    db $6f, $70, $71, $72, $73, $74, $97, $98, $99, $9a, $8b, $8c, $8d, $8e, $8f, $01
    db $fe, $18, $7f, $80, $81, $82, $83, $9b, $9c, $9d, $9e, $01, $fe, $23, $9f, $a0
    db $a1, $a2, $a3, $a4, $01, $fe, $0b, $a5, $a6, $a7, $a8, $a9, $aa, $ab, $ac, $ad
    db $ae, $01, $fe, $1c, $af, $b0, $b1, $b2, $b3, $b4, $b5, $b6, $b7, $b8, $b9, $ba
    db $01, $fe, $04, $bb, $bc, $bd, $be, $bf, $c0, $c1, $c2, $c3, $c4, $c5, $c6, $c7
    db $c8, $c9, $ca, $cb, $cc, $cd, $01, $00, $ff, $01, $00, $67

; 20x18 cells, 465 stored bytes.
; Title BG map selected after the title graphics load.
UiMapTitle:
UiMap1:
MapTitle:
    INCBIN "../../res/ui/title/title.bin", $0, $4b
jr_009_4122:
    INCBIN "../../res/ui/title/title.bin", $4b, $1e
Call_009_4140:
    INCBIN "../../res/ui/title/title.bin", $69, $5
jr_009_4145:
    INCBIN "../../res/ui/title/title.bin", $6e, $52
jr_009_4197:
    INCBIN "../../res/ui/title/title.bin", $c0, $f
jr_009_41a6:
    INCBIN "../../res/ui/title/title.bin", $cf, $24
jr_009_41ca:
    INCBIN "../../res/ui/title/title.bin", $f3, $de

; 20x18 cells, 374 stored bytes.
; Save-selection background; native code adds the slots and cursor.
UiMapSaveSelection:
UiMap2:
    db MapFormatRlePair, $14, $12, $3b, $00, $01, $02, $03, $04, $8f, $8f, $8b, $8c, $8d, $8e, $8f
    db $8f, $47, $48, $49, $3b, $8f, $03, $10, $11, $12, $13, $14, $3b, $8f, $05, $46
    db $56, $57, $58, $59, $7a, $7b, $ad, $8f, $20, $21, $22, $23, $24, $2a, $3b, $8f
    db $02, $52, $62, $63, $66, $67, $68, $69, $4c, $4d, $4e, $8f, $05, $06, $07, $08
    db $09, $3a, $8f, $3e, $40, $41, $72, $73, $76, $77, $78
jr_009_42f3:
    db $79, $5c, $5d, $5e, $8f, $15, $16, $17, $18, $19, $0f, $2c, $2d, $50, $51, $44
    db $45, $64, $65, $4a, $4b, $4f, $5f, $3b, $8f, $02, $0a, $0b, $0c, $0d, $0e, $3c
    db $3d, $60, $61
jr_009_4316:
    db $54, $55, $74, $75, $5a, $5b, $98, $99, $9a, $9b, $8b, $1a, $1b, $1c, $1d, $1e
    db $2e, $2f, $70, $71, $8f, $7c, $7d, $6a, $6b, $9c, $9d, $9e, $9f, $ae, $1f, $30
    db $31, $32, $33, $34, $3f, $42, $43, $53, $8d, $7e, $ac, $7e, $a8, $a9, $a7, $aa
    db $ab, $8d, $2b, $25, $26, $27, $28, $29, $3f, $3f, $6c, $6d, $6e, $6f, $7d, $7c
    db $8e, $80, $80, $af, $84, $88, $2b, $35, $36, $37, $38, $39, $3f, $3f, $6c, $6d
    db $6e, $6f
jr_009_4368:
    db $ac, $7e, $8a, $80, $80, $7f, $85, $89, $3b, $7f, $9f, $3b, $01, $02, $3b
jr_009_4377:
    db $02, $09, $3b, $05, $02, $3b, $02, $03, $3b, $01, $02, $3b, $02, $07, $3b, $05
    db $02, $04, $04, $03, $05, $05, $02, $3b, $01, $02, $02, $02, $03, $3b, $02, $02
    db $03, $05, $03, $3b
jr_009_439b:
    db $04, $02, $00, $00, $03, $03, $3b, $02, $05, $03, $02, $3b, $03, $02, $04, $00
    db $00, $04, $04, $03, $00, $03, $03, $3b, $02, $05, $00, $03, $03, $3b, $04, $02
    db $00, $03, $00, $00, $3b, $03
Jump_009_43c1:
    db $02, $3b, $02, $02, $3b, $05, $03, $3b, $00, $02, $04, $04, $05, $03, $03, $00
    db $3b, $03, $05, $02, $00, $3b, $04, $03, $3b, $00, $03, $3b, $02, $02, $00, $03
    db $03, $00, $00, $03, $03, $02, $00, $3b, $04, $02, $00, $02, $3b, $00, $02, $3b
    db $02, $02, $22, $03, $03, $02, $00, $03, $02, $02, $3b, $00, $04, $3b, $02, $06
    db $22, $02, $02, $22, $00, $02, $02, $42, $02, $3b, $00, $02, $3b, $02, $02, $3b
    db $42, $03, $02, $62, $02, $42, $62, $00, $02, $02, $3b, $07, $9f

; 20x32 cells, 233 stored bytes.
; Shared gameplay HUD map with 20 columns and 32 stored rows.
UiMapGameHud:
UiMap3:
Resource_JP_009_441e:
    INCBIN "../../res/ui/hud/JP/hud.bin", $0, $4
jr_009_4422:
    INCBIN "../../res/ui/hud/JP/hud.bin", $4, $17
Jump_009_4439:
    INCBIN "../../res/ui/hud/JP/hud.bin", $1b, $8b
Call_009_44c4:
    INCBIN "../../res/ui/hud/JP/hud.bin", $a6, $43

; 20x18 cells, 222 stored bytes.
; Developer-logo BG map with regional content differences.
UiMapDeveloperLogo:
UiMap4:
    db MapFormatRlePair, $14, $12, $3f, $3f, $fe, $66, $19, $05, $04, $03, $02, $01, $00, $00, $01
    db $02, $03, $04, $05, $3f, $fe, $05, $09, $1b, $1c, $06, $fe, $fe, $1d, $1e, $fe
    db $1f, $fe, $fe, $06, $07, $08, $09, $3e, $fe, $fe, $0b, $0a, $20, $21, $22, $23
    db $24, $25, $26, $27, $28, $29, $2a, $2b, $2c, $2d, $0a, $0b, $fe, $fe, $0c, $fe
    db $30, $31, $32, $33, $34, $35, $36, $37, $38, $39, $3a, $3b, $3c, $3d, $fe, $0c
    db $fe, $fe, $0e, $0d, $40, $41, $42, $43, $44, $45, $46, $47, $48, $49, $4a
jr_009_4566:
    db $4b, $4c, $4d, $0d, $0e, $3f, $fe, $02, $18, $4f, $1a, $3f, $fe, $04, $2e, $2f
    db $fe, $fe, $15, $16, $17, $18, $3f, $fe, $05, $14, $13, $12, $11, $10, $0f, $0f
    db $10, $11, $12, $13
jr_009_458a:
    db $14, $3f, $fe, $56, $50, $51, $52, $53, $54, $55, $56, $57, $58, $59, $5a, $5b
    db $5c, $5d, $3f, $fe, $16, $3f, $00, $67, $3f, $20, $03, $3f, $00, $0d
jr_009_45a8:
    db $20, $00
jr_009_45aa:
    db $00, $20, $20, $00, $02, $02, $00, $02, $3f, $00, $08, $20, $20, $3f, $00, $04
    db $01, $3f, $02, $02, $3f
jr_009_45bf:
    db $00, $08, $20, $3f, $00, $06, $02, $02, $01, $3f, $00, $08, $20, $20
jr_009_45cd:
    db $3f, $00, $05, $02, $02, $03, $3f, $00, $09, $20, $3f, $00, $06, $02, $02, $3f
    db $00, $0b, $3f, $20, $03, $3f, $00, $83

; 20x18 cells, 30 stored bytes.
; Bare blackjack table map selected through UI map index five.
UiMapBlackjackTable:
UiMap5:
jr_009_45e5:
    db MapFormatRlePair, $14, $12, $00, $00, $7f, $07, $e9, $9a, $f8, $7f, $ef, $92, $9d, $93, $00
    db $7f, $cb, $00, $77, $13, $00, $7f, $77, $00, $06, $db, $00, $07, $8b

; 20x18 cells, 16 stored bytes.
; Blank 20x18 text panel, filled with tile $7f and attribute seven.
UiMapBlankTextPanel:
UiMap6:
    db MapFormatRlePair, $14, $12, $00, $00, $7f, $ff, $00, $7f, $67, $00, $07, $ff
Call_009_4610:
    db $00, $07, $67
; END MODULE ui_maps.asm

; BEGIN MODULE ui_gfx_refs.asm
; Original zero-based UI resource index.
UiGfxRefs:
    dw UiGfxSaveScreenLow
    dw UiGfxSaveScreenHigh
    dw UiGfxTitleLow
    dw UiGfxTitleHigh
    dw UiGfxDeveloperLogoLow
    dw UiGfxBootTextHigh
    dw UiGfxBlackjackCardsLow
    dw UiGfxBlackjackCardsHigh
    dw UiGfxAuxLow
    dw UiGfxAuxHigh
; END MODULE ui_gfx_refs.asm
INCLUDE "ui_gfx.asm"
; BEGIN MODULE mono_res.asm
; Non-color hardware message: 20x18 single-plane RLE map and 128 LZ tiles.

MonoMapRef:
    ; Pointer to MonoMap; split bytes retain the interior label.
    db LOW(MonoMap)
jr_009_7563:
    db HIGH(MonoMap)

MonoMap:
    db MapFormatRleSingle, $14, $12, $06, $06, $00, $2b, $4e, $61, $62, $63, $64, $65, $66, $67, $68
    db $69, $6a, $4f, $06, $00, $04
jr_009_757a:
    db $06, $60, $02, $5e, $6b, $6c, $6d, $6e, $6f, $70, $71, $72, $73, $74, $5f, $06
    db $60, $02, $06, $00, $17, $01, $02, $03, $04, $05, $00, $07, $08, $09, $0a, $0b
    db $0c, $0d, $0e, $06, $00, $05, $11, $12, $13, $14, $15, $16, $17, $18, $19, $1a
    db $1b, $1c, $1d, $1e, $06, $00, $16, $0f, $20, $00
jr_009_75b4:
    db $00, $23, $24, $25, $00, $26, $27, $28, $29, $00, $2a, $2b, $2c, $2d
jr_009_75c2:
    db $2e, $2f, $40, $1f, $30, $31, $32, $33, $34, $35, $21, $36, $37, $38, $39, $31
    db $3a, $3b, $3c, $3d, $3e, $3f, $50, $06, $00, $15, $0f, $20, $00
jr_009_75df:
    db $00, $23, $24, $25, $00, $26, $27
jr_009_75e6:
    db $28, $29, $00, $41, $42, $06, $00, $04, $1f, $30, $31, $32, $33, $34, $35, $21
    db $36, $37, $38, $39, $31, $51, $52, $06, $00, $1a, $43, $44, $45, $46, $47, $48
    db $49, $4a, $4b, $4c
jr_009_760a:
    db $4d, $06, $00, $08, $53, $54, $55
jr_009_7611:
    db $56, $57, $58, $59, $5a, $5b, $5c, $5d, $10, $06, $00, $2b

MonoGfxRef:
    dw MonoGfx

MonoGfx:
    db GfxFormatLzSigned + $10, $00, $80
jr_009_7622:
    db $d9, $00, $00, $0f, $0c, $08, $0f, $0f, $0c, $0b, $e0, $e0, $5e, $0c, $09, $7e
    db $7c
jr_009_7633:
    db $ff, $93, $0c, $07, $02, $4a, $00, $fb, $1f, $1f, $0c, $0b, $f0, $f0, $00, $00
    db $08, $ff, $08, $24, $24, $11, $10, $01, $01, $03, $5f, $01, $03, $06, $0e, $0c
    db $0c, $07, $04, $7a, $02, $88, $0c, $09, $4a, $01, $0c, $09, $08, $9c, $00, $0c
    db $0f, $aa, $07, $03, $f7, $03, $00, $01, $aa, $07, $0a, $0a, $8a, $0a, $7b, $80
    db $80, $aa, $09, $40, $40, $47, $47, $d2, $09, $d3, $40, $40, $5e, $01, $aa, $09
    db $01, $bf, $06, $60, $60, $dd, $90, $0a, $10, $60, $60, $04, $9f, $02, $08, $00
    db $bd, $10, $18, $10, $14, $18, $0f, $0f, $68, $02, $02, $fe, $24, $11, $02, $03
    db $11, $01, $f0, $f0, $91, $fb
jr_009_76a9:
    db $11, $11, $18, $10, $20, $20, $21, $20, $c1, $ff, $41, $87, $83, $0e, $0c, $82
    db $02, $82, $fe, $42, $10, $86, $82, $86, $86, $8e, $04, $0c, $f5, $08, $18, $11
    db $11, $31, $12, $10, $10, $30, $10, $7b, $50, $30, $2e, $01, $80, $00, $ff, $ff
    db $70, $09, $e7, $07, $07, $05, $7a
jr_009_76e0:
    db $03, $7a, $02, $02, $02, $82, $b7, $02, $c2, $c2, $8c, $05, $01, $01, $9c, $01
    db $18, $fe, $92, $10, $10, $18, $10, $30, $f0, $60, $a0, $dd, $c0
jr_009_76fd:
    db $60, $09, $02, $06, $0c
jr_009_7702:
    db $6f, $00, $87, $86, $93
jr_009_7707:
    db $81, $83, $ce, $00, $ce, $00, $03, $bb, $00, $8e, $00, $06, $fd, $06, $4b, $10
    db $18, $10, $b0, $60, $c0, $e0, $73, $40, $80, $ea, $01, $ea, $01, $43, $43, $44
    db $da, $10, $fb, $43, $43, $d0, $15, $c0, $c0, $e0, $60, $50, $97, $50, $80, $80
    db $68, $00, $02
jr_009_773a:
    db $7e, $07, $fe, $07, $00, $63, $00, $85, $0a, $20, $61, $10, $aa, $00, $f8, $f8
    db $fe, $19, $5e, $74, $05, $0c, $04, $98, $08, $ee, $0b, $80, $3c, $20, $42, $aa
    db $07, $09, $4a, $20, $9e, $09, $ea, $01, $f2, $0b, $02, $f3, $18, $66, $78, $03
    db $3f, $3f, $f2, $0b, $2e, $0b, $fc, $fc, $b2, $0a, $bc, $bd, $13, $aa, $02, $20
    db $20, $fe, $fe, $b6, $21, $22, $9d, $22, $aa, $07, $3f, $3f, $22, $cc, $20, $54
    db $09, $10, $f7, $10, $17, $17, $aa, $09, $fe, $7e, $b4, $d8, $5e, $40, $0b, $ff
    db $ff
jr_009_779b:
    db $fe, $fe, $92, $13
jr_009_779f:
    db $30, $99, $10, $77, $e0, $60, $c0
jr_009_77a6:
    db $cf, $00, $30, $20, $3f, $4f, $08, $ed, $01, $fd, $00, $e1, $e1, $22, $13, $0f
    db $0f, $09, $fd, $06, $3d, $21, $08, $08, $0c, $08, $04, $04, $ef, $be, $7c, $da
    db $e2, $fc, $21, $08, $08, $2a, $7f, $2a
jr_009_77ce:
    db $69, $29, $49, $48, $c8, $88, $9c, $01, $3f, $80, $80, $0c, $08, $0f, $07, $3a
    db $27, $92, $10, $c7, $18, $68, $68, $4a, $33, $9c, $01, $7a, $03, $0c, $04, $fb
    db $08, $0c, $c6, $11, $21, $21, $20, $20, $23, $fb, $23, $20, $84, $32, $60, $20
    db $a0, $60, $c0
jr_009_7801:
    db $fe, $9f, $10, $fe, $fe, $02, $02, $06, $02, $06, $de, $28, $20, $58, $38, $f0
    db $e0, $be, $11, $e3, $e3
jr_009_7816:
    db $cf, $00, $00, $07, $07, $fe, $03, $bc, $21, $fe, $fe, $ff, $04, $04, $ff, $ff
    db $04, $04, $9c, $94, $f3, $08, $08, $ca
jr_009_782e:
    db $23, $ca, $23, $62, $42, $42, $42, $f6, $da, $21, $10, $10, $d0, $33, $10, $10
    db $70, $70, $ff, $32, $22, $2a, $6a, $68, $48, $c0, $40, $ff, $e0, $40
jr_009_784c:
    db $40, $60, $68, $30, $3c, $1c, $df, $02, $02, $1e, $0e, $12, $f4, $30, $1e, $0e
    db $3f, $04, $06, $0e, $04, $1c, $18, $20, $0f, $b0, $0c, $1e, $aa, $08, $7f, $3f
    db $d8, $ec, $40, $09, $96, $31, $aa, $07, $bf, $10, $10, $fe, $fe
jr_009_7879:
    db $10, $10, $22, $48, $7f, $f0, $da, $11, $04, $49, $cc, $2b, $79, $4f, $07, $07
    db $7b, $79, $2c
jr_009_788c:
    db $14
jr_009_788d:
    db $09, $2e, $0b, $fe, $fe, $5a, $2b, $01, $ba, $40, $7e, $2b, $0f, $04, $04, $c4
    db $c4, $1a, $2d, $b8, $02, $97, $30, $c6, $11, $ef, $20, $30, $40, $60, $7a, $41
    db $c0, $40, $60, $ff, $20, $30, $10, $18, $08, $04, $0c, $02, $8d, $06, $7a, $45
    db $0c
jr_009_78be:
    db $0c, $f4, $31, $ae, $11, $2c, $0b, $19, $ff, $11, $15, $35, $34, $24, $60, $20
    db $70, $ff, $20, $20, $30, $34, $18, $1e, $0e, $0c, $df, $04, $0c, $0c, $14, $14
    db $75, $15, $05, $05, $ef
jr_009_78e3:
    db $fe, $fe, $92, $92, $4c, $41, $50
jr_009_78ea:
    db $50, $30, $9f, $20, $58, $58, $86, $86
jr_009_78f2:
    db $5a, $43
jr_009_78f4:
    db $5a, $43, $c4, $df, $84, $84, $84, $e2, $e2, $cc, $21, $e2, $e2, $3f, $23, $22
    db $22, $23, $21, $21, $2e, $07, $28, $25, $78, $6c, $21, $7a, $01, $98, $30, $06
    db $07, $02, $03, $17, $2c, $ff
jr_009_791a:
    db $c0, $c0, $40, $40, $78, $70, $5c, $4c, $c6, $d0
jr_009_7924:
    db $15, $40, $40, $ba, $40, $1d, $00
Call_009_792b:
    db $34, $11, $20, $20, $bf, $10
jr_009_7931:
    db $10, $0f, $0f, $04, $04, $5d, $50, $84, $ef, $c4, $c4, $44, $44, $29
jr_009_793f:
    db $10, $02, $81, $81, $ac, $7e, $11, $d2, $53, $82, $82, $ce, $01, $a0, $f4, $42
    db $18, $bf, $10, $0c, $08, $06, $04, $03, $8f, $00, $05, $fe, $e4, $42, $18, $08
    db $30, $10, $60, $20, $c0, $86, $5d, $20, $7e, $7e, $7a, $4f, $aa, $10, $16, $66
    db $10, $23
jr_009_7971:
    db $16, $b3, $0e, $05, $bd, $00, $bf, $05, $1f, $1f, $18, $11, $90, $1f, $90, $d0
    db $90, $50, $d0, $10, $23, $1a, $2d, $75, $17, $fa, $04, $53, $1e, $09, $50, $33
    db $12, $21, $33, $73, $31, $21, $46, $43, $97, $10, $35, $31, $0c, $8e, $7f, $02
    db $94, $33, $00, $76, $33, $38, $25, $94, $65, $e6, $05, $d0, $15, $16, $67, $29
    db $10, $bf, $04, $be, $bf, $00, $01, $05, $03, $16, $0e, $44, $61, $df, $0f, $5f
    db $50, $d0, $d0, $0a, $10, $18, $11, $4e, $01, $5e, $01, $ce, $26, $13, $03, $01
    db $f9, $45, $60, $70, $35, $84, $0d, $ef
jr_009_79d9:
    db $fd, $99, $69, $f1, $da, $00, $61, $61, $40, $f7, $7f, $ff, $c0
jr_009_79e6:
    db $3c, $26, $84
jr_009_79e9:
    db $86, $86, $82, $7f, $83, $c2, $c1, $43, $41, $61, $60, $7f, $30, $f2, $60, $00
    db $18, $99, $10, $eb, $40, $e0, $20, $00, $e0, $fc, $8e, $31, $94, $63, $c0, $80
    db $61, $c0, $6d, $73, $1b, $3f, $1e, $a2, $65, $c0, $40, $35, $70, $cf, $0a, $57
    db $7f, $00, $69, $7f, $7b, $7f, $8d, $7f, $9f, $7f, $b1, $7f, $c3, $7f, $d5, $7f
    db $e7, $7f, $00, $f9, $73
; END MODULE mono_res.asm

Bank9Pad:
    ds $0097, $00
Call_009_7ac5:
    ds $013c, $00
Jump_009_7c01:
    ds $0082, $00
Jump_009_7c83:
    ds $01ba, $00
Jump_009_7e3d:
    ds $00d5, $00
Call_009_7f12:
    ds $00ee, $00

; End of bank 9.
