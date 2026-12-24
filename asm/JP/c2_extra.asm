; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (Japan).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $029", ROMX[$4000], BANK[$29]

INCLUDE "c2_patch_data.asm"
; BEGIN MODULE map_step_data.asm

MapStepPtrs:
    dw MapStep0
    dw MapStep1
    dw MapStep2
    dw MapStep3
    dw MapStep4
    dw MapStep5
    dw MapStep6
    dw MapStep7
    dw MapStep8
    dw MapStep9
    dw MapStep10
    dw MapStep11
    dw MapStep12

MapStep0:
    db $2f, $01, $07, $08, $0b, $12, $28, $09, $2a, $18, $2a, $0f, $08, $1f, $08, $28
    db $28

MapStep1:
jr_029_5bb1:
    db $2f, $02, $07, $17, $08, $2a, $0b, $27, $12, $2a, $28, $37, $09, $2a, $2a, $19
    db $18, $2a, $2a, $0f, $0f, $08, $08, $1f, $4e, $08, $08, $29, $80, $08, $0c

MapStep2:
    db $2f, $03, $07, $08, $17, $50, $0b, $2a, $0c
jr_029_5bd9:
    db $14, $27, $60, $08, $2a, $0c, $0a, $37, $56, $2a, $2a, $0d, $1a, $19, $66, $2a
    db $2a, $0d, $0f
jr_029_5bec:
    db $0f
jr_029_5bed:
    db $70, $08, $08, $0d, $1f, $4e, $7a
jr_029_5bf4:
    db $08, $08, $0d, $29, $80, $81, $08, $0c, $0e

MapStep3:
    db $2f, $04, $07, $36, $08, $50, $51, $0b, $0b, $0c, $0c, $13, $14, $60, $61, $08
    db $08, $0c, $0c, $0b, $0a, $56, $57, $2a, $2a, $0d, $0d, $1b, $1a, $66, $67, $2a
    db $2a, $0d, $0d, $0f, $0f, $70, $71, $08, $08, $0d, $0d, $1f, $4e, $7a, $7b, $08
    db $08, $0d, $0d, $29, $80, $81, $82, $08, $0c, $0e, $0c

MapStep4:
    db $2f, $05, $07, $32, $36, $50, $51, $52, $2a, $0b, $0c, $0c, $0c, $16, $13, $60
    db $61, $62, $0a, $08, $0c, $0c, $0c, $0d, $0b, $56, $57, $58, $0a, $2a, $0d, $0d
    db $0d, $1d, $1b, $66, $67, $68, $0a, $2a, $0d, $0d, $0d, $0f, $0f, $70, $71, $72
    db $08, $08, $0d, $0d, $0d, $1f, $1f, $7a, $7b, $7c, $08, $08, $0d, $0d, $0d, $29
    db $80, $81, $82, $83, $08, $0c, $0e, $0c, $0c

MapStep5:
    db $2f, $06, $07, $32, $32, $50, $51, $52, $53, $0a, $2a, $0c, $0c, $0c, $0c, $15
    db $16, $60, $61, $62, $63, $0a, $0a, $0c, $0c, $0c, $0c, $0c, $0d, $56, $57, $58
    db $59, $0a, $0a, $0d, $0d, $0d, $0d, $1c, $1d, $66, $67, $68, $69, $0a, $0a, $0d
    db $0d, $0d, $0d, $0f, $0f, $70, $71, $72, $73, $08, $08, $0d, $0d, $0d, $0d, $1f
    db $4e, $7a, $7b, $7c, $7d, $08, $08, $0d, $0d, $0d, $0d, $29, $80, $81, $82, $83
    db $84, $08, $0c, $0e, $0c, $0c, $0c

