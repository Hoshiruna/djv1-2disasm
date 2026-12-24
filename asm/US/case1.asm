; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (USA).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $002", ROMX[$4000], BANK[$2]

; BEGIN MODULE sprite_refs.asm

SpriteSetRefs:
    dw SpriteSet0
    dw SpriteSet1
    dw SpriteSet2

SpriteSet0:
    dw UiSpritePtrs
    dw SpriteSet0Aux

UiSpritePtrs:
    dw UiCursorSprite

; Shared UI cursor: two horizontal parts using tiles $e7/$e8 and attribute $06.
UiCursorSprite:
UiSprite0:
    db $02, $00, $00, $e7, $06, $00, $08, $e8, $06

SpriteSet0Aux:
    dw SpriteSet1

SpriteSet1:
    dw C1SpriteDefs
    dw C1AnimPtrs
; END MODULE sprite_refs.asm
INCLUDE "c1_sprite_data.asm"
INCLUDE "c1_anim_data.asm"

SpriteSet2:
    dw C2SpriteDefs
    dw C2AnimPtrs
INCLUDE "c2_sprite_data.asm"
INCLUDE "c2_anim_data.asm"
; BEGIN MODULE sprite.asm
; A = sprite ID in the shared pointer table at UiSpritePtrs.
DrawUiSprite:
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, UiSpritePtrs
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld h, a
    ld l, c
    jp EmitSprite
; A = sprite ID; resolve the case-specific definition and emit its parts.
DrawCaseSprite:


    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wCaseId]
    cp $00
    jr nz, DrawCaseSpriteUseC2Defs

    ld bc, C1SpriteDefs
    jr DrawCaseSpriteResolve

; Use the Case II sprite definition table.
DrawCaseSpriteUseC2Defs:
jr_002_5f5f:
    ld bc, C2SpriteDefs

; Resolve the sprite ID and emit its parts.
DrawCaseSpriteResolve:
jr_002_5f62:
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    jp EmitSprite
; A = object ID; emit its first frame, with the optional Y clipping limit.
DrawObjFrame:


    call PickObjFrame
    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wCaseId]
    cp $00
    jr nz, DrawObjFrameUseC2Defs

    ld bc, C1SpriteDefs
    jr DrawObjFrameResolve

; Use the Case II object sprite definition table.
DrawObjFrameUseC2Defs:
jr_002_5f7c:
    ld bc, C2SpriteDefs

; Resolve the object frame before writing shadow OAM.
DrawObjFrameResolve:
jr_002_5f7f:
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ldh a, [hOamCount]
    cp $28
    ret z

    ldh a, [hOamCount]
    add a
    add a
    add $00
    ld c, a
    ld a, $00
    adc $c0
    ld b, a
    ldh a, [hSpriteY]
    add $10
    ld e, a
    ldh a, [hSpriteX]
    add $08
    ld d, a
    ld a, [hl+]

; Read the next part and check its Y clipping limits.
; Unlike generic EmitSprite, wSpriteClip adds the hardware-Y $54 threshold.
DrawObjFrameNextPart:
jr_002_5f9f:
    ldh [hSpriteLeft], a
    ld a, [hl+]
    add e
    ld [bc], a
    cp $a8
    jr nc, DrawObjFrameSkipY

    ld a, [wSpriteClip]
    cp $00
    jr z, DrawObjFrameWritePart

    ld a, [bc]
    cp $54
    jr nc, DrawObjFrameSkipY

; Check X and tile ID, then write a visible sprite part.
DrawObjFrameWritePart:
jr_002_5fb4:
    inc bc
    ld a, [hl+]
    add d
    ld [bc], a
    cp $b0
    jr nc, DrawObjFrameSkipX

    ld a, [hl]
    cp $ff
    jr z, DrawObjFrameSkipX

    inc bc
    ld a, [hl+]
    ld [bc], a
    inc bc
    ld a, [hl+]
    ld [bc], a
    inc bc
    ldh a, [hOamCount]
    inc a
    ldh [hOamCount], a
    cp $28
    ret z

; Decrement the remaining sprite-part count.
DrawObjFrameAdvancePart:
jr_002_5fd0:
    ldh a, [hSpriteLeft]
    dec a
    jr nz, DrawObjFrameNextPart

    ret


; Skip X, tile, and attribute bytes after Y clipping.
DrawObjFrameSkipY:
jr_002_5fd6:
    inc hl
    inc hl
    inc hl
    jr DrawObjFrameAdvancePart

; Skip tile and attribute bytes after X or tile rejection.
DrawObjFrameSkipX:
jr_002_5fdb:
    inc hl
    inc hl
    dec bc
    jr DrawObjFrameAdvancePart
; END MODULE sprite.asm
; BEGIN MODULE anim.asm
; Advance and draw the case-specific wait animation at X=$90, Y=$80.
; Transition calls draw the new pair with tick zero; initial calls increment it first.
; The stored wait sequence returns to zero counters after sum(duration + 1) calls.
StepWaitAnim:

    ld a, $90
    ldh [hSpriteX], a
    ld a, $80
    ldh [hSpriteY], a
    ld a, [wWaitFrame]
    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wCaseId]
    cp $00
    jr nz, WaitAnimUseCase2

    ld bc, C1WaitAnim
    jr WaitAnimCheckDuration

; Use the Case II wait-animation pair table.
WaitAnimUseCase2:
jr_002_5ffb:
    ld bc, C2WaitAnim

; Compare the elapsed tick with the selected frame duration.
WaitAnimCheckDuration:
jr_002_5ffe:
    add hl, bc
    ld a, [hl]
    ld c, a
    ld a, [wWaitTick]
    cp c ; Compare elapsed calls with the current duration.
    jr c, WaitAnimAdvanceTick

    inc hl
    inc hl
    ld a, [hl]
    cp $ff
    jr nz, WaitAnimNextFrame

    xor a
    ld [wWaitFrame], a
    ld [wWaitTick], a
    ld a, [wCaseId]
    cp $00
    jr nz, WaitAnimRestartCase2

    ld hl, C1WaitAnim
    jr WaitAnimDrawFrame

; Restart the Case II wait animation at its first pair.
WaitAnimRestartCase2:
jr_002_6021:
    ld hl, C2WaitAnim
    jr WaitAnimDrawFrame

; Advance to the next wait-animation pair and clear its tick.
WaitAnimNextFrame:
jr_002_6026:
    ld a, [wWaitFrame]
    inc a
    ld [wWaitFrame], a
    xor a
    ld [wWaitTick], a
    jr WaitAnimDrawFrame

; Increment the elapsed tick for the current wait-animation pair.
WaitAnimAdvanceTick:
jr_002_6033:
    inc a
    ld [wWaitTick], a

; Draw the sprite indexed by the selected animation pair.
WaitAnimDrawFrame:
jr_002_6037:
    inc hl
    ld a, [hl]
    call DrawSprite
    ret

; A = sequence ID; draw each duration/sprite pair until duration is $00 or $ff.
; Duration counts draw/submit/wait iterations; this player does not repeat the sequence.
PlayAnim:
    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wCaseId]
    cp $00
    jr nz, PlayAnimUseCase2

    ld bc, C1AnimPtrs
    jr PlayAnimReadPointer

; Use the Case II animation pointer table.
PlayAnimUseCase2:
jr_002_604d:
    ld bc, C2AnimPtrs

; Resolve the sequence ID to its duration and sprite pairs.
PlayAnimReadPointer:
jr_002_6050:
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a

; Read the next duration and stop on zero or FF.
PlayAnimReadPair:
jr_002_6054:
    ld a, [hl+]
    ld [wAnimLeft], a
    cp $ff
    ret z

    cp $00
    ret z

; Draw one sprite tick and decrement the remaining duration.
PlayAnimDrawTick:
jr_002_605e:
    ld a, [hl]
    push hl
    call DrawSprite
    call DrawRoomObjs
    call SubmitOam ; Submit OAM, wait, then clear the shadow list.
    pop hl
    ld a, [wAnimLeft]
    dec a
    ld [wAnimLeft], a
    jr nz, PlayAnimDrawTick

    inc hl
    jr PlayAnimReadPair

; A = Case II sequence ID; advance one tick and loop at the next $ff duration.
; Caller supplies X/Y and resets both counters when starting a different sequence.
; Each transition draws at tick zero; the actual FF-ended inputs cycle in sum(duration + 1) calls.
StepC2Anim:

    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C2AnimPtrs
    add hl, bc
    ld a, [hl+]
    ld [wAnimPtr], a
    ld c, a
    ld a, [hl]
    ld [wAnimPtr+1], a
    ld b, a
    ld a, [wC2AnimFrame]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl]
    ld c, a
    ld a, [wC2AnimTick]
    cp c ; Compare elapsed calls with the current duration.
    jr c, C2AnimAdvanceTick

    inc hl
    inc hl
    ld a, [hl]
    cp $ff
    jr nz, C2AnimNextFrame

    xor a
    ld [wC2AnimFrame], a
    ld [wC2AnimTick], a
    ld a, [wAnimPtr]
    ld l, a
    ld a, [wAnimPtr+1]
    ld h, a
    jr C2AnimDrawFrame

; Advance the Case II frame index and clear its tick.
C2AnimNextFrame:
jr_002_60b0:
    ld a, [wC2AnimFrame]
    inc a
    ld [wC2AnimFrame], a
    xor a
    ld [wC2AnimTick], a
    jr C2AnimDrawFrame

; Increment the elapsed tick for the current Case II frame.
C2AnimAdvanceTick:
jr_002_60bd:
    inc a
    ld [wC2AnimTick], a

; Draw the sprite indexed by the current Case II pair.
C2AnimDrawFrame:
jr_002_60c1:
    inc hl
    ld a, [hl]
    call DrawSprite
    ret
; END MODULE anim.asm
; BEGIN MODULE obj_frame.asm
; A = object ID; return the sprite byte in its first animation pair.
PickObjFrame:


Call_002_60c7:
    push af
    ld a, [wCaseId]
    cp $00
    jr nz, ObjFrameCaseIIAnim

    ld bc, C1AnimPtrs
    jr ObjFrameReadAnim

; Select the Case II animation-pointer table.
ObjFrameCaseIIAnim:
jr_002_60d4:
    ld bc, C2AnimPtrs

; Read the selected object first animation frame.
ObjFrameReadAnim:
jr_002_60d7:
    pop af
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld b, a
    inc bc
    ld a, [bc]
    ret
; END MODULE obj_frame.asm
; BEGIN MODULE c1_items.asm
; Restore presence for the six broken-fixture IDs before setting their object flags.
KeepC1Obj:

    ld a, [wArg0]
    cp C1Mirror1Broken
    jr nz, C1KeepMirror2Check

    call SetObjPresent
    ret


; Compare the second broken-mirror ID before restoring object presence.
C1KeepMirror2Check:
jr_002_60ef:
    cp C1Mirror2Broken
    jr nz, C1KeepStreetWindowCheck

    call SetObjPresent
    ret


; Compare the broken street-window ID before restoring object presence.
C1KeepStreetWindowCheck:
jr_002_60f7:
    cp C1StreetWinBroken
    jr nz, C1KeepRoundMirrorCheck

    call SetObjPresent
    ret


; Compare the broken round-mirror ID before restoring object presence.
C1KeepRoundMirrorCheck:
jr_002_60ff:
    cp C1RoundMirrorBroken
    jr nz, C1KeepWallMirrorCheck

    call SetObjPresent
    ret


; Compare the broken wall-mirror ID before restoring object presence.
C1KeepWallMirrorCheck:
jr_002_6107:
    cp C1WallMirrorBroken
    jr nz, C1KeepGunShopWindowCheck

    call SetObjPresent
    ret


; Compare the broken gun-shop-window ID before restoring object presence.
C1KeepGunShopWindowCheck:
jr_002_610f:
    cp C1GunShopWinBroken
    jr nz, C1KeepObjectReturn

    call SetObjPresent
    ret


; Return when no listed broken-object ID matches.
C1KeepObjectReturn:
jr_002_6117:
    ret

; Restore each six-object group when its associated counter is zero.
RestoreC1Objs:

    ld a, [wBullet1Count]
    cp $00
    jr nz, C1RestoreAmmo2ObjCheck

    ld c, $00
    ld hl, ItemObjIds1

; Clear six item flags and restore the BULLET1 stock objects.
C1RestoreAmmo1ObjLoop:
jr_002_6124:
    ld a, [hl+]
    push bc
    call ClearItemFlag
    pop bc
    ld a, c
    add C1ObjectGunShopBullet1Slot1
    push bc
    push af
    call SetObjPresent
    pop af
    call SetObjVisible
    pop bc
    inc c
    ld a, $06
    cp c
    jr nz, C1RestoreAmmo1ObjLoop