MapStep6:
    db $2f, $07, $07, $34, $32, $50, $51, $52, $53, $54, $0b, $0a, $0c, $0c, $0c, $0c
    db $0c, $14, $15, $60, $61, $62, $63, $64, $08, $0a, $0c, $0c, $0c, $0c, $0c, $0b
    db $0c, $56, $57, $58, $59, $5a, $0a, $0a, $0d, $0d, $0d, $0d, $0d, $1b, $1c, $66
    db $67, $68, $69, $6a, $0a, $0a, $0d, $0d, $0d, $0d, $0d, $0f, $0f, $70, $71, $72
    db $73, $74, $08, $08, $0d, $0d, $0d, $0d, $0d, $1f, $4e, $7a, $7b, $7c, $7d, $7e
    db $08, $08, $0d, $0d, $0d, $0d, $0d, $29, $80, $81, $82, $83, $84, $85, $08, $0c
    db $0e, $0c, $0c, $0c, $0c

MapStep7:
    db $2f, $08, $07, $33, $34, $50, $51, $52, $53, $54, $55, $0b, $0b, $0c, $0c, $0c
    db $0c, $0c, $0c, $13, $14, $60, $61, $62, $63, $64, $65, $08, $08, $0c, $0c, $0c
    db $0c, $0c, $0c, $0a, $0b, $56, $57, $58, $59, $5a, $5b, $0a, $0a, $0d, $0d, $0d
    db $0d, $0d, $0d, $1a, $1b, $66, $67, $68, $69, $6a, $7f, $0a, $0a, $0d, $0d, $0d
    db $0d, $0d, $0d, $0f, $0f, $70, $71, $72, $73, $74, $75, $08, $08, $0d, $0d, $0d
    db $0d, $0d, $0d, $1f, $4e, $7a, $7b, $7c, $7d, $7e, $6f, $08, $08, $0d, $0d, $0d
    db $0d, $0d, $0d, $29, $80, $81, $82, $83, $84, $85, $86, $08, $0c, $0e, $0c, $0c
    db $0c, $0c, $0c

MapStep8:
    db $2f, $09, $07, $17, $33, $50, $51, $52, $53, $54, $55, $55, $0a, $0b, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c, $27, $13, $60, $61, $62, $63, $64, $65, $4c, $0a, $08
    db $0c, $0c, $0c, $0c, $0c, $0c, $0c, $37, $0a, $56, $57, $58, $59, $5a, $5b, $5c
    db $0a, $0a, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $19, $1a, $66, $67, $68, $69, $6a
    db $7f, $6b, $0a, $0a, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0f, $0f, $70, $71, $72
    db $73, $74, $75, $76, $08, $08, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $1f, $1f, $7a
    db $7b, $7c, $7d, $7e, $6f, $4f, $08, $08, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $29
    db $80, $81, $82, $83, $84, $85, $86, $87, $08, $0c, $0e, $0c, $0c, $0c
jr_029_5e2e:
    db $0c, $0c, $0c

MapStep9:
    db $2f, $0a, $07, $33, $17, $50, $51, $52, $53, $54, $55, $55, $55, $0b, $0a, $0c
    db $0c, $0c, $0c, $0c, $0c, $0c, $0c, $12, $27, $60, $61, $62, $63, $64, $65, $4c
    db $4c, $08, $0a, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $09, $37, $56, $57, $58
    db $59, $5a, $5b, $5c, $5d, $0a, $0a, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $18
    db $19, $66, $67, $68, $69, $6a, $7f, $6b, $6c, $0a, $0a, $0d, $0d, $0d, $0d, $0d
    db $0d, $0d, $0d, $0e, $0f, $70, $71, $72, $73, $74
jr_029_5e8b:
    db $75, $76, $77, $08, $08, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $1e, $4e, $7a
    db $7b, $7c, $7d, $7e, $6f, $4f, $4f, $08, $08, $0d, $0d, $0d, $0d, $0d, $0d, $0d
    db $0d, $28, $80, $81, $82, $83, $84, $85, $86, $87, $88, $08, $0c, $0e, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c