; Check the second ammunition count before restoring its object group.
C1RestoreAmmo2ObjCheck:
jr_002_613d:
    ld a, [wBullet2Count]
    cp $00
    jr nz, C1RestoreObjectsDone

    ld c, $00
    ld hl, ItemObjIds

; Clear six item flags and restore the BULLET2 stock objects.
C1RestoreAmmo2ObjLoop:
jr_002_6149:
    ld a, [hl+]
    push bc
    call ClearItemFlag
    pop bc
    ld a, c
    add C1ObjectGunShopBullet2Slot1
    push bc
    push af
    call SetObjPresent
    pop af
    call SetObjVisible
    pop bc
    inc c
    ld a, $06
    cp c
    jr nz, C1RestoreAmmo2ObjLoop

; Return after both count-backed object groups have been checked.
C1RestoreObjectsDone:
jr_002_6162:
    ret

; Map the current ammunition item ID to its stock object by table index.
MapItemObj:

    ld a, [wItemId]
    ld bc, $0000
    ld hl, ItemObjIds

; Scan ItemObjIds for the current item ID.
C1MapItemObjLoop:
jr_002_616c:
    cp [hl]
    jr z, C1MapItemObjFound

    inc hl
    inc bc
    jr C1MapItemObjLoop

; Return the matched item index plus object base $20.
C1MapItemObjFound:
jr_002_6173:
    ld a, c
    add C1ObjectGunShopBullet2Slot1
    ret

ItemObjIds:
    db C1ItemGunShopBullet2Slot1, C1ItemGunShopBullet2Slot2, C1ItemGunShopBullet2Slot3, C1ItemGunShopBullet2Slot4, C1ItemGunShopBullet2Slot5, C1ItemGunShopBullet2Slot6
ItemObjIds1:
    db C1ItemGunShopBullet1Slot1, C1ItemGunShopBullet1Slot2, C1ItemGunShopBullet1Slot3, C1ItemGunShopBullet1Slot4, C1ItemGunShopBullet1Slot5, C1ItemGunShopBullet1Slot6
; END MODULE c1_items.asm
; BEGIN MODULE c1_slots.asm

; Pick the payout before the reels start moving. The animation only reveals the result.
PlayC1Slots:
Call_002_6183:
    ld a, $11
    call PlayAudio
    ld a, $3c
    call WaitTicks
    call BlankOam
    call PickSlotResult
    ld a, $12
    call PlayAudio
    call SpinSlots
    call StopSlots
    ld a, [wSlotPrize]
    cp $00
    jr z, C1SlotsNoPrize

    ; Show the same amount that AddCoinFind credits to the inventory.
    ld [wTextName1], a
    ld [wArg0], a
    ld a, $14
    call PlayAudio
    ld a, $78
    call WaitTicks
    ld a, $15
    call PlayAudio
    ld a, $02
    call WaitTicks
    call AddCoinFind
    ld a, $18
    call ShowMsg2 ; Message Text11Message18: YOUR LUCK HAS / CERTAINLY CHANGED!YOU'VE HIT THE / JACKPOT![PAGE] / YOU GOT / [NUM8_W...
    ret

C1SlotsNoPrize:
jr_002_61c8:
    ld a, $16
    call PlayAudio
    ld a, $75
    call ShowMsg2 ; Message Text11Message75: UNFORTUNATELY, YOUCOME UP A LOSER.[END]
    ret

; Spending the last coin guarantees a win. At 70 coins or more, the reels must lose.
PickSlotResult:
Call_002_61d3:
    ld a, [wC1Coins]
    cp $00
    jr z, C1SlotsChooseMatch

    cp SlotForcedLossMinCoins
    jr nc, C1SlotsChooseMismatch

    call NextRandom
    ldh a, [hRandByte]
    ; Between those limits, only rolls 6 and 7 win.
    and SlotRollMask
    cp SlotWinRollMin
    jr c, C1SlotsChooseMismatch

; A win uses one symbol for all three reels and as the prize index.
C1SlotsChooseMatch:
jr_002_61e9:
    call NextRandom
    ldh a, [hRandByte]
    and SlotSymbolMask
    ld c, a
    ld b, $00
    ld hl, SlotPrizes
    add hl, bc
    ld a, [hl]
    ld [wSlotPrize], a
    ld a, c
    ld [wSlotResult], a
    ld [wSlotResult+1], a
    ld [wSlotResult+2], a
    ret

; A pair is allowed on a loss. Reroll all three symbols only for a triple.
C1SlotsChooseMismatch:
jr_002_6206:
    xor a
    ld [wSlotPrize], a

C1SlotsRetryMismatch:
jr_002_620a:
    ld bc, $0000

C1SlotsReelPickLoop:
jr_002_620d:
    call NextRandom
    ldh a, [hRandByte]
    and SlotSymbolMask
    ld hl, wSlotResult
    add hl, bc
    ld [hl], a
    inc c
    ld a, SlotReelCount
    cp c
    jr nz, C1SlotsReelPickLoop

    ld a, [wSlotResult+1]
    ld hl, wSlotResult
    cp [hl]
    jr nz, C1SlotsResultReady

    ld a, [wSlotResult+2]
    cp [hl]
    jr z, C1SlotsRetryMismatch

C1SlotsResultReady:
jr_002_622e:
    ret
; END MODULE c1_slots.asm
; BEGIN MODULE slot_machine.asm
; Spin all reels without changing the results saved by PickSlotResult.
SpinSlots:
Call_002_622f:
    xor a
    ld [wSlotFrame], a

C1SlotsSpinLoop:
jr_002_6233:
    call StepSlot0
    call StepSlot1
    call StepSlot2
    call SubmitMapQueue
    ld a, SlotUpdateTicks
    call WaitTicks
    ld a, [wSlotFrame]
    inc a
    ld [wSlotFrame], a
    cp SlotSpinUpdates
    jr nz, C1SlotsSpinLoop

    ret

; Stop the reels from left to right. Each stop latches one saved symbol.
StopSlots:
Call_002_6250:
    ld a, SlotReelStopCue
    call PlayAudio
    ld a, [wSlotResult]
    ld [wSlotShown], a
    xor a
    ld [wSlotFrame], a

; Redraw the left reel while the center and right reels spin.
C1SlotsStopFirstLoop:
jr_002_625f:
    ld e, $00
    call DrawSlotReel
    call StepSlot1
    call StepSlot2
    call SubmitMapQueue
    ld a, SlotUpdateTicks
    call WaitTicks
    ld a, [wSlotFrame]
    inc a
    ld [wSlotFrame], a
    cp SlotStopUpdates
    jr nz, C1SlotsStopFirstLoop

    ld a, SlotReelStopCue
    call PlayAudio
    ld a, [wSlotResult+1]
    ld [wSlotShown+1], a
    xor a
    ld [wSlotFrame], a

; Only the right reel is still spinning.
C1SlotsStopSecondLoop:
jr_002_628c:
    ld e, $00
    call DrawSlotReel
    ld e, $01
    call DrawSlotReel
    call StepSlot2
    call SubmitMapQueue
    ld a, SlotUpdateTicks
    call WaitTicks
    ld a, [wSlotFrame]
    inc a
    ld [wSlotFrame], a
    cp SlotStopUpdates
    jr nz, C1SlotsStopSecondLoop

    ld a, SlotReelStopCue
    call PlayAudio
    ld a, [wSlotResult+2]
    ld [wSlotShown+2], a
    ld e, $00
    call DrawSlotReel
    ld e, $01
    call DrawSlotReel
    ld e, $02
    call DrawSlotReel
    call SubmitMapQueue
    ld a, SlotUpdateTicks
    call WaitTicks
    ret

; Each moving reel must show a different symbol from its previous frame.
StepSlot0:
Call_002_62cf:
jr_002_62cf:
    call NextRandom
    ldh a, [hRandByte]
    and SlotSymbolMask
    ld hl, wSlotShown
    cp [hl]
    jr z, StepSlot0

    ld [hl], a
    ld e, $00
    call DrawSlotReel
    ret

StepSlot1:
Call_002_62e3:
jr_002_62e3:
    call NextRandom
    ldh a, [hRandByte]
    and SlotSymbolMask
    ld hl, wSlotShown+1
    cp [hl]
    jr z, StepSlot1

    ld [hl], a
    ld e, $01
    call DrawSlotReel
    ret

StepSlot2:
Call_002_62f7:
jr_002_62f7:
    call NextRandom
    ldh a, [hRandByte]
    and SlotSymbolMask
    ld hl, wSlotShown+2
    cp [hl]
    jr z, StepSlot2

    ld [hl], a
    ld e, $02
    call DrawSlotReel
    ret

; E selects the destination reel. Its displayed symbol selects the tile rectangle.
DrawSlotReel:
Call_002_630b:
    ld d, $00
    ld hl, wSlotShown
    add hl, de
    ld a, [hl]
    sla e
    ld hl, SlotMapAddrs
    add hl, de
    ld c, [hl]
    inc hl
    ld b, [hl]
    add a
    ld e, a
    ld hl, SlotReelPtrs
    add hl, de
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    call QueueMapRect
    ret

; Top left of each 3x3 reel, with one empty column between reels.
SlotMapAddrs:
    dw _SCRN0 + 3 * SCRN_VX_B + 1
    dw _SCRN0 + 3 * SCRN_VX_B + 5
    dw _SCRN0 + 3 * SCRN_VX_B + 9

SlotReelPtrs:
    dw SlotTile0
    dw SlotTile1
    dw SlotTile2
    dw SlotTile3
    dw SlotTile4
    dw SlotTile5
    dw SlotTile6
    dw SlotTile7

; QueueMapRect reads width and height, then three tile IDs and three attributes per row.
SlotTile0:
    db $03, $03
    db $30, $31, $32, $0d, $0d, $0d
    db $33, $34, $35, $0d, $0d, $0d
    db $36, $37, $38, $0d, $0d, $0d

SlotTile1:
    db $03, $03
    db $39, $3a, $3b, $0d, $0d, $0d
    db $3c, $3d, $3e, $0d, $0d, $0d
    db $3f, $40, $41, $0d, $0d, $0d

SlotTile2:
    db $03, $03
    db $42, $43, $44, $0d, $0d, $0d
    db $45, $46, $47, $0d, $0d
jr_002_6373:
    db $0d
    db $48, $49, $4a, $0d, $0d, $0d

SlotTile3:
    db $03, $03
    db $4b, $4c, $4d, $0e, $0e, $0e
    db $4e, $4f, $50, $0e, $0e, $0e
    db $51, $52, $53, $0e, $0e, $0e

SlotTile4:
    db $03, $03
    db $54, $55, $56, $0e, $0e, $0e
    db $57, $58, $59, $0e, $0e, $0e
    db $5a, $5b, $5c, $0e, $0e, $0e

SlotTile5:
    db $03, $03
    db $5d, $5e, $5f, $0d, $0d, $0d
    db $60, $61, $62, $0d, $0d, $0d
    db $63, $64, $65, $0d, $0d, $0d

SlotTile6:
    db $03, $03
    db $66, $67, $68, $0e, $0e, $0e
    db $69, $6a, $6b, $0e, $0e, $0e
    db $6c, $6d, $6e, $0e, $0e, $0e

SlotTile7:
    db $03, $03
    db $6f, $70, $71, $0e, $0e, $0e
    db $72, $73, $74, $0e, $0e, $0e
    db $75, $76, $77, $0e, $0e, $0e

; Coin payout for a triple, in SlotReelPtrs order.
SlotPrizes:
    db $1e, $16, $14, $12, $10, $0e, $0c, $0a
; END MODULE slot_machine.asm
INCLUDE "audio_test.asm"
; BEGIN MODULE audio_test_data.asm

; Audio-test tens and ones tile-map destinations.
AudioTestMapDestinations:
TestMapAddrs:
    dw AudioTestTensMapAddress, AudioTestOnesMapAddress

; Audio-test decimal digit rectangle pointers, zero through nine.
AudioTestDigitPointers:
TestDigitPtrs:
    dw TestDigit0
    dw TestDigit1
    dw TestDigit2
    dw TestDigit3
    dw TestDigit4
    dw TestDigit5
    dw TestDigit6
    dw TestDigit7
    dw TestDigit8
    dw TestDigit9

TestDigit0:
    db $01, $01, $80, AudioTestDigitAttribute

TestDigit1:
    db $01, $01, $81, AudioTestDigitAttribute

TestDigit2:
    db $01, $01, $82, AudioTestDigitAttribute

TestDigit3:
    db $01, $01, $83, AudioTestDigitAttribute