MapStep10:
    db $2f, $0a, $07, $33, $50, $51, $52, $53, $54, $55, $55, $55, $55, $0b, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c, $0c, $0c, $12, $60, $61, $62, $63, $64, $65, $4c, $4c
    db $4c, $08, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $09, $56, $57, $58, $59
    db $5a, $5b, $5c, $5d, $5e, $0a, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $18
    db $66, $67, $68, $69, $6a, $7f, $6b, $6c, $6d, $0a, $0d, $0d, $0d, $0d, $0d, $0d
    db $0d, $0d, $0d, $0e, $70, $71, $72, $73, $74, $75, $76, $77, $78, $08, $0d, $0d
    db $0d, $0d, $0d, $0d, $0d, $0d, $0d, $4d, $7a, $7b, $7c, $7d, $7e, $6f, $4f, $4f
    db $4f, $08, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $80, $81, $82, $83, $84
    db $85, $86, $87, $88, $89, $0c, $0e, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c

MapStep11:
    db $2f, $0a, $07, $50, $51, $52, $53, $54, $55, $55, $55, $55, $55, $0c, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c, $0c, $0c, $60
jr_029_5f67:
    db $61, $62, $63, $64, $65, $4c, $4c, $4c, $4c, $0c, $0c, $0c, $0c, $0c, $0c, $0c
    db $0c, $0c, $0c, $56, $57, $58, $59, $5a, $5b, $5c, $5d, $5e, $5f, $0d, $0d, $0d
    db $0d, $0d, $0d, $0d, $0d, $0d, $0d, $66, $67, $68, $69, $6a, $7f, $6b, $6c, $6d
    db $6e, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $70, $71, $72, $73, $74
    db $75, $76, $77, $78, $79, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $7a
    db $7b, $7c, $7d, $7e, $6f, $4f, $4f, $4f, $4f, $0d, $0d, $0d, $0d, $0d, $0d, $0d
    db $0d, $0d, $0d, $81, $82, $83, $84, $85, $86, $87, $88, $89, $88, $0e, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c, $0c, $2c

MapStep12:
    db $2f, $0a, $07, $51, $52, $53, $54, $55, $55, $55, $55, $55, $55, $0c, $0c, $0c
    db $0c, $0c, $0c, $0c, $0c, $0c, $0c, $61, $62, $63, $64, $65, $4c, $4c, $4c, $4c
    db $4c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $57, $58, $59, $5a, $5b
    db $5c, $5d, $5e, $5f, $5c, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $67
    db $68, $69, $6a, $7f, $6b, $6c, $6d, $6e, $6b, $0d, $0d, $0d, $0d, $0d, $0d, $0d
    db $0d, $0d, $0d, $71, $72, $73, $74, $75, $76, $77, $78, $79, $76, $0d, $0d, $0d
    db $0d, $0d, $0d, $0d, $0d, $0d, $0d, $7b, $7c, $7d, $7e, $6f, $4f, $4f, $4f, $4f
    db $4f, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $82, $83, $84, $85, $86
    db $87, $88, $89, $88, $87, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $0c, $2c, $2c
; END MODULE map_step_data.asm
INCLUDE "bj_card_data.asm"
; BEGIN MODULE c2_patch.asm
; Apply the selected Case II map patches; $fe ends the list and $f0-$ff are not patch IDs.
ApplyC2Patches:
    ld a, [wCaseId]
    cp $00
    ret z

    ld a, [wSceneId]
    cp C2SceneVegasPlatformNoTrain
    ret z

    cp C2SceneChicagoPlatformNoTrain
    ret z

    cp SceneConductor2
    ret z

    ld a, [wRoomCueHold]
    bit 7, a
    ret nz

    ld de, wPatchList

; Read the next scene patch ID from the active list.
C2PatchNextId:
jr_029_66a6:
    xor a
    ld [wPatchBits], a
    ld a, [de]
    cp C2PatchListEnd
    ret z

    cp C2PatchSkipBase
    jr c, C2PatchApplyId

    inc de
    jr C2PatchNextId

; Copy the selected patch before advancing the list.
C2PatchApplyId:
jr_029_66b5:
    call CopyC2Patch
    inc de
    jr C2PatchNextId

; A = patch ID; copy tile and attribute rows into the staged 14x14 map.
CopyC2Patch:
Call_029_66bb:
    push de
    ld l, a
    ld h, $00
    add hl, hl
    push hl
    ld bc, C2PatchCoords
    add hl, bc
    ld a, [hl+]
    ld l, [hl]
    ld h, $00
    add hl, hl
    ld bc, PatchRowOffsets
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    ld hl, wSceneMap
    add hl, bc
    add l
    ld [wPatchDst], a
    ld a, $00
    adc h
    add hl, bc
    ld [wPatchDst+1], a
    pop hl
    ld de, C2PatchRefs
    add hl, de
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    inc hl
    ld a, [hl+]
    ld [wPatchWidth], a
    ld a, [hl+]
    ld [wPatchHeight], a
    ld a, [wPatchDst]
    ld c, a
    ld a, [wPatchDst+1]
    ld b, a

; Each source row stores width tile IDs followed by width attributes.
; Copy the next tile row and its attribute row.
C2PatchNextRow:
jr_029_66f9:
    ld a, [wPatchWidth]
    ld e, a

; Copy the next tile ID into the staged scene map.
C2PatchNextTile:
jr_029_66fd:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec e
    jr nz, C2PatchNextTile

    ld a, [wPatchDst]
    add $0e
    ld [wPatchDst], a
    ld c, a
    ld a, [wPatchDst+1]
    adc $00
    ld [wPatchDst+1], a
    ld b, a
    ld a, [wPatchWidth]
    ld e, a

; Copy the next tile attribute into the staged scene map.
C2PatchNextAttribute:
jr_029_6719:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec e
    jr nz, C2PatchNextAttribute

    ld a, [wPatchDst]
    add $0e
    ld [wPatchDst], a
    ld c, a
    ld a, [wPatchDst+1]
    adc $00
    ld [wPatchDst+1], a
    ld b, a
    ld a, [wPatchHeight]
    dec a
    ld [wPatchHeight], a
    jr nz, C2PatchNextRow

    pop de
    ret
; Destination row offsets: row * 28 bytes.
PatchRowOffsets:
    db $00, $00, $1c, $00, $38, $00
jr_029_6742:
    db $54, $00, $70, $00, $8c, $00, $a8, $00, $c4, $00, $e0, $00, $fc, $00, $18, $01
    db $34
jr_029_6753:
    db $01, $50, $01, $6c, $01
; X/Y tile coordinates for patch IDs $00 through $89.
C2PatchCoords:
    db $05, $02, $05, $02, $0d, $00, $0d, $00, $05, $01, $05, $01, $01, $00, $01, $00
    db $0d, $01, $0d, $01, $06, $02, $06, $02, $09, $01, $09, $01, $02, $02, $02, $02
    db $02, $00, $02, $00, $0b, $00, $0b, $00, $03, $01, $03, $01, $03, $01, $03, $01
    db $0d, $01, $0d, $01, $0d, $01, $0d, $01, $00, $01, $00, $01, $01, $01, $01, $01
    db $06, $00, $06, $00, $06, $00, $06, $00, $05, $04, $05, $04, $05, $04, $05, $04
    db $05, $04, $05, $04, $05, $04, $05, $04, $06, $00, $06, $00, $0c, $04, $0c, $04
    db $05, $04, $05, $04, $00, $03, $00, $03, $09, $00, $09, $00, $09, $00, $09, $00
    db $04, $00, $04, $00, $09, $00, $09, $00, $09, $00, $09, $00, $03, $03, $03, $03
    db $07, $03, $07, $03, $01, $03, $01, $03, $0b, $01, $0b, $01, $01, $01, $01, $01
    db $0c, $02, $0c, $02, $04, $01, $04, $01, $00, $00, $00, $00, $0c, $05, $0c, $05
    db $00, $04, $00, $04, $0b, $00, $0b, $00, $0b, $01, $0b, $01, $04, $03, $04, $03
    db $00, $01, $00, $01, $00, $01, $00, $01, $04, $04, $04, $04, $04, $04, $04, $04
    db $0a, $02, $0a, $02, $08, $08, $08, $08, $00, $04, $00, $04, $05, $04, $05, $04
    db $00, $00, $00, $00, $06, $03, $06, $03, $00, $02, $00, $02, $0c, $02, $0c, $02
    db $0c, $02, $0c, $02, $04, $08, $04, $08, $01, $01, $01, $01, $01, $01, $01, $01
    db $04, $01, $04, $01, $0b, $01, $0b, $01, $0b, $01, $0b, $01, $00, $00, $00, $00
    db $08, $01, $08, $01, $08, $01, $08, $01, $00, $03, $00, $03, $0c, $03, $0c, $03
    db $03, $03, $03, $03