TestDigit4:
    db $01, $01, $84, AudioTestDigitAttribute

TestDigit5:
    db $01, $01, $85, AudioTestDigitAttribute

TestDigit6:
    db $01, $01, $86, AudioTestDigitAttribute

TestDigit7:
    db $01, $01, $87, AudioTestDigitAttribute

TestDigit8:
    db $01, $01, $88, AudioTestDigitAttribute

TestDigit9:
    db $01, $01, $89, AudioTestDigitAttribute

; Case ID, audio cue; eighteen records.
; Audio-test selection records: stored case ID followed by audio request ID.
AudioTestCuePairs:
TestAudioPairs:
    db $00, $01 ; 01: Case I cue $01
    db $00, $02 ; 02: Case I cue $02
    db $00, $03 ; 03: Case I cue $03
    db $00, $04 ; 04: Case I cue $04
    db $00, $0b ; 05: Case I cue $0b
    db $00, $0c ; 06: Case I cue $0c
    db $00, $0e ; 07: Case I cue $0e
    db $01, $01 ; 08: Case II cue $01
    db $01, $02 ; 09: Case II cue $02
    db $01, $03 ; 10: Case II cue $03
    db $01, $04 ; 11: Case II cue $04
    db $01, $05 ; 12: Case II cue $05
    db $01, $06 ; 13: Case II cue $06
    db $01, $07 ; 14: Case II cue $07
    db $01, $08 ; 15: Case II cue $08
    db $01, $09 ; 16: Case II cue $09
    db $01, $0a ; 17: Case II cue $0a
    db $01, $0c ; 18: Case II cue $0c
; END MODULE audio_test_data.asm
; BEGIN MODULE c1_pairs.asm

; Clear the selected Case I cabinet object presence.
ClearC1Pair:
    ld a, [wCaseId]
    cp $00
    ret nz

    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, C1ClearPairReturn

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp C1ContainerDoctorLockedCabinet
    jr nz, C1ClearPairSecond

    ld a, C1ObjectDoctorCabinet
    call ClearObjPresent
    jr C1ClearPairReturn

; Check the Ace cabinet before clearing its object presence.
C1ClearPairSecond:
jr_002_6532:
    cp C1ContainerAceOfficeCabinet
    jr nz, C1ClearPairReturn

    ld a, C1ObjectAceCabinet
    call ClearObjPresent

; Return after the Case I paired-object clearing checks.
C1ClearPairReturn:
jr_002_653b:
    ret

; Set the selected Case I cabinet object presence.
KeepC1Pair:

    ld a, [wCaseId]
    cp $00
    ret nz

    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, C1KeepPairReturn

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp C1ContainerDoctorLockedCabinet
    jr nz, C1KeepPairSecond

    ld a, C1ObjectDoctorCabinet
    call SetObjPresent
    jr C1KeepPairReturn

; Check the Ace cabinet before setting its object presence.
C1KeepPairSecond:
jr_002_6567:
    cp C1ContainerAceOfficeCabinet
    jr nz, C1KeepPairReturn

    ld a, C1ObjectAceCabinet
    call SetObjPresent

; Return after the Case I paired-object presence checks.
C1KeepPairReturn:
jr_002_6570:
    ret
; END MODULE c1_pairs.asm
; BEGIN MODULE changes.asm
; Apply pending type/value pairs and fill the ten-byte pending area with $ff.
FlushChanges:

    ld a, [wCaseId]
    cp $00
    jr nz, ChangeFlushInitIndex

    ld a, $18
    call ClearObjPresent
    ld a, $19
    call ClearObjPresent

; Initialize the pending-change pair offset.
ChangeFlushInitIndex:
jr_002_6582:
    ld d, a
    ld a, $00
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

; Read the next pending change pair.
ChangeFlushNextPair:
jr_002_658c:
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld bc, wPendingOps
    add hl, bc
    ld a, [wCaseId]
    cp $00
    jr nz, ChangeFlushCaseII

    ld a, [hl]
    cp $ff
    jr z, ChangeFlushClearBuffer

    call ApplyC1Change
    ldh a, [hChangePos]
    inc a
    inc a
    ldh [hChangePos], a
    cp PendingFlushEndOffset
    jr c, ChangeFlushNextPair

; After the fourth Case I pair, HL is the handler return value, not a fifth pair.
; A non-$ff read calls UndoC2Change (which returns for Case I), then advances offset 8 to 10.
ChangeFlushCaseII:
jr_002_65af:
    ld a, [hl]
    cp $ff
    jr z, ChangeFlushClearBuffer

    call UndoChangeBank
    ldh a, [hChangePos]
    inc a
    inc a
    ldh [hChangePos], a
    cp PendingFlushEndOffset
    jr c, ChangeFlushNextPair

; Clear both indices and four pairs (ten bytes); startup clears twelve bytes.
ChangeFlushClearBuffer:
jr_002_65c1:
    ld c, PendingFlushClearBytes
    ld hl, wPending
    ld a, $ff

; Write the next $ff byte to the pending-change buffer.
ChangeFlushClearNext:
jr_002_65c8:
    ld [hl+], a
    dec c
    jr nz, ChangeFlushClearNext

    ret

; A = pending type; dispatch its Case I cleanup handler.
ApplyC1Change:

Call_002_65cd:
    rst RST_00

C1ChangeOps:
    dw SkipC1Change, UndoChange1, UndoChange2, SkipC1Change, UndoChange4, SkipC1Change

; Clear value property bit 2 and state bits $48/$4a/$4b.
UndoChange1:
    ld bc, wPendingArgs
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearProp1
    ld a, $48
    call ClearStateBit
    ld a, $4a
    call ClearStateBit
    ld a, $4b
    call ClearStateBit

; Return without cleanup for pending change types zero, three, and five.
SkipC1Change:
    ret

; Clear the third object flag at pending value + $20.
UndoChange2:

    ld bc, wPendingArgs
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    add $20
    call ClearObjFlag
    ret

; Clear bit 2 in the selected item property byte.
UndoChange4:

    ld bc, wPendingArgs
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearProp4
    ret
; END MODULE changes.asm
; BEGIN MODULE c1_room_event.asm

; Require the selected state bit, save state, read the target room, and unwind on a handled event.
TryC1RoomEvent:


    ld a, [wItemId]
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jr nz, C1RoomEventStateReady

    ld a, $63
    call ShowMsg2 ; Message Text11Message63: IT CAN'T BE / MOVED IF IT'S / NOT OPENED![END]
    pop bc
    jp EndNestedAction


; Save state and read the target room after its state-bit check succeeds.
C1RoomEventStateReady:
jr_002_662e:
    call SaveState
    call ReadC1Arg
    ld a, [wArg0]
    ld [wArg3], a
    call DispatchC1RoomEvt
    ld a, [wStateResult]
    and $01
    ret z

    pop bc
    jp EndNestedAction

; Find the target room in the terminated list, set scene effect six, and dispatch its event.
DispatchC1RoomEvt:


Call_002_6647:
    ld c, $00
    ld a, [wArg3]
    ld b, a
    ld hl, C1RoomEvtIds

; Scan the terminated room-event ID list.
C1RoomEventIdLoop:
jr_002_6650:
    ld a, [hl+]
    cp $ff
    ret z

    cp b
    jr z, C1RoomEventDispatch

    inc c
    jr C1RoomEventIdLoop

; Set scene effect six and dispatch the matching room-event entry.
C1RoomEventDispatch:
jr_002_665a:
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    ld a, c
    rst RST_00

C1RoomEvtCalls:
    dw C1RoomEvt1E
    dw C1RoomEvt20
    dw C1RoomEvt24
    dw C1RoomEvt1F
    dw C1RoomEvt4A
    dw C1RoomEvt4D
    dw C1RoomEvt4B
    dw C1RoomEvt4C
; END MODULE c1_room_event.asm
; BEGIN MODULE c1_room_handlers.asm

; The alley mugger can appear only if Ace carries a twenty-dollar bill and some coins.
C1RoomEvt1E:
    ld a, C1ItemTwentyDollarBill
    call ReadItemFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1Room1ECheckCash

    ld a, C1ItemTwentyDollarBillAlt
    call ReadItemFlag
    ld a, [wStateResult]
    and $01
    ret z

; Check the coin count after finding either twenty-dollar bill item flag.
C1Room1ECheckCash:
jr_002_6688:
    call ClearResult
    ld a, [wC1Coins]
    cp $00
    ret z

    ld a, C1AlleyMuggerBlocked
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Room1ERandomCheck

    call ClearResult
    ret


; Test random mask three before drawing the target room.
C1Room1ERandomCheck:
jr_002_66a1:
    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $03
    ret nz

    ld a, [wArg3]
    call DrawRoomAt
    ld a, $e0
    call ShowMsg1 ; Message Text10Message20: SUDDENLY, A MUGGERJUMPS OUT IN FRONTOF YOU![PAGE] / "MA ALWAYS TOLD MEIT WAS WRONG TA...
    call SetResult
    ret

; With object flag $92 clear and random bit zero set, draw the target room and show stream-two message $e5.
C1RoomEvt20:


    ld a, C1ArmedLadyDown
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Room20RandomCheck

    call ClearResult
    ret


; Test random bit zero while the armed-lady-down flag is clear.
C1Room20RandomCheck:
jr_002_66cb:
    call NextRandom
    ldh a, [hRandByte]
    and $01
    jr nz, C1Room20ShowEvent

    call ClearResult
    ret


; Draw the target room and show the room-$20 event reply.
C1Room20ShowEvent:
jr_002_66d8:
    ld a, [wArg3]
    call DrawRoomAt
    ld a, $e5
    call ShowMsg2 ; Message Text0DMessage65: A WOMAN COMES OUT / OF NOWHERE AND / SAYS, "IT'S BEEN AWHILE, SUGAR. I / JUST GOT OUT...
    call SetResult
    ret

; Count visits when property-four bit zero is set for object $02 or $07; from count three, test random bit zero before message $33.
C1RoomEvt24:


    ld a, $02
    call ReadProp4Bit0
    ld a, [wStateResult]
    and $01
    jr nz, C1Room24CountVisit

    ld a, $07
    call ReadProp4Bit0
    ld a, [wStateResult]
    and $01
    ret z

; Increment the visit counter when either relevant property is carried.
C1Room24CountVisit:
jr_002_66fe:
    ld a, [wRoomEvtCount]
    inc a
    ld [wRoomEvtCount], a
    call ClearResult
    ld a, [wRoomEvtCount]
    cp $03
    ret c

    call NextRandom
    ldh a, [hRandByte]
    and $01
    ret z

    ld a, [wArg3]
    call DrawRoomAt
    ld a, $33
    call ShowMsg1 ; Message Text0EMessage33: YOU NEVER THOUGHT / YOU'D SEE THE DAY![PAGE] / AN ALLIGATOR IN / THE SEWERS OF / CHIC...
    call SetResult
    ret

; On random bit zero clear, set object flag $a8 and show stream-two message $db or $de according to flag $91.
C1RoomEvt1F:


    call NextRandom
    ldh a, [hRandByte]
    and $01
    jr z, C1BumStartEvent

    call ClearResult
    ret


; Set the bum-event flag and choose a reply using the heard-hint flag.
C1BumStartEvent:
jr_002_6732:
    ld a, C1BumEventActive
    call SetObjFlag
    ld a, [wArg3]
    call DrawRoomAt
    ld a, C1BumHintHeard
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1BumRepeatEventReply

    ld a, $db
    call ShowMsg2 ; Message Text0DMessage5B: YOU RUN INTO A BUMWHO BLOCKS YOUR / WAY. THE STENCH OFHIM IS ALMOST TOO / MUCH TO BEA...
    call SetResult
    ret


; Show the alternate bum-event reply after the hint has been heard.
C1BumRepeatEventReply:
jr_002_6752:
    ld a, $de
    call ShowMsg2 ; Message Text0DMessage5E: THERE'S A / VAGRANT CROSSING / THE STREET.[END]
    call SetResult
    ret

; Require flags $05 and $2a clear, then show message $eb when random mask $18 is zero.
C1RoomEvt4A:


    ld a, C1MuggerHit1
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger1CheckPaid

    call ClearResult
    ret


; Test the payment flag after confirming the first mugger-hit flag is clear.
C1Mugger1CheckPaid:
jr_002_676b:
    ld a, C1MuggerPaid
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger1RandomCheck

    call ClearResult
    ret


; Check random mask $18 before the first mugger event.
C1Mugger1RandomCheck:
jr_002_677b:
    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $18
    jr z, C1Mugger1ShowEvent

    ret


; Draw the target room and show the first mugger-event reply.
C1Mugger1ShowEvent:
jr_002_6788:
    ld a, [wArg3]
    call DrawRoomAt
    ld a, $eb
    call ShowMsg1 ; Message Text10Message2B: A MUGGER BLOCKS / YOUR WAY. HE WANTSALL OF YOUR MONEY![PAGE] / YOU PONDER THE / WISDO...
    call SetResult
    ret

; Require flags $06 and $2a clear and flag $05 set, then show message $f1 when random mask $18 is zero.
C1RoomEvt4D:


    ld a, C1MuggerHit2
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger2CheckPaid

    call ClearResult
    ret


; Check payment after confirming the second mugger-hit flag is clear.
C1Mugger2CheckPaid:
jr_002_67a7:
    ld a, C1MuggerPaid
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger2CheckHit1

    call ClearResult
    ret


; Require the first hit flag before the second mugger event.
C1Mugger2CheckHit1:
jr_002_67b7:
    ld a, C1MuggerHit1
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1Mugger2RandomCheck

    call ClearResult
    ret


; Check random mask $18 before the second mugger event.
C1Mugger2RandomCheck:
jr_002_67c7:
    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $18
    jr z, C1Mugger2ShowEvent

    ret


; Draw the target room and show the second mugger-event reply.
C1Mugger2ShowEvent:
jr_002_67d4:
    ld a, [wArg3]
    call DrawRoomAt
    ld a, $f1
    call ShowMsg1 ; Message Text10Message31: THE MUGGER BLOCKS / YOUR WAY.[PAGE] / HIS BLACK EYE / SHINES AS A / SOUVENIR OF YOUR ...
    call SetResult
    ret

; Require flags $07 and $2a clear and flag $06 set, then show message $f4 when random mask $18 is zero.
C1RoomEvt4B:


    ld a, C1MuggerHit3
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger3CheckPaid

    call ClearResult
    ret


; Check payment after confirming the third mugger-hit flag is clear.
C1Mugger3CheckPaid:
jr_002_67f3:
    ld a, C1MuggerPaid
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1Mugger3CheckHit2

    call ClearResult
    ret


; Require the second hit flag before the third mugger event.
C1Mugger3CheckHit2:
jr_002_6803:
    ld a, C1MuggerHit2
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1Mugger3RandomCheck

    call ClearResult
    ret


; Test random mask $18 before drawing the third mugger event.
C1Mugger3RandomCheck:
jr_002_6813:
    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $18
    ret nz

    ld a, [wArg3]
    call DrawRoomAt
    ld a, $f4
    call ShowMsg1 ; Message Text10Message34: THE MUGGER BLOCKS / YOUR WAY AGAIN, / THIS TIME WITH / TWO NASTY SHINERS.[PAGE] / IN ...
    call SetResult
    ret

; After the third hit, the unpaid mugger can return if Ace still has either bill.
C1RoomEvt4C:


    ld a, C1MuggerPaid
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1MuggerFinalCheckHit3

    call ClearResult
    ret


; Require the third hit flag after confirming the mugger has not been paid.
C1MuggerFinalCheckHit3:
jr_002_683d:
    ld a, C1MuggerHit3
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1MuggerFinalCheckBills

    call ClearResult
    ret


; Check either twenty-dollar bill item flag before the final event.
C1MuggerFinalCheckBills:
jr_002_684d:
    ld a, C1ItemTwentyDollarBill
    call ReadItemFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1MuggerFinalRandomCheck

    ld a, C1ItemTwentyDollarBillAlt
    call ReadItemFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1MuggerFinalRandomCheck

    call ClearResult
    ret


; Test random mask $1c before drawing the final mugger event.
C1MuggerFinalRandomCheck:
jr_002_6869:
    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $1c
    ret nz

    ld a, [wArg3]
    call DrawRoomAt
    ld a, $f6
    call ShowMsg1 ; Message Text10Message36: THE MUGGER BLOCKS / YOUR WAY ONCE / AGAIN, OBVIOUSLY / SUFFERING FROM / A BROKEN NOSE...
    call SetResult
    ret
; END MODULE c1_room_handlers.asm
; BEGIN MODULE c1_room_evt_ids.asm

C1RoomEvtIds:
    db C1RoomIdAlleyMuggerEncounter, C1RoomIdArmedWomanEncounter, C1RoomIdAlligatorEncounter, C1RoomIdBumEncounter, C1RoomIdMuggerJoeStreet, C1RoomIdMuggerPeoria, C1RoomIdMuggerNewsstand, C1RoomIdMuggerGunShopStreet, $ff
; END MODULE c1_room_evt_ids.asm
; BEGIN MODULE room_cue.asm

; In case one, skip room $33 and play the table low nibble; in case two, honor the hold byte and preserve the return-Z that tests the earlier room comparison.
PlayRoomCue:
    ld a, [wCaseId]
    cp $00
    jr nz, RoomCueCase2

    ld a, [wRoomId]
    cp $33
    ret z

    ld c, a
    ld b, $00
    ld hl, C1RoomCues
    add hl, bc
    ld a, [hl]
    and $0f
    call PlayAudio
    ret


; Respect the Case II hold byte before choosing a room cue.
RoomCueCase2:
jr_002_68a7:
    ld a, [wRoomCueHold]
    cp $00
    ret nz

    ld a, [wRoomId]
    cp $64
    jr c, RoomCueReadCase2Table

    ld a, $03
    call PlayAudio
    ret


; Read the full table byte while retaining flags from the room-$64 comparison.
RoomCueReadCase2Table:
jr_002_68ba:
    ld l, a
    ld h, $00
    ld bc, C2RoomCues
    add hl, bc
    ld a, [hl]
    ret z

    call PlayAudio
    ret
; END MODULE room_cue.asm
; BEGIN MODULE room_cue_tbl.asm

C1RoomCues:
    db $12, $12, $12, $12, $12, $2c, $03, $03, $03, $03, $12, $2c, $2d, $2c, $2c, $12
    db $12, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $2c, $03, $2c, $2c
    db $2c, $2c, $2c, $12, $03, $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $2c
    db $2c, $2c, $12, $00, $12, $12, $12, $12, $03, $03, $03, $03, $03, $03, $2c, $12
    db $12, $12, $12, $12, $12, $12, $12, $12, $12, $12, $2c, $2c, $2c, $2c, $00, $00

C2RoomCues:
    db $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04, $04
    db $04, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03, $03
    db $03, $03, $03, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d, $0d
    db $0d, $0d, $0d, $0d, $0d, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b, $0b
    db $0b, $0d, $0d, $05, $05, $05, $04, $04, $04, $04, $04, $05, $05, $05, $05, $05
    db $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $05, $0d, $0d
    db $0d, $0d, $03, $03
; END MODULE room_cue_tbl.asm
; BEGIN MODULE list_end_inc.asm

; Increment the row byte; a result at or above the regional row count advances the group.
IncListEnd:
    ld a, [wListEndRow]
    inc a
    ld [wListEndRow], a
    cp UsListPageRows
    ret c

    xor a
    ld [wListEndRow], a
    ld a, [wListMax]
    inc a
    ld [wListMax], a
    ret
; END MODULE list_end_inc.asm
; BEGIN MODULE c1_refresh.asm
; Refresh the Case I scene and apply scene-specific object presence changes.
RefreshC1:

    ld a, [wSceneId]
    cp C1SceneAlligatorShotView
    jr z, C1RefreshShowEffect

    cp C1SceneCellarRackPassageOpen
    jr nz, C1RefreshReload

    ld a, [wItemId]
    cp $06
    jr nz, C1RefreshReload

; Use diagonal stripes to redraw the special scene before applying presence changes.
C1RefreshShowEffect:

jr_002_69a3:
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    jr C1RefreshApplyPresence

; Reload the ordinary scene before applying presence changes.
C1RefreshReload:

jr_002_69ad:
    call ReloadScene

; Submit the map queue and select the scene-specific presence update.
C1RefreshApplyPresence:

jr_002_69b0:
    call SubmitMapQueue
    ld a, [wSceneId]
    cp C1SceneStartStallDoorClosed
    jr nz, C1RefreshScene01

    ld a, C1ObjectCoat
    call SetObjPresent
    call RefreshObjs
    ld a, C1ObjectGun1
    call SetObjPresent
    call RefreshObjs
    jr C1RefreshDone

; In scene $01, clear presence for the coat and gun one.
C1RefreshScene01:

jr_002_69cc:
    cp C1SceneStartStallDoorOpen
    jr nz, C1RefreshScene12

    ld a, C1ObjectCoat
    call ClearObjPresent
    call RefreshObjs
    ld a, C1ObjectGun1
    call ClearObjPresent
    call RefreshObjs
    jr C1RefreshDone

; In scene $12, queue the tile-$70 overlay and refresh objects.
C1RefreshScene12:

jr_002_69e2:
    cp C1SceneCellarRackPassageClosed
    jr nz, C1RefreshScene13

    ld bc, $98cf
    ld hl, C1ObjTile70
    call QueueTileRect
    call SubmitMapQueue
    call RefreshObjs
    jr C1RefreshDone

; In scene $13, queue the tile-$73 overlay and refresh objects.
C1RefreshScene13:

jr_002_69f7:
    cp C1SceneCellarRackPassageOpen
    jr nz, C1RefreshScene43

    ld bc, $98cf
    ld hl, C1ObjTile73
    call QueueTileRect
    call SubmitMapQueue
    call RefreshObjs
    jr C1RefreshDone

; In scene $43, clear gag presence.
C1RefreshScene43:

jr_002_6a0c:
    cp C1SceneCarTrunkClosed
    jr nz, C1RefreshScene44

    ld a, C1ObjectGag
    call ClearObjPresent
    call RefreshObjs
    jr C1RefreshDone

; In scene $44, restore gag presence.
C1RefreshScene44:

jr_002_6a1a:
    cp C1SceneCarTrunkOpen
    jr nz, C1RefreshScene73

    ld a, C1ObjectGag
    call SetObjPresent
    call RefreshObjs
    jr C1RefreshDone

; In scene $73, restore door-shadow presence.
C1RefreshScene73:

jr_002_6a28:
    cp C1SceneAceOfficeDoorClosed
    jr nz, C1RefreshScene74

    ld a, C1ObjectAceOfficeDoorShadow
    call SetObjPresent
    call RefreshObjs
    jr C1RefreshDone

; In scene $74, clear door-shadow presence.
C1RefreshScene74:

jr_002_6a36:
    cp C1SceneAceOfficeDoorOpen
    jr nz, C1RefreshDone

    ld a, C1ObjectAceOfficeDoorShadow
    call ClearObjPresent
    call RefreshObjs
    jr C1RefreshDone

; Return after the scene-specific refresh checks.
C1RefreshDone:

jr_002_6a44:
    ret
; END MODULE c1_refresh.asm
; BEGIN MODULE c1_put_check.asm

; Reject count-backed item IDs zero, eight, and $2d through the original messages; otherwise dispatch put and retain the nested-action exit path.
CheckC1Put:


    ld a, [wItemType]
    cp $03
    jr nz, C1PutDispatchSavedSlots

    ld a, [wItemId]
    cp C1ItemCoins
    jr nz, C1PutCheckBullet1

    ld a, [wC1Coins]
    cp $00
    jr nz, C1PutCountRejected

; Show the empty-count reply and leave the nested action.
; Zero and nonzero quantities select different replies, then enter C1PutEndNested.
C1PutCountEmpty:
jr_002_6a5a:
    ld a, $29
    call ShowMsg2 ; Message Text11Message29: YOU CAN'T GET RID / OF WHAT YOU DIDN'TTAKE![END]
    ld a, C1AltTargetBypass
    call ClearObjFlag
    jr C1PutEndNested

; Check the first ammunition count for item eight.
C1PutCheckBullet1:
jr_002_6a66:
    cp C1ItemBullet1
    jr nz, C1PutCheckBullet2

    ld a, [wBullet1Count]
    cp $00
    jr nz, C1PutCountRejected

    jr C1PutCountEmpty

; Check the second ammunition count for item $2d.
C1PutCheckBullet2:
jr_002_6a73:
    cp C1ItemBullet2
    jr nz, C1PutDispatchSavedSlots

    ld a, [wBullet2Count]
    cp $00
    jr z, C1PutCountEmpty

; Reject placing a count-backed item whose count is nonzero.
C1PutCountRejected:
jr_002_6a7e:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    ld a, $7d
    call ShowMsg2 ; Message Text11Message7D: HOLD ON![PAGE] / IF YOU DO THAT, / IT MAY CAUSE YOU / TROUBLE LATER.[END]
    jr C1PutEndNested