; END MODULE c2_patch.asm
; BEGIN MODULE map_step_xy.asm
; Thirteen X/Y pairs matching MapStepDests; no direct read is confirmed.

MapStepCoords:
MapExtraPairs:
    db $0b, $01
    db $0a, $01
    db $09, $01
    db $08, $01
    db $07, $01
    db $06, $01
    db $05, $01
    db $04, $01
    db $03, $01
    db $02, $01
    db $02, $01
    db $02, $01
    db $02, $01
; END MODULE map_step_xy.asm
; BEGIN MODULE map_steps.asm

; Draw steps one through twelve, submitting each map rectangle and waiting eight ticks.
RunMapSteps:

    ld e, $01

; Queue the next forward step, submit its rectangle, and wait eight ticks.
MapStepsNextForward:
jr_029_6888:
    ld a, e
    push de
    call QueueMapStep
    call SubmitMapQueue
    ld a, $08
    call WaitTicks
    pop de
    inc e
    ld a, $0d
    cp e
    jr nz, MapStepsNextForward

    ret

; Draw steps twelve through zero, submitting each map rectangle and waiting eight ticks.
ReverseMapSteps:


    ld e, $0c

; Queue the next reverse step through zero, submit it, and wait eight ticks.
MapStepsNextReverse:
jr_029_689f:
    ld a, e
    push de
    call QueueMapStep
    call SubmitMapQueue
    ld a, $08
    call WaitTicks
    pop de
    dec e
    ld a, $ff
    cp e
    jr nz, MapStepsNextReverse

    ret

; Select the destination and source for A, skip the source prefix byte, and queue its map rectangle.
QueueMapStep:


Call_029_68b4:
    ld l, a
    ld h, $00
    add hl, hl
    push hl
    ld bc, MapStepDests
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    pop hl
    push bc
    ld bc, MapStepPtrs
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    inc hl
    pop bc
    call QueueMapRect
    ret

MapStepDests:
    dw $982b, $982a, $9829, $9828, $9827, $9826, $9825, $9824, $9823, $9822, $9822, $9822, $9822
; END MODULE map_steps.asm
; BEGIN MODULE map_pulse.asm

; Draw rectangle state one, wait sixty ticks, then draw state zero.
MapPulse10:
    ld a, $01
    call DrawMapPulse
    ld a, $3c
    call WaitTicks
    xor a
    call DrawMapPulse
    ret

; Draw rectangle state two, wait forty ticks, draw state three, and wait twenty ticks.
MapPulse23:


    ld a, $02
    call DrawMapPulse
    ld a, $28
    call WaitTicks
    ld a, $03
    call DrawMapPulse
    ld a, $14
    call WaitTicks
    ret

; Queue the map rectangle selected by A, submit it, and wait one frame.
DrawMapPulse:


Call_029_690d:
    ld l, a
    ld h, $00
    add hl, hl
    push hl
    ld bc, MapPulseDests
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    pop hl
    ld de, MapPulsePtrs
    add hl, de
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    call QueueMapRect
    call SubmitMapQueue
    call WaitFrame
    ret

MapPulseDests:
    dw $9860, $9860, $9846, $9846

MapPulsePtrs:
    dw C2Patch32+1, C2Patch33+1, C2Patch0A+1, C2Patch0B+1
; END MODULE map_pulse.asm
INCLUDE "blackjack.asm"

Bank29Pad:
    ds $0e18, $00

; End of bank.