; Save selection scratch values around the put dispatcher.
; Only the low bytes are saved; this wrapper does not restore their high bytes.
C1PutDispatchSavedSlots:
jr_002_6a8a:
    ldh a, [hChangePos]
    push af
    ldh a, [hItemSlot]
    push af
    ld a, [wStateResult]
    and $ef
    ld [wStateResult], a
    call DispatchC1Put
    ld a, C1AltTargetBypass
    call ClearObjFlag
    pop af
    ldh [hItemSlot], a
    pop af
    ldh [hChangePos], a
    ld a, [wStateResult]
    and $10
    jr nz, C1PutEndNested

    ret


; Clear the nested-action result bit and return through EndNestedAction.
C1PutEndNested:
jr_002_6aae:
    ld a, [wStateResult]
    and $ef
    ld [wStateResult], a
    pop bc
    jp EndNestedAction

; Clear the result and dispatch the alternate-slot type through six put handlers.
DispatchC1Put:


Call_002_6aba:
    call ClearResult
    ld a, [wAltSlot]
    rst RST_00

C1PutCalls:
    dw RejectC1Put
    dw RejectC1Put
    dw PutC1Group
    dw DropC1ItemObj
    dw DropC1PropObj
    dw RejectC1Put

; Show message $13 through stream zero and return.
RejectC1Put:

    ld a, $13
    call ShowMsg0 ; Message Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    ret

; Accept alternate ID four immediately; otherwise scan seven group bytes for $ff using the original scratch high byte and jump to WriteC1Group when found.
PutC1Group:


    ld a, [wAltSlot+1]
    cp C1DisposalDeepSewer
    jr nz, C1PutFindGroupSlot

    call SetResult
    ret


; Calculate the group offset before scanning its seven slots.
; Offsets zero through six are payload bytes here; Case II uses a separate header layout.
C1PutFindGroupSlot:
jr_002_6ade:
    add a
    add a
    add a
    ldh [hChangePos], a
    ld e, $00

; Find an empty group byte while retaining the original scratch high byte.
C1PutGroupSlotLoop:
jr_002_6ae5:
    ld bc, wGroupData
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $ff
    jp z, WriteC1Group

    ld d, a
    ldh a, [hChangePos]
    inc a
    ldh [hChangePos], a
    ld a, d
    ld a, e
    inc a
    ld e, a
    cp C1GroupStoreBytes
    jr c, C1PutGroupSlotLoop

    ld a, $76
    call ShowMsg2 ; Message Text11Message76: THE WASTEBASKET / IS FULL.[PAGE] / IT WON'T HOLD / ANYMORE.[END]
    ld a, [wStateResult]
    or $10
    ld [wStateResult], a
    ret
; END MODULE c1_put_check.asm
; BEGIN MODULE c1_put_finish.asm

; Update first-slot item/property flags and attributes, remove its list entry, show message five with its name, and clear the result.
; Flag/attribute changes precede deletion; the displayed name is read after redraw.
FinishC1Put:


    ld a, [wItemType]
    cp $03
    jr nz, C1FinishPutProperty

    ld a, [wItemId]
    call ClearItemFlag
    ld a, [wOpAttr]
    and OpAttrBit0ClearMask
    or OpAttrBit1Mask
    ld [wOpAttr], a
    ld a, [wItemId]
    call SetItemState
    jr C1FinishPutList

; Clear property-four bit zero and set bit one for the placed property.
C1FinishPutProperty:
jr_002_6b30:
    ld a, [wItemId]
    call ClearProp4Bit0
    ld a, [wOpAttr]
    and OpAttrBit0ClearMask
    or OpAttrBit1Mask
    ld [wOpAttr], a
    ld a, [wItemId]
    call SetProp4Bit1

; Remove the placed item from the selected list and show its name.
C1FinishPutList:
jr_002_6b46:
    ld a, [wSelMode]
    ld [wChangeMode], a
    ld a, [wSelRow]
    ld [wListRow], a
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a
    call DropListEntry
    call RefreshLists
    call DecListEnd
    ld a, [wSelName]
    ld [wTextName0], a
    ld a, $05
    call ShowMsg2 ; Message Text11Message05: YOU DISCARD THE / [OBJECT_WRAM:37C5].[END]
    call ClearResult
    ret
; END MODULE c1_put_finish.asm
; BEGIN MODULE c1_put_object.asm

; Remove the first-slot list entry and item flag, show the hit object and message $58, and retain the item-$2c flag exception.
; The coordinate drop and redraw run before primary item/attribute writes.
DropC1ItemObj:


    ld a, [wSelMode]
    ld [wChangeMode], a
    ld a, [wSelRow]
    ld [wListRow], a
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a
    call DropListEntry
    call RefreshLists
    call DecListEnd
    ld a, [wItemId]
    call ClearItemFlag
    ld a, [wOpAttr]
    and OpAttrBit0ClearMask
    ld [wOpAttr], a
    ld a, [wHitObj]
    call SetObjVisible
    call RefreshObjs
    ld a, $58
    call ShowMsg2 ; Message Text11Message58: YOU PUT IT BACK / WHERE YOU GOT IT.[END]
    call ClearResult
    ld a, [wItemId]
    cp C1ItemGag
    ret nz

    ld a, C1GagRemoved
    call ClearObjFlag
    ret

; Remove the first-slot list entry and property-four bit zero, show the hit object and message $58, then clear the result.
; This clears bit zero of the post-redraw attribute byte and retains its other bits.
DropC1PropObj:


    ld a, [wSelMode]
    ld [wChangeMode], a
    ld a, [wSelRow]
    ld [wListRow], a
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a
    call DropListEntry
    call RefreshLists
    call DecListEnd
    ld a, [wItemId]
    call ClearProp4Bit0
    ld a, [wOpAttr]
    and OpAttrBit0ClearMask
    ld [wOpAttr], a
    ld a, [wHitObj]
    call SetObjVisible
    call RefreshObjs
    ld a, $58
    call ShowMsg2 ; Message Text11Message58: YOU PUT IT BACK / WHERE YOU GOT IT.[END]
    call ClearResult
    ret
; END MODULE c1_put_object.asm
; BEGIN MODULE c1_obj.asm
; Dispatch the room record rule in Case I; Case II returns immediately.
C1ObjRule:

    ld a, [wCaseId]
    cp $00
    ret nz

    ld a, [wObjRule]
    and $07
    rst RST_00

C1ObjRules:
    dw C1ObjSwap, C1Rule1, C1Rule2, C1ObjOnly, C1Rule4

; Tail transfer: SkipRoomObj removes this call from the stack.
; Tail-call SkipRoomObj through the original stack-removing path.
C1ObjSkipRoom:
jr_002_6c0a:
    jp SkipRoomObj


    ret

; Rule 0: select the open spigot object in the cellar, otherwise check the scene replacement.
C1ObjSwap:

    ld a, [wRoomId]
    cp C1RoomIdCellar
    jr nz, C1ObjSwapSceneCheck

    ld a, C1SpigotOpen
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1ObjSpigotReturn

    ld a, C1ObjectCellarSpigotOpen
    ld [wDrawObj], a

; Return after the room-six spigot object selection.
C1ObjSpigotReturn:
jr_002_6c26:
    ret


; Check the scene-specific replacement outside room six.
C1ObjSwapSceneCheck:
jr_002_6c27:
    call SwapSceneObj ; Always returns with result bit 0 clear.
    ld a, [wStateResult]
    and $01
    ret z

    jr C1ObjSkipRoom

C1Rule2:
    ret

; Replace the scene-$73 door-shadow object while the shadow-shot flag is clear.
SwapSceneObj:

Call_002_6c33:
    call ClearResult
    ld a, [wDrawObj]
    cp C1ObjectAceOfficeDoorShadow
    ret nz

    ld a, [wSceneId]
    cp C1SceneAceOfficeDoorClosed
    ret nz

    ld a, C1ShadowShot
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1SwapSceneObjDone

    ld a, C1ObjectAceOfficeUnshotShadow
    ld [wDrawObj], a

; Clear the result after the scene-$73 object replacement check.
C1SwapSceneObjDone:
jr_002_6c53:
    call ClearResult
    ret

C1Rule1:
    ret

; Rule 3: skip the gag object unless the current scene is $44.
C1ObjOnly:

    ld a, [wDrawObj]
    cp C1ObjectGag
    ret nz

    ld a, [wSceneId]
    cp C1SceneCarTrunkOpen
    ret z

    jr C1ObjSkipRoom

C1Rule4:
    ret
; END MODULE c1_obj.asm

C1ObjTile73:
    db $01, $01, $73

C1ObjTile70:
    db $01, $01, $70
; BEGIN MODULE c1_action.asm

; Read the Case I action code for wOpClass and wSelAction.
PickC1Action:
    ld a, [wOpClass]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C1ActionRows
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld b, [hl]
    ld a, [wSelAction]
    ld l, a
    ld h, $00
    add hl, bc
    ld a, [hl]
    ld [wActionCode], a
    ret

; Ordinary columns 0-8: look, open, use, put, take, close, hit, talk, move.
C1ActionRows:
    dw C1Act00
    dw C1Act01
    dw C1Act02
    dw C1Act03
    dw C1Act04
    dw C1Act05

C1Act00:
    db $00, $ff, $03, $ff, $ff, $ff, $02, $01, $ff, $ff, $ff

C1Act01:
    db $00, $01, $03, $ff, $ff, $02, $ff, $ff, $ff, $ff, $ff

C1Act02:
    db $00, $01, $03, $ff, $ff, $02, $ff, $ff, $ff, $ff, $ff

C1Act03:
    db $00, $ff, $03, $02, $01, $ff, $ff, $ff, $ff, $ff, $ff

C1Act04:
    db $00, $01, $05, $04, $03, $02, $ff, $ff, $ff, $ff, $ff

C1Act05:
    db $00, $01, $ff, $ff, $ff, $02, $ff, $ff, $03, $ff, $ff
; END MODULE c1_action.asm
; BEGIN MODULE c1_fallback.asm

; Try the three Case I special rules before selecting a fallback reply.
FallbackC1:
    call CheckC1Rooms
    ld a, [wStateResult]
    and $01
    ret nz

    call CheckC1Op12
    ld a, [wStateResult]
    and $01
    ret nz

    call CheckC1Op3f
    ld a, [wStateResult]
    and $01
    ret nz

    ld a, [wOpClass]
    add a
    ld c, a
    ld b, $00
    ld hl, C1ReplyRows
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl]
    ld b, a
    ld a, [wSelAction]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    inc hl
    ld a, [hl-]
    cp $ff
    jr nz, C1FallbackReplyDispatch

    ret


; Save the reply pointer and dispatch its message stream selector.
C1FallbackReplyDispatch:
jr_002_6d0e:
    push hl
    rst RST_00

C1ReplyCalls:
    dw C1Reply0
    dw C1Reply1
    dw C1Reply2

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 0.
C1Reply0:
    pop hl
    ld a, [hl]
    call ShowMsg0
    ret

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 1.
C1Reply1:


    pop hl
    ld a, [hl]
    call ShowMsg1
    ret

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 2.
C1Reply2:


    pop hl
    ld a, [hl]
    call ShowMsg2
    ret
; END MODULE c1_fallback.asm
INCLUDE "c1_rules.asm"
; BEGIN MODULE c1_reply.asm

C1ReplyRows:
    dw C1Rep00
    dw C1Rep01
    dw C1Rep02
    dw C1Rep03
    dw C1Rep04
    dw C1Rep05

C1Rep00:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $13, $00 ; Fallback action SelActionOpen: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $13, $00 ; Fallback action SelActionPut: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $16, $00 ; Fallback action SelActionTake: Text0CMessage16: YOU CAN'T TAKE IT.[END]
    db $37, $02 ; Fallback action SelActionClose: Text11Message37: YOU CAN'T DO THAT / HERE.[END]
    db $ff, $ff ; Fallback action SelActionHit: script; no table reply
    db $ff, $ff ; Fallback action SelActionTalk: script; no table reply
    db $14, $00 ; Fallback action SelActionMove: Text0CMessage14: YOU CAN'T DO THAT.[END]
    db $13, $00 ; Fallback action $09: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C1Rep01:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $13, $00 ; Fallback action SelActionPut: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $16, $00 ; Fallback action SelActionTake: Text0CMessage16: YOU CAN'T TAKE IT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $7d, $00 ; Fallback action SelActionHit: Text0CMessage7D: NOTHING SEEMED TO / HAPPEN.[END]
    db $1b, $00 ; Fallback action SelActionTalk: Text0CMessage1B: WHO ARE YOU / SPEAKING TO?[END]
    db $13, $00 ; Fallback action SelActionMove: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $13, $00 ; Fallback action $09: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C1Rep02:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $13, $00 ; Fallback action SelActionPut: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $16, $00 ; Fallback action SelActionTake: Text0CMessage16: YOU CAN'T TAKE IT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $7d, $00 ; Fallback action SelActionHit: Text0CMessage7D: NOTHING SEEMED TO / HAPPEN.[END]
    db $1b, $00 ; Fallback action SelActionTalk: Text0CMessage1B: WHO ARE YOU / SPEAKING TO?[END]
    db $13, $00 ; Fallback action SelActionMove: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $13, $00 ; Fallback action $09: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C1Rep03:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $14, $00 ; Fallback action SelActionOpen: Text0CMessage14: YOU CAN'T DO THAT.[END]
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $ff, $ff ; Fallback action SelActionPut: script; no table reply
    db $ff, $ff ; Fallback action SelActionTake: script; no table reply
    db $13, $00 ; Fallback action SelActionClose: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $1a, $00 ; Fallback action SelActionHit: Text0CMessage1A: WHAM! YOUR HAND / IMPACTS WITH A / SHARP STAB OF PAINAND THEN GOES / NUMB...
    db $13, $00 ; Fallback action SelActionTalk: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $13, $00 ; Fallback action SelActionMove: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $14, $00 ; Fallback action $09: Text0CMessage14: YOU CAN'T DO THAT.[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C1Rep04:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $ff, $ff ; Fallback action SelActionPut: script; no table reply
    db $ff, $ff ; Fallback action SelActionTake: script; no table reply
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $1a, $00 ; Fallback action SelActionHit: Text0CMessage1A: WHAM! YOUR HAND / IMPACTS WITH A / SHARP STAB OF PAINAND THEN GOES / NUMB...
    db $1b, $00 ; Fallback action SelActionTalk: Text0CMessage1B: WHO ARE YOU / SPEAKING TO?[END]
    db $13, $00 ; Fallback action SelActionMove: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $13, $00 ; Fallback action $09: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C1Rep05:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: silent fallback; no table reply
    db $13, $00 ; Fallback action SelActionPut: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $16, $00 ; Fallback action SelActionTake: Text0CMessage16: YOU CAN'T TAKE IT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $1a, $00 ; Fallback action SelActionHit: Text0CMessage1A: WHAM! YOUR HAND / IMPACTS WITH A / SHARP STAB OF PAINAND THEN GOES / NUMB...
    db $13, $00 ; Fallback action SelActionTalk: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action SelActionMove: script; no table reply
    db $13, $00 ; Fallback action $09: Text0CMessage13: WHAT DO YOU THINK / YOU ARE DOING?[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply
; END MODULE c1_reply.asm
; BEGIN MODULE c1_effect.asm

; Preserve AF and both scratch index low bytes, hide text, run the case-one effect, restore its view, and replay the saved audio byte.
; Submit the saved state byte unchanged, including its base-reload bit.
PlayC1Effect:
    push af
    ldh a, [hItemSlot]
    push af
    ldh a, [hChangePos]
    push af
    ld a, [wAudioState]
    push af
    call HideTextWindow
    call SaveC1FxScene
    call DispatchC1Fx
    call RestoreC1FxView
    pop af
    call PlayAudio
    pop af
    ldh [hChangePos], a
    pop af
    ldh [hItemSlot], a
    pop af
    ret
; END MODULE c1_effect.asm
; BEGIN MODULE c1_fx_core.asm
; --- c1_fx_scenes.asm ---

C1FxScenes:
    db C1SceneSlotMachine ; C1FxIdSlots ($00)
    db C1SceneHitman ; C1FxIdDogMemory ($01)
    db C1SceneHitman ; C1FxIdMotherMemory ($02)
    db C1SceneHitman ; C1FxIdPriestMemory ($03)
    db C1SceneHitmanAlt ; C1FxIdSuzyMemory ($04)
    db C1SceneHitman ; C1FxIdMirrorReflection ($05)
    db C1SceneSocko ; C1FxIdImpact ($06)
    db C1SceneBlam ; C1FxIdGunshot ($07)
    db C1SceneBoom ; C1FxIdExplosion ($08)
    db C1SceneHitmanAlt ; C1FxIdSnapshot ($09)
    db C1SceneHitman ; C1FxIdPosterUncertain ($0a)
    db C1SceneHitmanAlt ; C1FxIdPosterRecognized ($0b)
    db C1SceneRobbingMugger ; C1FxIdRobbingMugger ($0c)
    db C1SceneArmedWoman ; C1FxIdArmedWomanEncounter ($0d)
    db C1SceneAlligatorEncounter ; C1FxIdAlligatorEncounter ($0e)
    db C1SceneBumEncounter ; C1FxIdBumEncounter ($0f)
    db C1SceneMuggerJoeStreet ; C1FxIdMuggerJoeStreet ($10)
    db C1SceneMuggerNewsstand ; C1FxIdMuggerNewsstand ($11)
    db C1SceneMuggerGunShopStreet ; C1FxIdMuggerGunShopStreet ($12)
    db C1SceneMuggerPeoria ; C1FxIdMuggerPeoria ($13)
    db C1SceneHandcuffs ; C1FxIdArrest ($14)
    db C1SceneAceGrave ; C1FxIdDefeat ($15)
    db C1SceneArmedWomanPortrait ; C1FxIdArmedWomanFires ($16)
    db C1SceneAceClearedNewspaper ; C1FxIdCaseSolved ($17)
    db C1SceneHitman ; C1FxIdHeadacheUpstairs ($18)
    db C1SceneHitman ; C1FxIdHeadacheOffice ($19)
    db C1SceneHitman ; C1FxIdRubberDuckMemory ($1a)

; --- c1_fx_dispatch.asm ---

; Dispatch the current scene effect index through the original twenty-seven-entry table.
DispatchC1Fx:

Call_002_6f73:
    ld a, [wFxId]
    rst RST_00

C1FxCalls:
    dw C1FxPlaySlots ; C1FxIdSlots ($00)
    dw C1FxObj ; C1FxIdDogMemory ($01)
    dw C1FxObj ; C1FxIdMotherMemory ($02)
    dw C1FxObj ; C1FxIdPriestMemory ($03)
    dw C1FxObj ; C1FxIdSuzyMemory ($04)
    dw C1FxObj ; C1FxIdMirrorReflection ($05)
    dw C1FxImpact ; C1FxIdImpact ($06)
    dw C1FxGunshot ; C1FxIdGunshot ($07)
    dw C1FxExplosion ; C1FxIdExplosion ($08)
    dw C1FxShowSnapshot ; C1FxIdSnapshot ($09)
    dw C1FxObjAlt ; C1FxIdPosterUncertain ($0a)
    dw C1FxObjAlt ; C1FxIdPosterRecognized ($0b)
    dw C1FxNone ; C1FxIdRobbingMugger ($0c)
    dw C1FxNone ; C1FxIdArmedWomanEncounter ($0d)
    dw C1FxNone ; C1FxIdAlligatorEncounter ($0e)
    dw C1FxNone ; C1FxIdBumEncounter ($0f)
    dw C1FxNone ; C1FxIdMuggerJoeStreet ($10)
    dw C1FxNone ; C1FxIdMuggerNewsstand ($11)
    dw C1FxNone ; C1FxIdMuggerGunShopStreet ($12)
    dw C1FxNone ; C1FxIdMuggerPeoria ($13)
    dw C1FxNone ; C1FxIdArrest ($14)
    dw C1FxNone ; C1FxIdDefeat ($15)
    dw C1FxNone ; C1FxIdArmedWomanFires ($16)
    dw C1FxCaseSolved ; C1FxIdCaseSolved ($17)
    dw C1FxObj ; C1FxIdHeadacheUpstairs ($18)
    dw C1FxObj ; C1FxIdHeadacheOffice ($19)
    dw C1FxObj ; C1FxIdRubberDuckMemory ($1a)

; --- c1_fx_handlers.asm ---

; Play cue zero, then run the slot-machine game.
C1FxPlaySlots:
C1FxInit:
    xor a
    call PlayAudio
    call PlayC1Slots
    ret

; Play cue $0b, display the effect object and message with the original waits, then clear the object.
C1FxObj:


    ld a, $0b
    call PlayAudio
    call DrawC1FxObj
    ld a, $78
    call WaitTicks
    call ShowC1FxMsg
    ld a, $3c
    call WaitTicks
    call ClearC1FxObj
    ret

; Play cue zero, wait sixteen ticks, play cue $20, and wait ninety ticks.
C1FxImpact:
C1FxCue20:


Jump_002_6fce:
    xor a
    call PlayAudio
    ld a, $10
    call WaitTicks
    ld a, $20
    call PlayAudio
    ld a, $5a
    call WaitTicks
    ret

; Play cue zero, wait sixteen ticks, play cue $1a, and wait ninety ticks.
C1FxGunshot:
C1FxCue1A:


Jump_002_6fe2:
    xor a
    call PlayAudio
    ld a, $10
    call WaitTicks
    ld a, $1a
    call PlayAudio
    ld a, $5a
    call WaitTicks
    ret

; Play cue zero, wait sixteen ticks, play cue $1f, and wait one hundred eighty ticks.
C1FxExplosion:
C1FxCue1F:


Jump_002_6ff6:
    xor a
    call PlayAudio
    ld a, $10
    call WaitTicks
    ld a, $1f
    call PlayAudio
    ld a, $b4
    call WaitTicks
    ret

; Show the snapshot object; check revealed-memo, then Sternwood-view flags. Only the default branch clears it.
C1FxShowSnapshot:
C1FxFlags:


    ld a, $0b
    call PlayAudio
    call DrawC1FxObj
    ld a, $78
    call WaitTicks
    ld a, C1MemoWritingRevealed
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1FxRevealedMemoReply

    ld a, C1SternwoodViewShown
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1FxSternwoodReply

    ld a, C1FxMsgSnapshotDefault
    call ShowText1
    call ClearC1FxObj
    ld a, $3c
    call WaitTicks
    ret


; Show the alternate effect text for the Sternwood-view flag.
C1FxSternwoodReply:
jr_002_703d:
    ld a, C1FxMsgSnapshotSternwood
    call ShowText2
    ld a, $3c
    call WaitTicks
    ret


; Show the enough-seen reply selected by the revealed-memo flag without clearing the object.
C1FxRevealedMemoReply:
jr_002_7048:
    ld a, C1FxMsgSnapshotEnoughSeen
    call ShowText2
    ld a, $3c
    call WaitTicks
    ret

; Retain the second effect-object/message sequence with cue $0b and its original waits.
C1FxObjAlt:


    ld a, $0b
    call PlayAudio
    call DrawC1FxObj
    ld a, $78
    call WaitTicks
    call ShowC1FxMsg
    ld a, $3c
    call WaitTicks
    call ClearC1FxObj

; Return immediately; this entry also ends the preceding object effect.
C1FxNone:
    ret

; Retain the $ff object reads, show the message and certificate scene, then continue to the closing text.
C1FxCaseSolved:
C1FxFinal:


Call_002_706c:
    call DrawC1FxObj
    ld a, $78
    call WaitTicks
    call ShowC1FxMsg
    ld a, $3c
    call WaitTicks
    call ClearC1FxObj
    ld a, C1SceneAceInvestigationCertificate
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    call DrawC1FxObj
    ld a, $78
    call WaitTicks
    ld a, C1FxMsgCaseSolvedClosing
    call ShowText2
    ld a, $78
    call WaitTicks
    call C1AfterFxCall
    ret

; --- c1_fx_obj.asm ---

; Select the effect object and its case-one position, build one terminated object record, draw it, and submit OAM.
; The $ff entry still indexes C1ObjPos; DrawObjSprite also has a later $ff guard.
DrawC1FxObj:


Call_002_70a2:
    ld a, [wFxId]
    ld c, a
    ld b, $00
    ld hl, C1FxObjs
    add hl, bc
    ld a, [hl]
    ld [wC1FxObj], a
    ld [wObjList+2], a
    ld a, [wC1FxObj]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C1ObjPos
    add hl, bc
    ld a, [hl+]
    ld [wObjList], a
    ld a, [hl]
    ld [wObjList+1], a
    ld a, $ff
    ld [wObjList+3], a
    call DrawRoomObjs
    call SubmitOam
    ret

; Read and discard the effect object ID, set the object list start to $ff, and redraw it.
ClearC1FxObj:


Call_002_70d2:
    ld a, [wFxId]
    ld c, a
    ld b, $00
    ld hl, C1FxObjs
    add hl, bc
    ld a, [hl]
    ld a, $ff
    ld [wObjList], a
    call DrawRoomObjs
    ret

C1FxObjs:
    db C1FxObjectSkipSprite ; C1FxIdSlots ($00)
    db C1FxObjectDogMemory ; C1FxIdDogMemory ($01)
    db C1FxObjectMotherMemory ; C1FxIdMotherMemory ($02)
    db C1FxObjectPriestMemory ; C1FxIdPriestMemory ($03)
    db C1FxObjectSuzyMemory ; C1FxIdSuzyMemory ($04)
    db C1FxObjectQuestionMark ; C1FxIdMirrorReflection ($05)
    db C1FxObjectSkipSprite ; C1FxIdImpact ($06)
    db C1FxObjectSkipSprite ; C1FxIdGunshot ($07)
    db C1FxObjectSkipSprite ; C1FxIdExplosion ($08)
    db C1FxObjectSnapshotPortrait ; C1FxIdSnapshot ($09)
    db C1FxObjectBoxerPortrait ; C1FxIdPosterUncertain ($0a)
    db C1FxObjectAcePortrait ; C1FxIdPosterRecognized ($0b)
    db C1FxObjectSkipSprite ; C1FxIdRobbingMugger ($0c)
    db C1FxObjectSkipSprite ; C1FxIdArmedWomanEncounter ($0d)
    db C1FxObjectSkipSprite ; C1FxIdAlligatorEncounter ($0e)
    db C1FxObjectSkipSprite ; C1FxIdBumEncounter ($0f)
    db C1FxObjectSkipSprite ; C1FxIdMuggerJoeStreet ($10)
    db C1FxObjectSkipSprite ; C1FxIdMuggerNewsstand ($11)
    db C1FxObjectSkipSprite ; C1FxIdMuggerGunShopStreet ($12)
    db C1FxObjectSkipSprite ; C1FxIdMuggerPeoria ($13)
    db C1FxObjectSkipSprite ; C1FxIdArrest ($14)
    db C1FxObjectSkipSprite ; C1FxIdDefeat ($15)
    db C1FxObjectSkipSprite ; C1FxIdArmedWomanFires ($16)
    db C1FxObjectSkipSprite ; C1FxIdCaseSolved ($17)
    db C1FxObjectQuestionMark ; C1FxIdHeadacheUpstairs ($18)
    db C1FxObjectQuestionMark ; C1FxIdHeadacheOffice ($19)
    db C1FxObjectQuestionMark ; C1FxIdRubberDuckMemory ($1a)

; --- c1_fx_msg.asm ---

; Select the effect message record with an eight-bit doubled index and dispatch its stream selector while saving the message pointer.
ShowC1FxMsg:

Call_002_7101:
    ld a, [wFxId]
    sla a
    ld c, a
    ld b, $00
    ld hl, C1FxMsgs+1
    add hl, bc
    ld a, [hl-]
    push hl
    rst RST_00

C1FxMsgCalls:
    dw C1FxMsg0, C1FxMsg1, C1FxMsg2

; Pop the saved message pointer and show its byte through message stream zero.
C1FxMsg0:
    pop hl
    ld a, [hl]
    call ShowMsg0
    ret

; Pop the saved message pointer and show its byte through message stream one.
C1FxMsg1:


    pop hl
    ld a, [hl]
    call ShowMsg1
    ret

; Pop the saved message pointer and show its byte through message stream two.
C1FxMsg2:


    pop hl
    ld a, [hl]
    call ShowMsg2
    ret

; --- c1_fx_msgdata.asm ---

; Message ID, stream selector (zero, one, or two).
C1FxMsgs:
    db $00, $00 ; C1FxIdSlots ($00)
    db C1FxMsgDogMemory, $01 ; C1FxIdDogMemory ($01)
    db C1FxMsgMotherMemory, $01 ; C1FxIdMotherMemory ($02)
    db C1FxMsgPriestMemory, $01 ; C1FxIdPriestMemory ($03)
    db C1FxMsgSuzyMemory, $01 ; C1FxIdSuzyMemory ($04)
    db C1FxMsgMirrorReflection, $00 ; C1FxIdMirrorReflection ($05)
    db $00, $00 ; C1FxIdImpact ($06)
    db $00, $00 ; C1FxIdGunshot ($07)
    db $00, $00 ; C1FxIdExplosion ($08)
    db $00, $00 ; C1FxIdSnapshot ($09)
    db C1FxMsgPosterUncertain, $02 ; C1FxIdPosterUncertain ($0a)
    db C1FxMsgPosterRecognized, $02 ; C1FxIdPosterRecognized ($0b)
    db $00, $00 ; C1FxIdRobbingMugger ($0c)
    db $00, $00 ; C1FxIdArmedWomanEncounter ($0d)
    db $00, $00 ; C1FxIdAlligatorEncounter ($0e)
    db $00, $00 ; C1FxIdBumEncounter ($0f)
    db $00, $00 ; C1FxIdMuggerJoeStreet ($10)
    db $00, $00 ; C1FxIdMuggerNewsstand ($11)
    db $00, $00 ; C1FxIdMuggerGunShopStreet ($12)
    db $00, $00 ; C1FxIdMuggerPeoria ($13)
    db $00, $00 ; C1FxIdArrest ($14)
    db $00, $00 ; C1FxIdDefeat ($15)
    db $00, $00 ; C1FxIdArmedWomanFires ($16)
    db C1FxMsgCaseSolved, $01 ; C1FxIdCaseSolved ($17)
    db C1FxMsgHeadacheUpstairs, $01 ; C1FxIdHeadacheUpstairs ($18)
    db C1FxMsgHeadacheOffice, $00 ; C1FxIdHeadacheOffice ($19)
    db C1FxMsgRubberDuckMemory, $01 ; C1FxIdRubberDuckMemory ($1a)

; --- c1_fx_select.asm ---

; Save the current scene, select the indexed case-one effect scene, and clear the object list.
SaveC1FxScene:

    ld a, [wSceneId]
    ld [wFxScene], a
    ld a, [wFxId]
    cp C1FxIdImpact
    jr z, ReloadC1FxScene

    cp C1FxIdGunshot
    jr z, ReloadC1FxScene

    cp C1FxIdExplosion
    jr z, ReloadC1FxScene

    ld e, a
    ld d, $00
    ld hl, C1FxScenes
    add hl, de
    ld a, [hl]
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    ld a, $ff
    ld [wObjList], a
    ret

; Save the current scene and select the indexed end-effect scene through the original alternate entry.
SelectC1FxScene:


Call_002_718c:
    ld a, [wSceneId]
    ld [wFxScene], a
    ld a, [wFxId]
    cp C1FxIdImpact
    jr z, ReloadC1FxScene

    cp C1FxIdGunshot
    jr z, ReloadC1FxScene

    cp C1FxIdExplosion
    jr z, ReloadC1FxScene

    ld e, a
    ld d, $00
    ld hl, C1FxScenes
    add hl, de
    ld a, [hl]
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    ld a, $ff
    ld [wObjList], a
    ret

; Select the effect scene with ReloadScene for indices six, seven, and eight, then clear the object list.
ReloadC1FxScene:


jr_002_71ba:
    ld e, a
    ld d, $00
    ld hl, C1FxScenes
    add hl, de
    ld a, [hl]
    ld [wSceneId], a
    call ReloadScene
    ld a, $ff
    ld [wObjList], a
    ret
; END MODULE c1_fx_core.asm
; BEGIN MODULE c1_effect_end.asm

; Preserve AF and both scratch index low bytes, hide text, run the case-one end effect, and wait sixty ticks.
FinishC1Effect:


Call_002_71ce:
    push af
    ldh a, [hItemSlot]
    push af
    ldh a, [hChangePos]
    push af
    call HideTextWindow
    call SelectC1FxScene
    call DispatchC1FxEnd
    ld a, $3c
    call WaitTicks
    pop af
    ldh [hChangePos], a
    pop af
    ldh [hItemSlot], a
    pop af
    ret

; Restore the saved scene ID, set scene effect six, redraw it, and refresh room objects.
RestoreC1FxView:


Call_002_71eb:
    ld a, [wFxScene]
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    call RefreshObjs
    ret
; END MODULE c1_effect_end.asm
; BEGIN MODULE c1_fx_end.asm

; Dispatch the current effect index through the original twenty-seven-entry end table.
DispatchC1FxEnd:


Call_002_71fd:
    ld a, [wFxId]
    rst RST_00

C1FxEndCalls:
    dw C1FxEndNone ; C1FxIdSlots ($00)
    dw C1FxEndNone ; C1FxIdDogMemory ($01)
    dw C1FxEndNone ; C1FxIdMotherMemory ($02)
    dw C1FxEndNone ; C1FxIdPriestMemory ($03)
    dw C1FxEndNone ; C1FxIdSuzyMemory ($04)
    dw C1FxEndNone ; C1FxIdMirrorReflection ($05)
    dw C1FxEndImpact ; C1FxIdImpact ($06)
    dw C1FxEndGunshot ; C1FxIdGunshot ($07)
    dw C1FxEndExplosion ; C1FxIdExplosion ($08)
    dw C1FxEndSkip ; C1FxIdSnapshot ($09)
    dw C1FxEndSkip ; C1FxIdPosterUncertain ($0a)
    dw C1FxEndSkip ; C1FxIdPosterRecognized ($0b)
    dw C1FxEndSkip ; C1FxIdRobbingMugger ($0c)
    dw C1FxEndSkip ; C1FxIdArmedWomanEncounter ($0d)
    dw C1FxEndSkip ; C1FxIdAlligatorEncounter ($0e)
    dw C1FxEndSkip ; C1FxIdBumEncounter ($0f)
    dw C1FxEndSkip ; C1FxIdMuggerJoeStreet ($10)
    dw C1FxEndSkip ; C1FxIdMuggerNewsstand ($11)
    dw C1FxEndSkip ; C1FxIdMuggerGunShopStreet ($12)
    dw C1FxEndSkip ; C1FxIdMuggerPeoria ($13)
    dw C1FxEndArrestAudio ; C1FxIdArrest ($14)
    dw C1FxEndDefeatAudio ; C1FxIdDefeat ($15)
    dw C1FxEndSkip ; C1FxIdArmedWomanFires ($16)
    dw C1FxEndCaseSolved ; C1FxIdCaseSolved ($17)
    dw C1FxEndSkip ; C1FxIdHeadacheUpstairs ($18)
    dw C1FxEndSkip ; C1FxIdHeadacheOffice ($19)
    dw C1FxEndSkip ; C1FxIdRubberDuckMemory ($1a)

; Return immediately for the first group of effect end entries.
C1FxEndNone:
    ret

; Run the impact effect from the end table.
C1FxEndImpact:
C1FxEnd20:


    jp C1FxImpact

; Run the gunshot effect from the end table.
C1FxEndGunshot:
C1FxEnd1A:


    jp C1FxGunshot

; Run the explosion effect from the end table.
C1FxEndExplosion:
C1FxEnd1F:


    jp C1FxExplosion

; Return immediately for the second group of effect end entries.
C1FxEndSkip:


    ret

; Play cues zero and $28, wait one hundred twenty ticks, then play zero, wait one frame, and play cue four.
C1FxEndArrestAudio:
C1FxEnd28:


    xor a
    call PlayAudio
    ld a, $28
    call PlayAudio
    ld a, $78
    call WaitTicks
    xor a
    call PlayAudio
    call WaitFrame
    ld a, $04
    call PlayAudio
    ret

; Play cue four and return.
C1FxEndDefeatAudio:
C1FxEnd04:


    ld a, $04
    call PlayAudio
    ret

; Run the solved-case sequence and return.
C1FxEndCaseSolved:
C1FxEndFinal:


    call C1FxCaseSolved
    ret
; END MODULE c1_fx_end.asm
; BEGIN MODULE obj_add.asm
; Preserve HL/BC/DE while checking and appending the selected object.
AddRoomObj:


    push hl
    push bc
    push de
    call CheckRoomObj
    pop de
    pop bc
    pop hl
    ret
; Append only when both presence and visibility bits are set.
CheckRoomObj:


Call_002_7271:
    ld a, [wDrawObj]
    call ReadObjPresent
    ld a, [wStateResult]
    and $01
    ret z

    ld a, [wDrawObj]
    call ReadObjVisible
    ld a, [wStateResult]
    and $01
    ret z
; Append the selected object position and ID; advance the list write pointer.
; Write one X/Y/ID triple; the builder writes the final X=$ff terminator.
AppendRoomObj:

Call_002_7289:
    ld a, [wDrawObj]
    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wCaseId]
    cp $00
    jr nz, ObjAddCaseIIPositions

    ld bc, C1ObjPos
    jr ObjAddStorePosition

; Select the Case II object-position table.
ObjAddCaseIIPositions:
jr_002_729c:
    ld bc, C2ObjPos

; Store the selected object position and ID in the room list.
ObjAddStorePosition:
jr_002_729f:
    add hl, bc
    ld a, l
    ld [wObjPosPtr], a
    ld a, h
    ld [wObjPosPtr+1], a
    ld a, [wObjListPtr]
    ld c, a
    ld a, [wObjListPtr+1]
    ld b, a
    ld a, [hl+]
    ld [bc], a
    inc bc
    ld a, [hl+]
    ld [bc], a
    inc bc
    ld a, [wDrawObj]
    ld [bc], a
    inc bc
    ld a, c
    ld [wObjListPtr], a
    ld a, b
    ld [wObjListPtr+1], a
    ret
; END MODULE obj_add.asm
; BEGIN MODULE obj_pos_data.asm
; Case I: 81 X/Y pairs. Case II: 103 X/Y pairs.
; Bathroom positions continue to include the exported scene resource.

C1ObjPos:
    db $13, $1c, $13, $1c, $23, $0b, $52, $48, $52, $48, $40, $28, $30, $28, $38, $30
    db $58, $60, $5c, $07
jr_002_72d8:
    db $26, $18
jr_002_72da:
    db $0c, $30, $0c, $30, $0c, $30, $0e, $30, $0c, $30, $0c, $30, $14, $33, $0c
jr_002_72e9:
    db $30, $58
jr_002_72eb:
    db $60, $0f, $00, $20, $33, $26, $18, $58, $60, $44, $32, $05, $32, $60, $48, $54
jr_002_72fb:
    db $60, $5d, $62, $66, $66, $48
jr_002_7301:
    db $40, $26, $22, $1a, $36, $22, $36, $1a, $46, $22
jr_002_730b:
    db $46, $1a, $56, $22, $56, $52, $36, $5a, $36, $52, $46, $5a, $46, $52, $56, $5a
    db $56, $21, $50, $4d, $30, $04, $38, $0c
jr_002_7323:
    db $38, $14
jr_002_7325:
    db $38, $0f, $14, $1c, $16, $2b, $17, $35
jr_002_732d:
    db $18, $0e
jr_002_732f:
    db $23, $1a, $24, $2a, $24, $33, $25
jr_002_7336:
    db $08, $43, $13
jr_002_7339:
    db $42, $22, $41, $2c
jr_002_733d:
    db $40, $30, $3a, $40, $16, $30
jr_002_7343:
    db $00, $53, $14, $2c, $30, $30, $30, $00
jr_002_734b:
    db $48, $2a, $34, $48, $34, $12, $1c, $20, $1c, $20, $28, $20, $80, $20, $80, $40
    db $80, $40, $80, $60, $78, $60, $78, $10, $80, $10, $80

C2ObjPos:
Case2ObjectPositions:
    INCBIN "../../res/scene/case2/00-lucky-bath/s00-objects.positions", $0, $a
jr_002_7370:
    db $4a, $0b, $55, $5f, $69, $06, $4a, $26, $0f
jr_002_7379:
    db $2c
jr_002_737a:
    db $00, $40, $2b, $46
jr_002_737e:
    db $59, $33, $21, $32, $21, $32, $38, $3d, $38, $55, $4b, $0d, $50, $0a, $56, $07
    db $5d, $03, $01, $3d, $62, $41, $28, $08, $43, $4d, $43, $43, $43, $43, $1a, $3c
jr_002_739e:
    db $57, $30, $41, $49, $38, $4d, $38, $45, $38, $3d, $3e, $49, $60, $28, $00
jr_002_73ad:
    db $28, $20, $00, $20, $00
jr_002_73b2:
    db $20, $00
jr_002_73b4:
    db $20, $00
jr_002_73b6:
    db $20, $00
jr_002_73b8:
    db $20, $00
jr_002_73ba:
    db $20, $00
jr_002_73bc:
    db $20, $00
jr_002_73be:
    db $61, $19, $61, $39, $50
jr_002_73c3:
    db $20, $53, $4d, $0c, $30, $00
jr_002_73c9:
    db $00, $2d, $23, $00, $0a, $28, $6a, $59, $5a, $38, $51, $38, $51, $58, $4b, $57
    db $18, $58, $18, $60
jr_002_73dd:
    db $18, $60, $0e, $45, $3a
jr_002_73e2:
    db $31, $4a, $52
jr_002_73e5:
    db $5c, $25, $1e, $3f, $1e, $09
jr_002_73eb:
    db $21, $63, $21, $55, $0a, $03
jr_002_73f1:
    db $0d, $3b, $3f, $33, $37, $4a, $30, $00
jr_002_73f9:
    db $42, $5d, $55, $28, $3c, $29, $3d, $02, $37, $2a, $36, $1d, $30, $3b, $02, $46
    db $2f, $12, $11, $10, $4a, $24, $4a, $0c, $30, $0c, $30, $0c, $30, $0c, $30, $0c
    db $30, $0c, $30, $2a, $11, $58, $28, $10
jr_002_7421:
    db $20, $38
jr_002_7423:
    db $48, $20, $58, $48
jr_002_7427:
    db $38, $10, $30, $60, $40, $00, $60, $48, $50, $41, $69, $24
jr_002_7433:
    db $4a
; END MODULE obj_pos_data.asm
; BEGIN MODULE effect_obj.asm

; Set the object list pointer to wObjList, append the selected object, terminate at list offset three, and fall through to RenderObjList.
BuildEffectObj:
    ld a, $00
    ld [wObjListPtr], a

jr_002_7439:
    ld a, $c6
    ld [wObjListPtr+1], a
    call AppendRoomObj
    ld a, $ff
    ld [wObjList+3], a
; END MODULE effect_obj.asm
; BEGIN MODULE obj_render.asm
; Draw X/Y/object triples until X is $ff; subtract the sprite Y offset.
RenderObjList:
    push hl

; Start rendering the room-object list.
ObjRenderStartList:
jr_002_7447:
    push de
    push bc
    ld hl, wObjList

; Read the next X/Y/object triple, subtract the sprite scroll Y, and draw its object sprite; X $ff ends the list.
DrawNextRoomObj:

jr_002_744c:
    ld a, [hl+]
    cp $ff
    jr z, EndRoomObjDraw

    ldh [hSpriteX], a
    ld a, [hl+]
    push bc
    ld b, a
    ld a, [wSpriteScrollY]
    ld c, a
    ld a, b

; Subtract the sprite scroll offset from the object Y coordinate.
ObjRenderApplyScroll:
jr_002_745b:
    sub c
    pop bc
    ldh [hSpriteY], a
    ld a, [hl+]
    call DrawObjSprite
    jr DrawNextRoomObj

; Restore BC, DE, and HL saved by the object-list renderer.
EndRoomObjDraw:

jr_002_7465:
    pop bc
    pop de
    pop hl
    ret
; END MODULE obj_render.asm
; BEGIN MODULE sel_action.asm

; Initialize an unset action in slot zero and mark it for clearing after action completion.
InitSelAction:


    ld d, a
    ldh a, [hItemSlot]
    cp OpSlotPrimary
    ld a, d
    ret nz

    ld a, [wSelAction]
    cp $ff
    ret nz

    ld a, AutoActionResetPending
    call SetObjFlag
    ld a, [wItemType]

jr_002_747e:
    rst RST_00

SelActionCalls:
    dw SelectLookAction
    dw SelectLookAction
    dw SelectLookAction
    dw SelectLookAction
    dw SelectLookAction
    dw PickOpenOrMoveAction

; Select look for item types $00..$04.
SelectLookAction:
ClearSelAction:

jr_002_748b:
    ld a, SelActionLook
    ld [wSelAction], a
    ret

; Select open or move from the item state bit, retaining the Case I ID exception.
PickOpenOrMoveAction:
PickBitAction:


    ld a, [wCaseId]
    cp $00
    jr nz, DefaultActionReadState

    ld a, [wItemId]
    cp C1DoorIdBlueCabPeoria
    jr c, DefaultActionReadState

    cp C1DoorIdYellowCabEstate
    jr c, SelectMoveAction

; Use the selected room-state bit outside the Case I forced-action range.
DefaultActionReadState:
jr_002_74a3:
    ld a, [wItemId]
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jr nz, SelectMoveAction

    ld a, SelActionOpen
    ld [wSelAction], a
    ret


; Select move when the state bit or Case I ID exception requires it.
SelectMoveAction:
DefaultActionEight:
jr_002_74b6:
    ld a, SelActionMove
    ld [wSelAction], a
    ret
; END MODULE sel_action.asm
INCLUDE "save_menu.asm"
; BEGIN MODULE restore_prompt.asm

; Show restore confirmation; on answer zero restore state and clear case-two event state, then fade out.
RunRestorePrompt:


    call FadeOut
    call HideTextWindow
    call LoadSaveUi
    call ClearSavePanel
    ld hl, SaveContinueEndPointers
    call PickSaveSpec
    call QueueTileSpec
    call SubmitMapQueue
    ld a, $01
    ld [wSaveMenuRow], a
    call FadeIn
    call ChooseSaveAnswer
    ld a, [wSaveAnswer]
    cp $00
    jr nz, RestorePromptFadeOut

    call RestoreState
    call ClearC2Events

; Fade out after restoring state or declining the restore prompt.
RestorePromptFadeOut:
jr_002_788e:
    call FadeOut
    ret
; END MODULE restore_prompt.asm
; BEGIN MODULE c2_event_clear.asm

; In case two, clear text hold and state bit two, then process each set bit of the live event latch.
ClearC2Events:


Call_002_7892:
    ld a, [wCaseId]
    cp $00
    ret z

    call ClearTextHold
    ld a, [wStateResult]
    and $fb
    ld [wStateResult], a
    ld de, $0000
    ld a, [wC2EventBits]
    ld c, $08

; Visit the next originally latched bit; restore shifted A after its cleanup call.
C2EventScanNextBit:
jr_002_78ab:
    srl a
    jr nc, C2EventAdvanceBit

    push de
    push bc
    push af
    call ClearC2Event
    pop af
    pop bc
    pop de

; Advance to the next Case II event and counter index.
C2EventAdvanceBit:
jr_002_78b8:
    inc de
    dec c
    jr nz, C2EventScanNextBit

    ret

; For E other than seven, read its counter offset and clear that counter; for seven, enter the special room/flag cleanup.
ClearC2Event:


Call_002_78bd:
    ld a, $07
    cp e
    jr z, ClearC2Event7

    ld hl, C2EventCounters
    add hl, de
    ld a, [hl]
    ld c, a
    ld b, $00
    ld hl, wC2Counters
    add hl, bc
    xor a
    ld [hl], a

; Clear the event bitmap bit selected by DE through the fixed-bank clear-mask table.
ClearC2EventBit:

Call_002_78d0:
    ld a, [wC2EventBits]
    ld hl, ClearMasks
    add hl, de
    and [hl]
    ld [wC2EventBits], a
    ret

; Clear event bit seven and object flags $4e/$a8, then select Joe's rear hallway.
; This special event path does not zero the flashlight-age counter.
ClearC2Event7:


jr_002_78dc:
    call ClearC2EventBit
    ld a, C2LampHasCell
    call ClearObjFlag
    ld a, C2LampWeak
    call ClearObjFlag
    ld a, RoomJoeRearHallway
    ld [wRoomId], a
    ret
; END MODULE c2_event_clear.asm
; BEGIN MODULE c2_event_counters.asm

; Latched event bits 0..5 reset these timers; bit 7 uses flashlight cleanup.
; The original six-byte table has no entry for bit 6; leave its following code unchanged.
C2EventCounters:
    db C2HeatIx, C2GoonsIx, C2HuntIx, C2GuardIx, C2DebtIx, C2EndIx
; END MODULE c2_event_counters.asm
INCLUDE "save_records.asm"
INCLUDE "text_refs.asm"
; BEGIN MODULE rng.asm

; Advance the eight-bit random state and combine its low nibble with the incremented-state high nibble.
StepRandom:

    push bc

    ldh a, [hRandState]
    add $01
    ldh [hRandByte], a
    ld c, a
    add a
    add a
    add c
    ldh [hRandState], a
    ldh a, [hRandByte]
    swap a
    and $0f
    ldh [hRandByte], a
    ld c, a
    ldh a, [hRandState]
    swap a
    and $f0
    or c
    ldh [hRandByte], a
    pop bc
    ret
; END MODULE rng.asm

; Original zero-filled bank tail.
Bank2Pad:
    ds $0321, $00
Call_002_7f7f:
    ds $0045, $00
Jump_002_7fc4:
    ds $0009, $00
Call_002_7fcd:
    ds $0004, $00
Call_002_7fd1:
    ds $0005, $00
Call_002_7fd6:
    ds $002a, $00

; End of the original bank.
