; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (USA).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $000", ROM0[$0]

RST_00::
    jp DispatchTable
Call_000_0003:
    db $00
Call_000_0004:
Jump_000_0004:
    db $00, $00, $00, $00
RST_08::
    db $00, $00
Jump_000_000a:
    db $00
Call_000_000b:
    db $00
Jump_000_000c:
    db $00, $00, $00
Call_000_000f:
Jump_000_000f:
    db $00
RST_10::
    db $00
Call_000_0011:
Jump_000_0011:
    db $00
Call_000_0012:
    db $00
Call_000_0013:
    db $00, $00
Jump_000_0015:
    db $00, $00, $00
RST_18::
    db $00
Jump_000_0019:
    db $00, $00
Call_000_001b:
    db $00
Jump_000_001c:
    db $00, $00, $00
Call_000_001f:
    db $00
RST_20::
    db $00
Call_000_0021:
    db $00
Call_000_0022:
Jump_000_0022:
    db $00, $00, $00
Jump_000_0025:
    db $00
Call_000_0026:
    db $00
Jump_000_0027:
    db $00
RST_28::
    db $00
Call_000_0029:
    db $00, $00, $00
Jump_000_002c:
    db $00
Jump_000_002d:
    db $00
Call_000_002e:
Jump_000_002e:
    db $00
Call_000_002f:
    db $00
RST_30::
    db $00
Call_000_0031:
    db $00
Jump_000_0032:
    db $00, $00, $00, $00, $00, $00
RST_38::
    db $00
Call_000_0039:
    db $00, $00, $00
Jump_000_003c:
    db $00
Jump_000_003d:
    db $00, $00, $00

VBlankInterrupt::
    jp VBlankIrq
    db $00, $00, $00, $00
Call_000_0047:
    db $00

LCDCInterrupt::
    reti
    db $00, $00, $00
Call_000_004c:
    db $00, $00
Jump_000_004e:
    db $00, $00

TimerOverflowInterrupt::
    jp TimerIrq
Jump_000_0053:
    db $00
Jump_000_0054:
    db $00, $00, $00, $00

SerialTransferCompleteInterrupt::
    reti
    db $00, $00
Call_000_005b:
    db $00, $00, $00, $00, $00

JoypadTransitionInterrupt::
    reti
Jump_000_0061:
    db $00
Jump_000_0062:
    db $00
Call_000_0063:
    db $00
Jump_000_0064:
    db $00, $00
Jump_000_0066:
    db $00, $00
Jump_000_0068:
    db $00, $00
Jump_000_006a:
    db $00, $00
Jump_000_006c:
    db $00
Call_000_006d:
    db $00
Jump_000_006e:
    db $00, $00, $00, $00, $00
Call_000_0073:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_0080:
    db $00, $00, $00
Call_000_0083:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_008c:
Jump_000_008c:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_0096:
    db $00, $00
Call_000_0098:
    db $00, $00
Jump_000_009a:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00
Call_000_00ab:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_00b7:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00
Call_000_00ca:
    db $00, $00
Call_000_00cc:
    db $00, $00, $00
Call_000_00cf:
    db $00, $00, $00, $00, $00, $00
Call_000_00d5:
    db $00, $00, $00
Call_000_00d8:
    db $00, $00, $00, $00
Jump_000_00dc:
    db $00, $00, $00, $00
Call_000_00e0:
Jump_000_00e0:
    db $00
Jump_000_00e1:
    db $00, $00, $00
Call_000_00e4:
    db $00, $00, $00, $00, $00
Call_000_00e9:
    db $00, $00, $00, $00, $00, $00
Call_000_00ef:
    db $00, $00, $00
Call_000_00f2:
    db $00, $00, $00, $00
Jump_000_00f6:
    db $00
Jump_000_00f7:
    db $00
Call_000_00f8:
    db $00
Call_000_00f9:
    db $00, $00
Jump_000_00fb:
    db $00
Call_000_00fc:
    db $00
Jump_000_00fd:
    db $00
Call_000_00fe:
    db $00
Call_000_00ff:
Jump_000_00ff:
    db $00

Boot::
    nop

Call_000_0101:
Jump_000_0101:
    jp BootGame


HeaderLogo::
    db $ce, $ed, $66, $66, $cc, $0d, $00, $0b, $03, $73, $00, $83, $00, $0c, $00, $0d
    db $00, $08, $11, $1f, $88, $89, $00, $0e, $dc, $cc, $6e, $e6, $dd, $dd, $d9, $99
    db $bb, $bb, $67, $63, $6e, $0e, $ec, $cc, $dd, $dc, $99, $9f, $bb, $b9, $33, $3e

HeaderTitle::
    db "DEJAVU", $00, $00, $00, $00, $00

HeaderManufacturerCode::
    db "ADTE"

HeaderCGBFlag::
    db $c0

HeaderNewLicenseeCode::
    db $35, $50

HeaderSGBFlag::
    db $00

HeaderCartridgeType::
    db $1b

HeaderROMSize::
    db $05

HeaderRAMSize::
    db $02

HeaderDestinationCode::
    db $01

HeaderOldLicenseeCode::
    db $33

HeaderMaskROMVersion::
    db $00

HeaderComplementCheck::
    db $6f

HeaderGlobalChecksum::
    db $4d, $06
; BEGIN MODULE boot.asm

; Clear WRAM/HRAM, save startup A, and enter bank-1 initialization only when A is $11.
BootGame:

Jump_000_0150:
    ld d, a

Call_000_0151:
    ld sp, $fffe
    call DisableLcd

Call_000_0157:
    ld hl, wShadowOam
    ld bc, $2000
    call ZeroBytes

Call_000_0160:
Jump_000_0160:
    ld sp, $cfff
    ld hl, $ff80
    ld bc, $0080
    call ZeroBytes

Jump_000_016c:
    ld a, d
    ldh [hBootByte], a
    cp BootColorStartupByte
    jp nz, MonoFallback

    ld a, $c3
    ldh [hLcdc], a
    call InitBanks
    jp InitVideo

; Reload the saved startup byte and jump back to the original boot initialization.
SoftReset:


Jump_000_017e:
    ldh a, [hBootByte]
    jp BootGame

; Select ROM bank 9 and enter the original regional fallback display path.
MonoFallback:


Jump_000_0183:
    ld a, MonoFallbackRomBank
    call PushRomBank
    jp ShowMono
; END MODULE boot.asm
; BEGIN MODULE vblank.asm

; Save all registers, run bank-1 video and the frame service, restore ROM bank, clear the frame latch, then RETI.
VBlankIrq:


Jump_000_018b:
    push af

Call_000_018c:
    push bc
    push de
    push hl
    ld a, $01
    ld [rROMB0], a
    call VBlankVideo
    call TickAudio
    ldh a, [hRomBank]
    ld [rROMB0], a
    ld hl, wFrameFlags
    res 4, [hl]
    pop hl
    pop de
    pop bc
    pop af
    reti
; END MODULE vblank.asm
; BEGIN MODULE video_wait.asm

; Wait until all hVideoFlags bits are clear; preserve BC.
WaitVideo:


Call_000_01a9:
Jump_000_01a9:
    push bc

; Wait one frame while a video work flag remains set.
WaitVideoPoll:
jr_000_01aa:
    ldh a, [hVideoFlags]
    cp $00
    jr z, WaitVideoDone

    call WaitFrame
    jr WaitVideoPoll

; Restore BC after the video work flags clear.
WaitVideoDone:
jr_000_01b5:
    pop bc
    ret

; Set WRAM frame flag bit 4, HALT, then wait for its interrupt-side clear; preserve HL.
WaitFrame:


Call_000_01b7:
Jump_000_01b7:
    push hl
    ld hl, wFrameFlags
    set 4, [hl]
    halt
    nop

; Wait for the interrupt handler to clear frame flag bit four.
WaitFramePollFlag:
jr_000_01bf:
    bit 4, [hl]

Jump_000_01c1:
    jr nz, WaitFramePollFlag

Jump_000_01c3:
    pop hl
    ret

; Wait until hVideoFlags is zero, then disable interrupts.
WaitVideoDI:


; Wait until video work flags clear before disabling interrupts.
WaitVideoDIPoll:
jr_000_01c5:
    ldh a, [hVideoFlags]
    cp $00
    jr z, WaitVideoDisableInterrupts

    call WaitFrame

Jump_000_01ce:
    jr WaitVideoDIPoll

Jump_000_01d0:
; Disable interrupts after video work finishes.
WaitVideoDisableInterrupts:
jr_000_01d0:
    di
    ret


    ei
    ret
; END MODULE video_wait.asm
; BEGIN MODULE map_tiles.asm

; Read a little-endian destination from HL, then queue the tile rectangle.
QueueTileSpec:


Call_000_01d4:
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a

; BC = destination; HL = width, height, row-major tiles. Preserve AF and DE.
QueueTileRect:

Call_000_01d8:
Jump_000_01d8:
    push af
    push de
    ld a, [hl+]
    ldh [hMapWidth], a
    ld a, [hl+]
    ldh [hMapHeight], a

Jump_000_01e0:
; Locate the queue write position for a tile rectangle.
QueueTileRectBuffer:
jr_000_01e0:
    ldh a, [hMapQueueLen]
    add $a0
    ld e, a
    ld a, $00
    adc $c0
    ld d, a

; Queue the next row of tile bytes.
QueueTileRectNextRow:
jr_000_01ea:
    ldh a, [hMapWidth]
    ldh [hMapRunLeft], a

Jump_000_01ee:
    call QueueTileRow
    ldh a, [hMapHeight]
    dec a
    ldh [hMapHeight], a
    cp $00
    jr z, QueueTileRectFinish

    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold

Jump_000_01fe:
    jr c, QueueTileRectNextRow

Call_000_0200:
Jump_000_0200:
    call SubmitMapQueue

Jump_000_0203:
    jr QueueTileRectBuffer

; Submit a final full queue before returning.
QueueTileRectFinish:
jr_000_0205:
    ldh a, [hMapQueueLen]

Call_000_0207:
    cp MapQueueSubmitThreshold

Call_000_0209:
    jr c, QueueTileRectDone

    call SubmitMapQueue

; Restore registers and return from tile rectangle queuing.
QueueTileRectDone:
jr_000_020e:
    pop de
    pop af
    ret

; Append destination high/low, width, and one tile row; advance BC by $20.
QueueTileRow:


Call_000_0211:
    ld a, b
    ld [de], a
    inc de
    ld a, c
    ld [de], a
    inc de

Call_000_0217:
    push bc
    ldh a, [hMapQueueLen]
    ld b, a
    ldh a, [hMapWidth]
    ld [de], a
    inc de
    add MapQueueEntryHeaderBytes
    add b
    ldh [hMapQueueLen], a
    pop bc

; Append the next source tile byte to the queue.
QueueTileRowByte:
jr_000_0225:
    ld a, [hl+]
    ld [de], a
    inc de
    ldh a, [hMapRunLeft]

Jump_000_022a:
    dec a
    ldh [hMapRunLeft], a
    cp $00
    jr nz, QueueTileRowByte

    ld a, $20
    add c
    ld c, a

Jump_000_0235:
    ld a, $00
    adc b
    ld b, a
    ret

; Read a little-endian destination from HL, then queue the constant tile fill.
QueueFillSpec:


Call_000_023a:
Jump_000_023a:
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a

; BC = destination; HL = width, height, one fill tile. Preserve AF and DE.
QueueFillRect:

Call_000_023e:
    push af

Jump_000_023f:
    push de

Jump_000_0240:
    ld a, [hl+]
    ldh [hMapWidth], a
    ld a, [hl+]
    ldh [hMapHeight], a

; Locate the queue write position for a constant tile fill.
QueueFillRectBuffer:
jr_000_0246:
    ldh a, [hMapQueueLen]
    add $a0

Call_000_024a:
    ld e, a

Call_000_024b:
    ld a, $00
    adc $c0
    ld d, a

; Queue the next row of repeated tile bytes.
QueueFillRectNextRow:
jr_000_0250:
    ldh a, [hMapWidth]
    ldh [hMapRunLeft], a
    call QueueFillRow
    ldh a, [hMapHeight]
    dec a
    ldh [hMapHeight], a
    cp $00
    jr z, QueueFillRectFinish

    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    jr c, QueueFillRectNextRow

    call SubmitMapQueue
    jr QueueFillRectBuffer

; Submit a final full queue before returning.
QueueFillRectFinish:
jr_000_026b:
    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    jr c, QueueFillRectDone

    call SubmitMapQueue

; Restore registers and return from tile fill queuing.
QueueFillRectDone:
jr_000_0274:
    pop de

Call_000_0275:
    pop af

Jump_000_0276:
    ret

; Append destination high/low, width, and repeated [HL]; advance BC by $20.
QueueFillRow:


Call_000_0277:
    ld a, b

Jump_000_0278:
    ld [de], a
    inc de

Jump_000_027a:
    ld a, c
    ld [de], a
    inc de
    push bc
    ldh a, [hMapQueueLen]
    ld b, a

Jump_000_0281:
    ldh a, [hMapWidth]
    ld [de], a
    inc de

Call_000_0285:
    add MapQueueEntryHeaderBytes
    add b
    ldh [hMapQueueLen], a
    ld b, [hl]

; Append one copy of the fill tile to the queue.
QueueFillRowByte:
jr_000_028b:
    ld a, b
    ld [de], a
    inc de
    ldh a, [hMapRunLeft]
    dec a
    ldh [hMapRunLeft], a
    cp $00
    jr nz, QueueFillRowByte

    pop bc
    ld a, $20
    add c
    ld c, a
    ld a, $00
    adc b
    ld b, a
    ret
; END MODULE map_tiles.asm
; BEGIN MODULE map_queue.asm


; Read a little-endian destination from HL, then enter QueueMapRect.
QueueMapSpec:
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a

; HL = width, height, interleaved tile/attribute rows; BC = VRAM destination.
QueueMapRect:
Call_000_02a5:
    push af
    push de
    ld a, [hl+]
    ldh [hMapWidth], a
    ld a, [hl+]

Call_000_02ab:
    ldh [hMapHeight], a

; Locate the current map queue write position.
QueueMapRectBuffer:
jr_000_02ad:
    ldh a, [hMapQueueLen]
    add $a0
    ld e, a
    ld a, $00
    adc $c0
    ld d, a

; Queue tile and attribute bytes for the next map row.
QueueMapRectNextRow:
jr_000_02b7:
    ldh a, [hMapWidth]

Jump_000_02b9:
    ldh [hMapRunLeft], a
    call QueueMapRow
    ldh a, [hMapHeight]

Call_000_02c0:
    sub $01

Jump_000_02c2:
    ldh [hMapHeight], a
    cp $00
    jr z, QueueMapRectFinish

    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    jr c, QueueMapRectNextRow

    call SubmitMapQueue
    jr QueueMapRectBuffer

; Submit a final full queue before returning.
QueueMapRectFinish:
jr_000_02d3:
    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    jr c, QueueMapRectDone

Jump_000_02d9:
    call SubmitMapQueue

; Restore registers and return from map rectangle queuing.
QueueMapRectDone:
jr_000_02dc:
    pop de
    pop af

Jump_000_02de:
    ret

; Queue a tile row and its attribute row, then advance BC by $20.
QueueMapRow:


Call_000_02df:
    call QueueMapAddr
    call QueueTileLen
    call QueueMapRun
    ldh a, [hMapWidth]
    ldh [hMapRunLeft], a
    call QueueMapAddr
    call QueueAttrLen
    call QueueMapRun
    ld a, $20
    add c
    ld c, a
    ld a, $00
    adc b

Call_000_02fc:
Jump_000_02fc:
    ld b, a

Jump_000_02fd:
    ret

; Append BC as destination high/low bytes at DE; advance DE by two.
QueueMapAddr:


Call_000_02fe:
    ld a, b

Call_000_02ff:
Jump_000_02ff:
    ld [de], a

Call_000_0300:
    inc de

Jump_000_0301:
    ld a, c
    ld [de], a

Jump_000_0303:
    inc de
    ret

; Append the tile width and add width+3 to hMapQueueLen; preserve BC.
QueueTileLen:


Call_000_0305:
    push bc
    ldh a, [hMapQueueLen]
    ld b, a
    ldh a, [hMapWidth]
    ld [de], a
    inc de
    add MapQueueEntryHeaderBytes
    add b

Call_000_0310:
    ldh [hMapQueueLen], a
    pop bc
    ret

; Append width with bit 6 set; add width+3 to the queue length; preserve BC.
QueueAttrLen:


Call_000_0314:
    push bc
    ldh a, [hMapQueueLen]
    ld b, a
    ldh a, [hMapWidth]
    set MapQueueAttrBit, a
    ld [de], a
    ldh a, [hMapWidth]

Call_000_031f:
    inc de

Jump_000_0320:
    add MapQueueEntryHeaderBytes
    add b
    ldh [hMapQueueLen], a
    pop bc
    ret

; Copy hMapRunLeft bytes from HL to DE, advancing both pointers.
QueueMapRun:


Call_000_0327:
jr_000_0327:
    ld a, [hl+]
    ld [de], a
    inc de
    ldh a, [hMapRunLeft]
    sub $01
    ldh [hMapRunLeft], a

Jump_000_0330:
    cp $00
    jr nz, QueueMapRun

    ret
; END MODULE map_queue.asm
; BEGIN MODULE map_fill.asm

; Read a little-endian destination from HL, then enter QueueMapFill.
QueueFillMapSpec:



    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a

; BC = destination; HL = width, height, tile, attribute. Preserve AF and DE.
QueueMapFill:

Call_000_0339:
    push af
    push de

Jump_000_033b:
    ld a, [hl+]

Jump_000_033c:
    ldh [hMapWidth], a
    ld a, [hl+]
    ldh [hMapHeight], a
    ld a, [hl+]

Call_000_0342:
    ld [wFillTile], a
    ld a, [hl+]
    ld [wFillAttr], a

; Locate the current map queue position for a fill row.
QueueMapFillBuffer:
jr_000_0349:
    ldh a, [hMapQueueLen]
    add $a0
    ld e, a
    ld a, $00
    adc $c0
    ld d, a

Call_000_0353:
; Queue the constant tile and attribute runs for one row.
QueueMapFillNextRow:
jr_000_0353:
    ldh a, [hMapWidth]
    ldh [hMapRunLeft], a
    call QueueFillTile
    ldh a, [hMapWidth]
    ldh [hMapRunLeft], a
    call QueueFillAttr
    ldh a, [hMapHeight]

Jump_000_0363:
    dec a
    ldh [hMapHeight], a
    cp $00
    jr z, QueueMapFillDone

    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    jr c, QueueMapFillNextRow

    call SubmitMapQueue
    jr QueueMapFillBuffer

; Submit a final full queue and restore registers.
QueueMapFillDone:
jr_000_0375:
    ldh a, [hMapQueueLen]
    cp MapQueueSubmitThreshold
    call nc, SubmitMapQueue
    pop de
    pop af
    ret

; Append a constant tile row at BC; preserve BC and leave HL unchanged.
QueueFillTile:


Call_000_037f:
    push bc
    ld a, b
    ld [de], a
    inc de

Jump_000_0383:
    ld a, c
    ld [de], a
    inc de
    ldh a, [hMapQueueLen]
    ld b, a
    ldh a, [hMapWidth]
    ld [de], a
    inc de
    add MapQueueEntryHeaderBytes
    add b
    ldh [hMapQueueLen], a
    ld a, [wFillTile]
    ld b, a

; Append one constant tile byte to the map queue.
QueueFillTileByte:
jr_000_0396:
    ld a, b
    ld [de], a
    inc de
    ldh a, [hMapRunLeft]
    dec a
    ldh [hMapRunLeft], a
    cp $00
    jr nz, QueueFillTileByte

    pop bc
    ret

; Append a constant attribute row at BC, then advance BC by $20.
QueueFillAttr:


Call_000_03a4:
    push bc
    ld a, b
    ld [de], a
    inc de

Call_000_03a8:
    ld a, c
    ld [de], a
    inc de
    ldh a, [hMapWidth]
    ld b, a
    or MapQueueAttrFlag
    ld [de], a
    inc de
    ldh a, [hMapQueueLen]
    add MapQueueEntryHeaderBytes
    add b
    ldh [hMapQueueLen], a
    ld a, [wFillAttr]
    ld b, a

; Append one constant attribute byte to the map queue.
QueueFillAttrByte:
jr_000_03bd:
    ld a, b
    ld [de], a
    inc de
    ldh a, [hMapRunLeft]
    dec a
    ldh [hMapRunLeft], a
    cp $00
    jr nz, QueueFillAttrByte

    pop bc
    ld a, $20

Jump_000_03cc:
    add c

Call_000_03cd:
    ld c, a
    ld a, $00
    adc b
    ld b, a
    ret
; END MODULE map_fill.asm
; BEGIN MODULE video_req.asm


; Request the queued map writes and wait for the next video update.
SubmitMapQueue:
Call_000_03d3:
Jump_000_03d3:
    push hl
    ld hl, hVideoFlags
    set 6, [hl]
    pop hl
    call WaitFrame
    ret

; Set the map queue request bit without waiting for a frame.
RequestMapQueue:


    ldh a, [hVideoFlags]
    or $40
    ldh [hVideoFlags], a
    ret

; Clear video request bits 6, 5, 4, 2, 1 and zero the queue length; preserve HL.
ResetMapQueue:


    push hl

Jump_000_03e6:
    ld hl, hVideoFlags
    res 6, [hl]

Call_000_03eb:
    res 5, [hl]
    res 4, [hl]
    res 2, [hl]
    res 1, [hl]
    pop hl
    xor a
    ldh [hMapQueueLen], a
    ret

; Select hVideoFlags and set its OAM request bit; leave HL at the flags.
RequestOam:


Call_000_03f8:
    ld hl, hVideoFlags

; Set bit 7 at the supplied HL and return.
SetOamBit:

Call_000_03fb:
Jump_000_03fb:
    set 7, [hl]
    ret

; Request OAM, wait for a frame, then fall through to ClearOam.
SubmitOam:


Call_000_03fe:
    call RequestOam
    call WaitFrame
; Clear the 160-byte shadow OAM and reset its entry count.
ClearOam:

Call_000_0404:
    push hl
    push bc
    ld hl, wShadowOam

Call_000_0409:
    ld bc, $00a0
    call ZeroBytes

Jump_000_040f:
    ld a, $00

Call_000_0411:
    ldh [hOamCount], a
    pop bc
    pop hl
    ret

; Clear shadow OAM, request its transfer, and wait for a frame.
BlankOam:


Call_000_0416:
    call ClearOam
    call RequestOam
    call WaitFrame
    ret
; END MODULE video_req.asm
; BEGIN MODULE lcd.asm

; Mask VBlank IRQ, wait for LY=$91, clear LCDC bit 7, then restore IE.
DisableLcd:


Call_000_0420:
    ldh a, [rIE]
    ld [wIrqSave], a
    res 0, a
    ldh [rIE], a

; Wait for scanline $91 before clearing the LCD enable bit.
DisableLcdWaitLine:
jr_000_0429:
    ldh a, [rLY]
    cp $91
    jr nz, DisableLcdWaitLine

Call_000_042f:
    ldh a, [rLCDC]

Call_000_0431:
    and $7f
    ldh [rLCDC], a

Jump_000_0435:
    ld a, [wIrqSave]
    ldh [rIE], a
    ret

; Set LCDC window-enable bit 5; preserve HL.
ShowWindow:


Call_000_043b:
    push hl

Jump_000_043c:
    ld hl, rLCDC
    set 5, [hl]
    pop hl
    ret

; Clear LCDC window-enable bit 5; preserve HL.
HideWindow:


Call_000_0443:
    push hl
    ld hl, rLCDC

Call_000_0447:
    res 5, [hl]

Call_000_0449:
    pop hl
    ret

; Request palettes and write the saved hLcdc value to LCDC.
RestoreLcd:


Call_000_044b:
    ldh a, [hVideoFlags]
    or $01
    ldh [hVideoFlags], a
    ldh a, [hLcdc]
    ldh [rLCDC], a
    ret
; END MODULE lcd.asm
; BEGIN MODULE joy_call.asm

; Select bank 1, read joypad state, then restore the previous ROM bank.
PollJoy:


Call_000_0456:
    ld a, $01
    call PushRomBank

Call_000_045b:
    call ReadJoy
    jp PopRomBank
; END MODULE joy_call.asm
; BEGIN MODULE core.asm

; Write zero to BC bytes at HL, advancing HL until the 16-bit counter reaches zero.
ZeroBytes:


Call_000_0461:
jr_000_0461:
    xor a
    ld [hl+], a
    dec bc
    ld a, c
    or b
    jr nz, ZeroBytes

    ret

; Fill both background maps with tile $7f and attributes $00; leave VRAM bank 0 selected.
ClearBgMaps:


Call_000_0469:
    ld hl, $9fff
    ld bc, $0800
    ld d, $7f
    call FillReverse
    ld hl, $9fff
    ld bc, $0800
    ld d, $00
    ld a, $01

Jump_000_047e:
    ldh [rVBK], a
    call FillReverse
    xor a
    ldh [rVBK], a
    ret

; Write D to BC bytes descending from HL until the 16-bit counter reaches zero.
FillReverse:


Call_000_0487:
jr_000_0487:
    ld a, d
    ld [hl-], a
    dec bc
    ld a, b
    or c
    jr nz, FillReverse

    ret

; Copy BC bytes from HL to DE, advancing both pointers until the counter reaches zero.
CopyBytes:


jr_000_048f:
    ld a, [hl+]
    ld [de], a
    inc de
    dec bc
    ld a, b
    or c

Call_000_0495:
    jr nz, CopyBytes

    ret

; Pop the RST return address as the inline word-table base; preserve DE.
; Double A with carry into D, then jump to the indexed handler.
; Its RET uses the CPU return address below the consumed table pointer.
; Handler entry keeps A = (2 * input index) & $ff; BC and DE are preserved.
DispatchTable:


Jump_000_0498:
    add a
    pop hl
    push de
    ld e, a
    ld d, $00
    rl d

Call_000_04a0:
    add hl, de
    ld e, [hl]
    inc hl
    ld d, [hl]
    push de
    pop hl
    pop de
    jp hl

; Call WaitFrame three times using a saved eight-bit counter.
Wait3Frames:


    ld a, $03

; Wait for the next of three frames.
Wait3FramesNext:
jr_000_04aa:
    push af
    call WaitFrame
    pop af
    dec a
    jr nz, Wait3FramesNext

    ret
; END MODULE core.asm
; BEGIN MODULE oam.asm
; HL = count-prefixed sprite parts; append at the current OAM entry count.
EmitSprite:


Jump_000_04b3:
    push bc
    push de

Jump_000_04b5:
    ldh a, [hOamCount]
    cp $28
    jr z, EmitSpriteDone

    ldh a, [hOamCount]
    sla a
    sla a
    add $00

Jump_000_04c3:
    ld c, a

Call_000_04c4:
    ld a, $00
    adc $c0
    ld b, a
    ldh a, [hSpriteY]
    add $10
    ld e, a

Call_000_04ce:
    ldh a, [hSpriteX]
    add $08
    ld d, a
    ld a, [hl+]

; Process the next count-prefixed sprite part.
; Rejected parts can touch pending Y/X bytes without increasing hOamCount.
EmitSpriteNextPart:
jr_000_04d4:
    ldh [hSpriteLeft], a
    ld a, [hl+]
    add e
    ld [bc], a
    cp $a8
    jr nc, EmitSpriteSkipVertical

    inc bc
    ld a, [hl+]
    add d

Jump_000_04e0:
    ld [bc], a
    cp $b0
    jr nc, EmitSpriteSkipCurrent

    ld a, [hl]
    cp $ff
    jr z, EmitSpriteSkipCurrent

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
    jr z, EmitSpriteDone

; Advance the sprite-part counter after drawing or skipping.
EmitSpriteAdvancePart:
jr_000_04fa:
    ldh a, [hSpriteLeft]
    dec a
    jr nz, EmitSpriteNextPart

Call_000_04ff:
; Restore registers and return from sprite emission.
EmitSpriteDone:
jr_000_04ff:
    pop de

Call_000_0500:
    pop bc

Call_000_0501:
    ret


; Skip the remainder of a part outside the vertical display range.
EmitSpriteSkipVertical:
jr_000_0502:
    inc hl
    inc hl
    inc hl

Jump_000_0505:
    jr EmitSpriteAdvancePart

Jump_000_0507:
; Skip the current part after a horizontal or tile check.
EmitSpriteSkipCurrent:
jr_000_0507:
    inc hl
    inc hl
    dec bc
    jr EmitSpriteAdvancePart
; END MODULE oam.asm
; BEGIN MODULE gfx_read.asm

; Accept $00-$03, $0c/$0d and their bit-4 variants; preserve BC/DE.
; Bit 4 does not affect decoding. Invalid formats retain the original self-jump.
ReadGfx:

Call_000_050c:
    ld a, [hl]
    and $ef
    cp GfxFormatLzUnsigned
    jr z, GfxReadAccepted

    cp GfxFormatLzSigned
    jr z, GfxReadAccepted

    and $ec

Jump_000_0519:
    jr nz, GfxInvalidFormatLoop

; Preserve registers and decode an accepted graphics format.
GfxReadAccepted:
jr_000_051b:
    push bc
    push de
    call ReadGfxHead
    pop de
    pop bc
    ret


; Remain in the invalid-format branch.
GfxInvalidFormatLoop:
jr_000_0523:
    jr GfxInvalidFormatLoop

; Copy eight bytes through the original call-and-fall-through cascade.
CopyGfx8:

Call_000_0525:
    call CopyGfx4

; Copy four bytes through the original call-and-fall-through cascade.
CopyGfx4:

Call_000_0528:
    call CopyGfx2

; Copy two bytes from HL to BC and advance both pointers.
CopyGfx2:

Call_000_052b:
    ld a, [hl+]
    ld [bc], a
    inc bc
    ld a, [hl+]
    ld [bc], a
    inc bc
    ret

; Destination = $8000 + tile*16; bit 0 maps tile $00-$7f to $9000-$97f0.
; Tiles $80-$ff stay at $8800-$8ff0. This path leaves VBK unchanged.
ReadGfxHead:


Call_000_0532:
    ld a, [hl+]
    ld e, a
    ld a, [hl+]
    swap a
    ld b, a
    and $f0
    ld c, a
    ld a, b
    and $0f

Call_000_053e:
    or $80
    ld b, a
    bit 0, e
    jr z, GfxReadSelectDecoder

    ld a, b

Jump_000_0546:
    cp $88
    jr nc, GfxReadSelectDecoder

Jump_000_054a:
    or $10
    ld b, a

; Low nibble $0c/$0d selects LZ; otherwise bit 1 selects raw over planar RLE.
GfxReadSelectDecoder:
jr_000_054d:
    ld a, e
    and $0f
    cp GfxFormatLzUnsigned

Jump_000_0552:
    jr z, DecodeLzTiles

    cp GfxFormatLzSigned
    jr z, DecodeLzTiles

    bit 1, e
    jr z, DecodeRleTiles

    ld a, [hl+]
    ld d, a

; Copy D sixteen-byte tiles from HL to BC, retaining the original byte-count wrap.
CopyGfxRun:

Jump_000_055e:
jr_000_055e:
    call CopyGfx8
    call CopyGfx8
    dec d
    jr nz, CopyGfxRun

    ret
; END MODULE gfx_read.asm
; BEGIN MODULE gfx_decode.asm


; HL = tile-count byte, BC = destination; decode count*16 LZ bytes.
DecodeLzTiles:
Jump_000_0568:
jr_000_0568:
    ld a, [hl+]
    ld e, a
    xor a
    sla e
    rla
    sla e
    rla
    sla e
    rla
    sla e
    rla
    ld d, a
    jp DecodeLz

; Decode four bytes into one tile plane, advancing BC by two per byte.
CopyRle4:


Call_000_057b:
    call CopyRle2

; Decode two bytes through the original call-and-fall-through cascade.
CopyRle2:

Call_000_057e:
    call CopyRle1

; Decode one byte to BC and advance BC by two.
CopyRle1:

Call_000_0581:
    call ReadRleByte
    ld [bc], a
    inc bc
    inc bc
    ret


; HL = marker byte, BC = low-plane destination; decode both interleaved planes.
; Reset active-run state for each resource; retain run state between its two planes.
DecodeRleTiles:
Jump_000_0588:
jr_000_0588:
    ld a, [hl+]
    ldh [hRleMark], a
    ld a, [hl+]
    ld d, a
    xor a
    ldh [hRleFlags], a
    push bc
    push de
    call DecodeRlePlane
    pop de
    pop bc
    inc bc

; Decode D tiles into one plane and retain run state for the next plane.
DecodeRlePlane:

Call_000_0598:
jr_000_0598:
    push de
    ldh a, [hRleFlags]
    ld d, a
    ldh a, [hRleLeft]
    ld e, a
    call CopyRle4

Jump_000_05a2:
    call CopyRle4
    ld a, d
    ldh [hRleFlags], a
    ld a, e
    ldh [hRleLeft], a
    pop de

Call_000_05ac:
    dec d
    jr nz, DecodeRlePlane

Call_000_05af:
    ret

; Return a literal or run byte; marker/value/count emits count+1 copies.
ReadRleByte:


Call_000_05b0:
    bit 0, d
    jr z, RleReadToken

    xor a
    cp e
    jr z, RleEndRun

    dec e
    ldh a, [hRleValue]
    ret


; Clear the active-run flag after its remaining count reaches zero.
RleEndRun:
jr_000_05bc:
    ld d, a

; Compare the next source byte with the run marker.
RleReadToken:
jr_000_05bd:
    ldh a, [hRleMark]
    cp [hl]
    jr z, RleStartRun

    ld a, [hl+]

Jump_000_05c3:
    ret


; Read the repeated value and remaining count after a marker.
RleStartRun:
jr_000_05c4:
    inc hl
    ld a, [hl+]
    ldh [hRleValue], a
    ld a, [hl+]
    ld e, a
    ldh a, [hRleValue]
    inc d

Jump_000_05cd:
    ret
; END MODULE gfx_decode.asm
; BEGIN MODULE map_read.asm

; Start at $9800 and dispatch the original single or paired map format.
ReadBgMap:


Call_000_05ce:
    ld bc, _SCRN0
    ld a, [hl+]
    cp MapFormatRleSingle
    jp z, ReadMapRle

    cp $21
    jr z, ReadMapRaw

    cp MapFormatRlePair
    jr z, ReadRlePair

    cp MapFormatRawPair
    jr z, ReadMapPair

    cp $07
    jr z, ReadMapRle

    cp $08
    jr z, ReadMapRaw

; Remain in the original loop for an unrecognized map format byte.
ReadMapUnknownFormat:
jr_000_05eb:
    jr ReadMapUnknownFormat

; Copy raw tiles, restore dimensions, then copy attributes in VRAM bank 1.
; The first pass uses the current VRAM bank; the second uses bank 1, then returns to bank 0.
ReadMapPair:

jr_000_05ed:
    ld a, [hl+]
    ldh [hReadWidth], a

Call_000_05f0:
    push af
    ld a, [hl+]
    ldh [hReadHeight], a
    push af
    call CopyMapRaw
    pop af
    ldh [hReadHeight], a
    pop af
    ldh [hReadWidth], a
    ld bc, _SCRN0

Jump_000_0601:
    ld a, $01
    ldh [rVBK], a
    call CopyMapRaw
    xor a
    ldh [rVBK], a
    ret

; Read width and height before copying raw map rows.
ReadMapRaw:


jr_000_060c:
    ld a, [hl+]
    ldh [hReadWidth], a
    ld a, [hl+]
    ldh [hReadHeight], a

; Copy width bytes per row and advance the row base by $20.
CopyMapRaw:

Call_000_0612:
jr_000_0612:
    push bc
    ldh a, [hReadWidth]
    ld e, a

; Copy the next raw tile or attribute byte in the current row.
CopyMapRawByte:
jr_000_0616:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec e
    jr nz, CopyMapRawByte

    pop bc
    ld a, $20

Jump_000_061f:
    add c

Call_000_0620:
    ld c, a
    ld a, $00
    adc b
    ld b, a
    ldh a, [hReadHeight]
    dec a
    ldh [hReadHeight], a
    jr nz, CopyMapRaw

    ret

; Read one marker and continue RLE run state from tiles into attributes.
; The first pass uses the current VRAM bank; the second uses bank 1, then returns to bank 0.
ReadRlePair:


jr_000_062d:
    ld a, [hl+]
    ldh [hReadWidth], a

Call_000_0630:
    push af
    ld a, [hl+]
    ldh [hReadHeight], a
    push af
    ld a, [hl+]
    ldh [hRleMark], a
    xor a
    ld d, a
    call CopyMapRle
    pop af
    ldh [hReadHeight], a

Call_000_0640:
    pop af
    ldh [hReadWidth], a
    ld bc, _SCRN0
    ld a, $01
    ldh [rVBK], a

Call_000_064a:
    call CopyMapRle
    xor a
    ldh [rVBK], a
    ret

; Read dimensions and marker, clear the run flag, then copy RLE map rows.
ReadMapRle:


Jump_000_0651:
jr_000_0651:
    ld a, [hl+]
    ldh [hReadWidth], a
    ld a, [hl+]
    ldh [hReadHeight], a
    ld a, [hl+]

Jump_000_0658:
    ldh [hRleMark], a
    xor a
    ld d, a

; Decode width bytes per row and retain DE run state across rows.
CopyMapRle:

Call_000_065c:
jr_000_065c:
    push bc
    ldh a, [hReadWidth]
    push af

; Decode and write the next byte in the current RLE row.
CopyMapRleByte:
jr_000_0660:
    call ReadRleByte
    ld [bc], a
    inc bc
    ldh a, [hReadWidth]
    dec a
    ldh [hReadWidth], a
    jr nz, CopyMapRleByte

    pop af
    ldh [hReadWidth], a
    pop bc
    ld a, c
    add $20
    ld c, a
    ld a, b
    adc $00
    ld b, a
    ldh a, [hReadHeight]
    dec a
    ldh [hReadHeight], a
    jr nz, CopyMapRle

Call_000_067f:
    ret
; END MODULE map_read.asm
; BEGIN MODULE gfx_lz.asm

; Decode HL to BC until DE bytes have been written; retain the original reference arithmetic.
DecodeLz:


Jump_000_0680:
    ld a, c
    ldh [hLzDstLo], a
    ld a, b
    ldh [hLzDstHi], a
    ld a, e
    ldh [hLzLenLo], a
    ld a, d
    ldh [hLzLenHi], a
    ld de, $0000

Call_000_068f:
    xor a
    ldh [hLzBitsLo], a
    ldh [hLzBitsHi], a

; Advance the LZ flag bit and decode the next literal or reference.
LzNextToken:

Jump_000_0694:
jr_000_0694:
    ldh a, [hLzBitsLo]
    ld c, a
    ldh a, [hLzBitsHi]
    ld b, a
    srl b
    rr c
    ld a, c
    ldh [hLzBitsLo], a
    ld a, b
    ldh [hLzBitsHi], a
    bit 0, b
    jr nz, LzCheckTokenBit

    ld a, [hl+]
    ldh [hLzBitsLo], a
    ld c, a
    ld a, $ff
    ldh [hLzBitsHi], a

; Use the low flag bit to choose a literal or a back-reference.
LzCheckTokenBit:
jr_000_06b0:
    bit 0, c
    jr z, LzReadReference

    ld a, [hl+]
    call PutLzByte
    jr nz, LzNextToken

    ret


; Read the two-byte reference token and save the following source position.
LzReadReference:
jr_000_06bb:
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    push af
    ld a, l
    ldh [hLzSrcLo], a

Jump_000_06c2:
    ld a, h
    ldh [hLzSrcHi], a
    ld l, c
    pop af
    ld c, a
    swap a
    and $0f
    ld h, a
    ld a, d
    and $f8
    or h
    ld h, a
    ld a, d
    cp h
    jr z, LzCheckReferenceLow

    jr nc, LzResolveReference

    jr LzWrapReference

; Compare the low reference offset with the current output offset.
; Equality repeats this comparison without advancing the source or output.
LzCheckReferenceLow:
jr_000_06da:
    ld a, e
    cp l
    jr z, LzCheckReferenceLow

    jr nc, LzResolveReference

; Subtract 400h from the reference offset before adding the destination base.
LzWrapReference:
jr_000_06e0:
    push bc
    ld bc, $fc00
    add hl, bc
    pop bc

; Add the output base address and derive the reference copy length.
LzResolveReference:
jr_000_06e6:
    push bc
    ldh a, [hLzDstLo]
    ld c, a
    ldh a, [hLzDstHi]
    ld b, a
    add hl, bc
    pop bc
    ld a, c
    and $0f
    inc a
    inc a
    inc a
    ld c, a
    ld b, $00

; Copy the next byte from the resolved reference.
LzCopyReferenceByte:
jr_000_06f8:
    ld a, [hl+]
    call PutLzByte

Jump_000_06fc:
    ret z

    inc b
    ld a, c
    cp b

Jump_000_0700:
    jr nz, LzCopyReferenceByte

    ldh a, [hLzSrcLo]
    ld l, a
    ldh a, [hLzSrcHi]
    ld h, a
    jp LzNextToken


    ret

; Write A at saved destination plus DE, advance DE, and return Z only at the saved length.
PutLzByte:


Call_000_070c:
    push hl
    push af
    ldh a, [hLzDstLo]
    ld l, a
    ldh a, [hLzDstHi]
    ld h, a

Jump_000_0714:
    add hl, de
    pop af
    ld [hl], a

Jump_000_0717:
    inc de
    ldh a, [hLzLenHi]
    cp d

Jump_000_071b:
    jr nz, PutLzByteDone

    ldh a, [hLzLenLo]
    cp e

Call_000_0720:
; Restore HL and return after testing the output byte count.
PutLzByteDone:
jr_000_0720:
    pop hl
    ret
; END MODULE gfx_lz.asm
; BEGIN MODULE timer_call.asm

; Set video request bit 4 and wait for VBlank to start the timer interrupt.
RequestTimer:


Call_000_0722:
    ld hl, hVideoFlags
    set 4, [hl]
    jp WaitFrame

; Enable VBlank, disable the timer interrupt and timer, and return the saved TIMA byte.
StopTimer:


Call_000_072a:
    ldh a, [rIE]
    or $01
    and $fb
    ldh [rIE], a
    ldh a, [rTIMA]

Call_000_0734:
    push af
    xor a
    ldh [rTAC], a
    pop af
    ret
; END MODULE timer_call.asm
; BEGIN MODULE frame.asm

; Save all registers, run the frame service, restore ROM bank, then RETI.
TimerIrq:


Jump_000_073a:
    push af
    push bc

Jump_000_073c:
    push de
    push hl
    call TickAudio
    ldh a, [hRomBank]

Jump_000_0743:
    ld [rROMB0], a

Call_000_0746:
    pop hl
    pop de
    pop bc

Jump_000_0749:
    pop af
    reti

; Request a live BG/OBJ palette upload by setting hVideoFlags bit 0; preserve HL.
; This entry copies no colors and does not wait for VBlank.
RequestPals:


Call_000_074b:
    push hl
    ld hl, hVideoFlags
    set 0, [hl]
    pop hl
    ret

; Start hFrameTick at one, wait and poll input until it exceeds A, then reset it to one.
WaitTicks:


Call_000_0753:
Jump_000_0753:
    push af
    ld hl, hFrameTick
    ld a, $01
    ld [hl], a
    pop af

; Wait and poll input until the frame tick passes the requested count.
WaitTicksNextFrame:
jr_000_075b:
    call WaitFrame

Jump_000_075e:
    push af
    call PollJoy
    pop af
    cp [hl]
    jr nc, WaitTicksNextFrame

Jump_000_0766:
    ld [hl], $01
    ret
; END MODULE frame.asm
; BEGIN MODULE rom_bank.asm

; Clear ROM high/RAM bank registers, select ROM bank 1, reset the HRAM stack, and select audio bank 4.
InitBanks:


Call_000_0769:
    xor a

Jump_000_076a:
    ld [rROMB1], a
    ld [rRAMB], a
    ld a, $01
    ld [rROMB0], a

Jump_000_0775:
    ldh [hRomBank], a
    ld a, $fe
    ldh [hStackPtr], a
    ld a, $04
    ld [wAudioBank], a
    ret

; A = bank; save the previous ROM bank on the shared HRAM byte stack.
; Script calls also store return-pointer bytes on this stack.
PushRomBank:
Call_000_0781:
    push af

Jump_000_0782:
    ldh a, [hRomBank]
    call PushHramByte
    pop af
    ldh [hRomBank], a
    ld [rROMB0], a
    ret

; Restore the most recently saved ROM bank; preserve A.
PopRomBank:
Call_000_078e:
Jump_000_078e:
    push af
    call PopHramByte
    ldh [hRomBank], a
    ld [rROMB0], a
    pop af
    ret


; Store A at the current HRAM stack index, then use the decremented index; preserve AF and BC.
PushHramByte:
Call_000_0799:
    push bc
    push af
    ldh a, [hStackPtr]
    ld c, a
    dec a
    ldh [hStackPtr], a
    pop af
    ldh [c], a
    pop bc

Jump_000_07a4:
    ret


; Increment the HRAM stack index, return its byte in A, and preserve BC.
PopHramByte:
Call_000_07a5:
    push bc
    ldh a, [hStackPtr]
    inc a
    ldh [hStackPtr], a
    ld c, a
    ldh a, [c]
    pop bc
    ret

; Write $0a to the cartridge RAM enable register.
EnableRam:


Call_000_07af:
    ld a, $0a
    ld [rRAMG], a
    ret

; Write zero to the cartridge RAM enable register.
DisableRam:


Call_000_07b5:
    xor a
    ld [rRAMG], a
    ret
; END MODULE rom_bank.asm
; BEGIN MODULE audio_call.asm

; Skip disabled audio or mark a deferred tick while busy; otherwise run the engine in WRAM bank 7.
TickAudio:


Call_000_07ba:
    ld hl, wFrameFlags
    ld a, [hl]
    bit 0, a
    ret z

    bit 5, a

Jump_000_07c3:
    jr z, TickAudioRunEngine

    set 7, [hl]
    ret


; Run the audio update with its ROM bank selected and WRAM bank seven active.
TickAudioRunEngine:
jr_000_07c8:
    ld a, [wAudioBank]
    ld [rROMB0], a
    ldh a, [rSVBK]
    push af
    ld a, $07
    ldh [rSVBK], a
    call UpdateAudio
    pop af
    ldh [rSVBK], a
    ld hl, wFrameFlags
    set 0, [hl]

Jump_000_07e0:
    ret

; Initialize the selected audio ROM bank with WRAM bank 7, then restore both banks.
InitAudio:


Call_000_07e1:
    ld a, [wAudioBank]
    ld [rROMB0], a
    ldh a, [rSVBK]
    push af
    ld a, $07
    ldh [rSVBK], a
    call ResetAudio
    pop af
    ldh [rSVBK], a
    ldh a, [hRomBank]
    ld [rROMB0], a
    ret

; Read the retained audio ID and compare it with zero; preserve BC and restore the WRAM bank.
ReadAudioId:


    push bc
    ldh a, [rSVBK]
    push af
    ld a, $07

Call_000_0800:
Jump_000_0800:
    ldh [rSVBK], a
    ld a, [wAudioId]
    ld b, a
    pop af
    ldh [rSVBK], a
    ld a, b
    pop bc
    cp $00
    ret

; Submit audio ID A under the busy flag, preserve BC/HL/DE, then wait for a frame.
PlayAudio:


Call_000_080e:
Jump_000_080e:
    push bc
    push hl
    push de
    ld b, a
    ld a, [wFrameFlags]
    or $20
    ld [wFrameFlags], a
    call RunAudioCmd
    pop de
    pop hl

Jump_000_081f:
    pop bc
    call WaitFrame
    ret

; Submit audio ID A but restore the retained ID afterward; preserve BC/HL/DE without a frame wait.
PlayAudioKeep:


    push bc
    push hl
    push de
    ld b, a
    ld a, [wFrameFlags]
    or $20
    ld [wFrameFlags], a
    ld a, [wAudioId]
    push af
    call RunAudioCmd
    pop af
    ld [wAudioId], a
    pop de

Jump_000_083c:
    pop hl

Jump_000_083d:
    pop bc
    ret

; Submit B through wAudioReq in WRAM bank 7, restore the ROM bank, clear busy, then restore WRAM.
RunAudioCmd:


Call_000_083f:
Jump_000_083f:
    ldh a, [rSVBK]
    push af
    ld a, $07

Jump_000_0844:
    ldh [rSVBK], a
    ld a, b
    ld [wAudioReq], a
    ld a, [wAudioBank]
    call PushRomBank

Jump_000_0850:
    call SelectAudio
    call PopRomBank
    ld a, [wFrameFlags]
    and $df
    ld [wFrameFlags], a
    pop af
    ldh [rSVBK], a
    ret
; END MODULE audio_call.asm
INCLUDE "main.asm"
; BEGIN MODULE card_gfx.asm

; Load blackjack card tiles into VRAM bank one, then select VRAM bank zero.
LoadCardGfx:

    ld a, $01

Call_000_09c3:
    ldh [rVBK], a
    ld a, UiGfxIdBlackjackCardsLow
    call ReadUiGfx
    ld a, UiGfxIdBlackjackCardsHigh
    call ReadUiGfx
    ld a, $00
    ldh [rVBK], a
    ret
; END MODULE card_gfx.asm
; BEGIN MODULE boot_gfx.asm

; Load the title low and high tile blocks.
LoadTitleGfx:


Call_000_09d4:
    ld a, UiGfxIdTitleLow
    call ReadUiGfx
    ld a, UiGfxIdTitleHigh
    call ReadUiGfx
    ret

; Load the developer-logo low tiles and shared boot text high tiles.
LoadBootGfx:


Call_000_09df:
    ld a, UiGfxIdDeveloperLogoLow
    call ReadUiGfx
    ld a, UiGfxIdBootTextHigh
    call ReadUiGfx
    ret
; END MODULE boot_gfx.asm
; BEGIN MODULE save_gfx.asm

; Load the save-screen low and high tile blocks.
LoadSaveGfx:


Call_000_09ea:
    ld a, UiGfxIdSaveScreenLow

Call_000_09ec:
    call ReadUiGfx
    ld a, UiGfxIdSaveScreenHigh
    call ReadUiGfx
    ret
; END MODULE save_gfx.asm
; BEGIN MODULE ui_extra_gfx.asm

; Load extra regional UI graphics: US uses ten/five for boot; JP uses eight/nine.
LoadExtraUiGfx:


Call_000_09f5:
    ld a, UiGfxIdPublisherLogoLow
    call ReadUiGfx
    ld a, UiGfxIdBootTextHigh
    call ReadUiGfx

Call_000_09ff:
    ret
; END MODULE ui_extra_gfx.asm
; BEGIN MODULE ui_aux_gfx.asm

; Load the auxiliary low/high tiles used by the audio test and credits.
LoadAuxGfx:


Call_000_0a00:
Jump_000_0a00:
    ld a, UiGfxIdAuxLow

Call_000_0a02:
Jump_000_0a02:
    call ReadUiGfx
    ld a, UiGfxIdAuxHigh

Call_000_0a07:
    call ReadUiGfx
    ret
; END MODULE ui_aux_gfx.asm
INCLUDE "gfx_base.asm"
INCLUDE "scene_gfx.asm"
; BEGIN MODULE rng_call.asm

; Call the bank-2 random step while preserving HL/BC and restoring the ROM bank.
NextRandom:


Call_000_0ba4:
    push hl
    push bc
    push af
    ld a, $02
    call PushRomBank
    pop af
    call StepRandom
    call PopRomBank
    pop bc
    pop hl
    ret
; END MODULE rng_call.asm
INCLUDE "scene.asm"
; BEGIN MODULE scene_draw.asm

; Draw through row masks; wSceneBlank selects blank cells.
DrawSceneMap:
Call_000_0d87:
    ld a, [wCaseId]
    cp $00
    jr nz, SceneDrawCase2Cue

    ld a, $27
    jr SceneDrawInitSteps

; Select audio cue 1D for Case II scene drawing.
SceneDrawCase2Cue:
jr_000_0d92:
    ld a, $1d

; Play the selected cue and load the effect step count.
SceneDrawInitSteps:
jr_000_0d94:
    call PlayAudio
    call ReadSceneMap
    push bc
    push hl
    ld bc, SceneFxSteps
    ld a, [wSceneFx]
    ld l, a
    ld h, $00
    add hl, bc
    ld a, [hl]
    ld [wDrawSteps], a
    pop hl
    pop bc
    xor a
    ld [wDrawStep], a

; Reset the row index at the start of an effect step.
SceneDrawNextStep:
jr_000_0db0:
    xor a
    ld [wDrawRow], a

; Read the effect mask for the current row.
SceneDrawNextRow:
jr_000_0db4:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ReadSceneMask
    call PopRomBank
    ld de, $0000

; Shift out the next of fourteen row-mask bits.
SceneDrawNextColumn:
jr_000_0dc4:
    ; Consume bits 0 through 13 as columns from left to right.
    ld hl, wDrawMask+1
    srl [hl]
    dec hl
    rr [hl]
    jr nc, SceneDrawAdvanceColumn

Call_000_0dce:
    push de
    call DrawSceneCell
    pop de

; Advance the column, row, or effect step after the mask bit.
SceneDrawAdvanceColumn:
jr_000_0dd3:
    inc e
    ld a, e
    cp $0e
    jr nz, SceneDrawNextColumn

    ld a, [wDrawRow]
    inc a
    ld [wDrawRow], a
    cp $0e
    jr nz, SceneDrawNextRow

    call SubmitMapQueue
    call WaitFrame
    ld a, [wDrawStep]
    inc a
    ld [wDrawStep], a
    ld hl, wDrawSteps
    cp [hl]
    jr nz, SceneDrawNextStep

    ret

SceneFxSteps:
    db $07, $07, $07, $07, $07, $07, $06

; DE = column; stage and queue one cell from wDrawRow.
DrawSceneCell:
    ld a, $01
    ld [wCellRect], a
DEF Call_000_0e03 EQU $0e03 ; Legacy label inside an operand.
    ld [wCellRect+1], a

Jump_000_0e07:
    call StageSceneCell
    call SceneCellAddr
    ld hl, wCellRect
    call QueueMapRect
    ret


; Stage the map cell, or tile $ff and attribute $07 during the blank pass.
StageSceneCell:
Call_000_0e14:
    ld a, [wSceneBlank]
    cp $00
    jr z, StageSceneMapCell

    ld a, $ff
    ld [wCellTile], a
    ld a, $07
    ld [wCellAttr], a
    ret


; Read a tile and attribute from the selected scene map cell.
StageSceneMapCell:
jr_000_0e26:
    ld a, [wDrawRow]
    add a
    ld l, a
    add a
    add a
    add a
    sub l
    ld l, a
    ld h, $00
    add hl, hl
    add hl, de
    ld a, [wMapPtr]
    ld c, a
    ld a, [wMapPtr+1]
    ld b, a
    add hl, bc
    ld a, [hl]
    ld [wCellTile], a
    ld bc, $000e
    add hl, bc
    ld a, [hl]
    ld [wCellAttr], a
    ret


; Return BC = $9800 + row*32 + column.
SceneCellAddr:
Call_000_0e4a:
    ld a, [wDrawRow]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, de
    ld bc, _SCRN0
    add hl, bc
    ld c, l
    ld b, h
    ret
; END MODULE scene_draw.asm
; BEGIN MODULE scene_pal_clear.asm

; Zero the first seven background palettes, request their transfer, and wait one frame.
ClearScenePals:


Call_000_0e5d:
    ld hl, wBgPal
    ld d, $38
    xor a

; Clear the next byte of the first seven background palettes.
ClearScenePalNextByte:
jr_000_0e63:
    ld [hl+], a
    dec d
    jr nz, ClearScenePalNextByte

    call RequestPals
    call WaitFrame
    ret
; END MODULE scene_pal_clear.asm
; BEGIN MODULE scene_copy.asm

; Stage the map, queue a 14x14 transfer to $9800, and wait for completion.
CopySceneMap:
Call_000_0e6e:
    call ReadSceneMap
    ld a, $0e
    ld [wSceneRect], a
    ld [wSceneRect+1], a
    call QueueSceneMap
    call SubmitMapQueue

Jump_000_0e7f:
    call WaitVideo
    ret

; Queue the staged scene rectangle at tile-map address $9800.
QueueSceneMap:


Call_000_0e83:
    ld bc, _SCRN0
    ld hl, wSceneRect
    call QueueMapRect
    ret
; END MODULE scene_copy.asm
; BEGIN MODULE cursor_hit.asm

; Copy four bounds from the room object pointer, test the cursor, and preserve DE, BC, and HL.
ReadCursorBox:


Call_000_0e8d:
    push de
    push bc
    push hl
    ld de, $0000

; Copy the next of four room-object cursor bounds.
CopyCursorBoundByte:
jr_000_0e93:
    ld a, [wRoomObjPtr]
    ld l, a
    ld a, [wRoomObjPtr+1]
    ld h, a
    add hl, de
    ld a, [hl]
    ld hl, wCursorBounds
    add hl, de
    ld [hl], a
    inc e
    ld a, e
    cp $04
    jr c, CopyCursorBoundByte

    call TestCursorBox
    pop hl
    pop bc
    pop de
    ret

; Clear result bit seven, then set it when cursor X and Y lie within both inclusive bounds.
TestCursorBox:


Call_000_0eaf:
    ld a, [wStateResult]
    and $7f
    ld [wStateResult], a
    ld hl, wCursorBounds
    ld a, [wCursorX]
    cp [hl]
    jr nc, CursorBoxCheckMaxX

    ret


; Test whether cursor X is at or below its upper bound.
CursorBoxCheckMaxX:
jr_000_0ec1:
    inc hl
    cp [hl]
    jr c, CursorBoxCheckMinY

Call_000_0ec5:
    jr z, CursorBoxCheckMinY

    ret


; Test whether cursor Y reaches its lower bound.
CursorBoxCheckMinY:
jr_000_0ec8:
    inc hl
    ld a, [wCursorY]
    cp [hl]
    jr nc, CursorBoxCheckMaxY

    ret


; Test whether cursor Y is at or below its upper bound.
CursorBoxCheckMaxY:
jr_000_0ed0:
    inc hl
    cp [hl]
    jr c, CursorBoxMarkHit

    jr z, CursorBoxMarkHit

    ret


; Set result bit seven after both coordinates satisfy the bounds.
CursorBoxMarkHit:
jr_000_0ed7:
    ld a, [wStateResult]
    or $80
    ld [wStateResult], a
    ret
; END MODULE cursor_hit.asm
; BEGIN MODULE obj_list.asm
; Scan seven-byte room records and build the terminated X/Y/object list.
BuildObjList:


Call_000_0ee0:
    ld a, [wCaseId]
    cp $00
    jr nz, ObjListUseCase2Refs

    ld a, $05
    ld de, C1EntryRefs
    jr ObjListReadRoomPtr

; Use the Case II room-object pointer table.
ObjListUseCase2Refs:
jr_000_0eee:
    ld a, $05
    ld de, Case2RoomObjects

; Resolve the current room to its seven-byte object records.
ObjListReadRoomPtr:
jr_000_0ef3:
    call PushRomBank
    ld a, [wRoomId]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, de
    ld a, [hl+]

Call_000_0eff:
    ld [wRoomObjPtr], a
    ld a, [hl]

Jump_000_0f03:
    ld [wRoomObjPtr+1], a
    ld hl, wObjList
    ld a, l
    ld [wObjListPtr], a
    ld a, h
    ld [wObjListPtr+1], a

Call_000_0f11:
Jump_000_0f11:
; Read the next room-object record or append the end marker.
ObjListScanRecord:
jr_000_0f11:
    ld a, [wRoomObjPtr]
    ld l, a
    ld a, [wRoomObjPtr+1]
    ld h, a
    ld a, [hl]
    cp $ff
    jr nz, ObjListCheckRule

    push af
    ld a, [wObjListPtr]
    ld l, a
    ld a, [wObjListPtr+1]
    ld h, a
    pop af
    ld [hl], a
    jp PopRomBank


; Read the rule byte from a nonterminal room-object record.
ObjListCheckRule:
jr_000_0f2c:
    ld bc, $0004
    add hl, bc

Jump_000_0f30:
    ld a, [hl]
    bit 7, a
    jr nz, ObjListApplyRule

    call NextRoomObj
    jr ObjListScanRecord

; Run the object rule and attempt to add its drawable object.
ObjListApplyRule:
jr_000_0f3a:
    ld [wObjRule], a
    inc hl
    inc hl

Jump_000_0f3f:
    ld a, [hl]
    ld [wDrawObj], a
    push af
    ld a, $02
    call PushRomBank
    pop af
    call C1ObjRule
    call PopRomBank

Call_000_0f50:
Jump_000_0f50:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call AddRoomObj
    call PopRomBank

; Advance to the next room-object record.
ObjListNextRecord:
jr_000_0f5d:
    call NextRoomObj
    jr ObjListScanRecord
; Unwind the rule call and restore the room bank, then advance the room record.
SkipRoomObj:

Jump_000_0f62:
    call PopRomBank
    pop af
    jr ObjListNextRecord
; Advance the room-object record pointer by seven bytes.
NextRoomObj:

Call_000_0f68:
    ld a, [wRoomObjPtr]
    ld l, a
    ld a, [wRoomObjPtr+1]
    ld h, a
    ld bc, $0007
    add hl, bc
    ld a, l
    ld [wRoomObjPtr], a
    ld a, h
    ld [wRoomObjPtr+1], a
    ret
; END MODULE obj_list.asm
INCLUDE "text_select.asm"
INCLUDE "name_form.asm"
; BEGIN MODULE msg_returns.asm

; Return immediately before the script runner displays a stream-zero message.
BeforeMsg0:


Call_000_10c3:
Jump_000_10c3:
    ret

; Return immediately before the script runner displays a stream-one message.
BeforeMsg1:


Call_000_10c4:
    ret

; Return immediately before the script runner displays a stream-two message.
BeforeMsg2:


Call_000_10c5:
    ret

; Retain the adjacent original return instruction.
SpareMsgReturn:


    ret
; END MODULE msg_returns.asm
INCLUDE "text_engine.asm"
INCLUDE "room_item.asm"
; BEGIN MODULE cursor_call.asm

; Preserve HL, BC, and DE while calling the bank-1 cursor with the original A.
DrawRoomCursor:
    push hl
    push bc
    push de
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawCursor
    call PopRomBank
    pop de
    pop bc
    pop hl
    ret
; END MODULE cursor_call.asm
; BEGIN MODULE obj_draw.asm
; Preserve HL, BC, and DE while drawing the current room-object list.
DrawRoomObjs:


Call_000_1875:
    push hl
    push bc
    push de
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank
    pop de
    pop bc
    pop hl
    ret

; Preserve HL, BC, and DE while drawing the cursor, then the room-object list.
DrawCursorObjs:


Call_000_1889:
    push hl
    push bc
    push de

Call_000_188c:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawCursor
    call PopRomBank
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank
    pop de
    pop bc
    pop hl
    ret

; Skip sprite ID $ff; otherwise call bank-two DrawUiSprite with the original A, preserving HL, BC, and DE.
DrawUiObj:


Call_000_18aa:
    cp $ff
    ret z

    push hl
    push bc
    push de
    push af
    ld a, $02
    call PushRomBank
    pop af
    call DrawUiSprite
    call PopRomBank
    pop de
    pop bc

Jump_000_18bf:
    pop hl
    ret
; A = sprite ID; skip $ff and call the case-specific sprite writer in bank 2.
DrawSprite:


Call_000_18c1:
Jump_000_18c1:
    cp $ff

Jump_000_18c3:
    ret z

    push hl
    push bc
    push de
    push af
    ld a, $02
    call PushRomBank
    pop af
    call DrawCaseSprite
    call PopRomBank
    pop de
    pop bc
    pop hl
    ret
; A = object ID; draw its first animation frame through bank 2.
DrawObjSprite:


Call_000_18d8:
    cp $ff
    ret z

    push hl

Call_000_18dc:
    push bc
    push de
    push af
    ld a, $02
    call PushRomBank
    pop af
    call DrawObjFrame
    call PopRomBank
    pop de
    pop bc
    pop hl
    ret
; END MODULE obj_draw.asm
; BEGIN MODULE scene_pal.asm

; A = palette ID; copy BG and object sets into the next-palette buffers.
StagePals:
Call_000_18ef:
    push af
    call StageBgPal
    pop af
    call StageObjPal
    ret

; A = palette ID; copy 64 bytes to wBgPalNext.
StageBgPal:
Call_000_18f8:
    push hl
    push bc
    push de
    push af
    ld a, [wCaseId]

Call_000_18ff:
Jump_000_18ff:
    ld l, a

Jump_000_1900:
    ld h, $00
    ld bc, BgPalBanks
    add hl, bc
    ld a, [hl]
    call PushRomBank
    ld a, [wCaseId]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, BgPalTables
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    pop af
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    ld d, $40
    ld hl, wBgPalNext

; Copy the next background-palette byte into staging.
StageBgPalNextByte:
jr_000_1926:
    ld a, [bc]
    ld [hl+], a
    inc bc
    dec d
    jr nz, StageBgPalNextByte

    call PopRomBank
    pop de
    pop bc
    pop hl
    ret

; A = palette ID; copy 64 bytes to wObjPalNext.
StageObjPal:
Call_000_1933:
    push hl
    push bc
    push de
    push af
    ld a, [wCaseId]
    ld l, a
    ld h, $00
    ld bc, ObjPalBanks
    add hl, bc
    ld a, [hl]
    call PushRomBank
    ld a, [wCaseId]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, ObjPalTables
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    pop af
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    ld d, $40
    ld hl, wObjPalNext

; Copy the next object-palette byte into staging.
StageObjPalNextByte:
jr_000_1961:
    ld a, [bc]
    ld [hl+], a
    inc bc
    dec d
    jr nz, StageObjPalNextByte

    call PopRomBank
    pop de
    pop bc
    pop hl
    ret
; END MODULE scene_pal.asm
; BEGIN MODULE ui_pal.asm

; Copy bank $0a entry A to the live BG palette buffer and request palette upload.
LoadUiPal:


    push de
    push af
    ld a, UiPaletteRomBank
    call PushRomBank
    pop af
    sla a
    ld c, a
    ld b, $00
    ld hl, UiPalRefs
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a
    ld d, UiPaletteByteCount
    ld hl, wBgPal

; Copy the next UI palette byte into the live buffer.
LoadUiPalNextByte:
jr_000_1988:
    ld a, [bc]
    ld [hl+], a
    inc bc
    dec d
    jr nz, LoadUiPalNextByte

    call PopRomBank
    call RequestPals
    pop de
    ret

; Stage 64 BG bytes from UiMapPalRefs using the original eight-bit doubled index.
StageUiMapPal:
StageMapPal:


Call_000_1996:
    push de
    push af
    ld hl, UiMapPalRefs
    ld a, UiPaletteRomBank
    jr StageUiPalSelectEntry

; Stage 64 BG palette bytes from bank $0a table $4000 through the shared copy path.
StageUiBg:

    push de
    push af
    ld hl, UiPalRefs
    ld a, UiPaletteRomBank

; Select a UI or map palette table entry.
StageUiPalSelectEntry:
jr_000_19a6:
    call PushRomBank
    pop af
    sla a
    ld c, a
    ld b, $00
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a
    ld d, UiPaletteByteCount
    ld hl, wBgPalNext

; Copy the next UI background-palette byte into staging.
StageUiBgNextByte:
jr_000_19b9:
    ld a, [bc]
    ld [hl+], a
    inc bc
    dec d
    jr nz, StageUiBgNextByte

    call PopRomBank
    pop de
    ret

; Stage 64 OBJ bytes from UiPalRefs into wObjPalNext, preserving DE.
StageUiObjPal:
StageUiObj:


Call_000_19c4:
    push de
    push af
    ld a, UiPaletteRomBank
    call PushRomBank
    pop af
    sla a
    ld c, a
    ld b, $00
    ld hl, UiPalRefs
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a
    ld d, UiPaletteByteCount
    ld hl, wObjPalNext

; Copy the next UI object-palette byte into staging.
StageUiObjNextByte:
jr_000_19de:
    ld a, [bc]
    ld [hl+], a
    inc bc
    dec d
    jr nz, StageUiObjNextByte

    call PopRomBank
    pop de
    ret
; END MODULE ui_pal.asm
; BEGIN MODULE ui_res.asm

; Stage 64 map-palette bytes in bank $0a, restore the caller bank, then read bank 9.
; Both map/palette offsets use eight-bit A*2; neither path checks the index bound.
ReadUiMap:


Call_000_19e9:
    push af
    call StageUiMapPal
    ld a, UiResourceRomBank
    call PushRomBank
    ld hl, UiMapRefs
    pop af
    sla a
    ld c, a
    xor a
    ld b, a
    add hl, bc
    ld c, l
    ld b, h
    ld a, [bc]

Call_000_19ff:
Jump_000_19ff:
    ld l, a

Jump_000_1a00:
    inc bc

Jump_000_1a01:
    ld a, [bc]

Jump_000_1a02:
    ld h, a
    inc bc
    call ReadBgMap
    call PopRomBank
    ret
BgPalBanks:
    db $0a, $0b
BgPalTables:
    dw C1BgPalRefs, C2BgPalRefs
ObjPalBanks:
    db $0a, $0b
ObjPalTables:
    dw C1ObjPalRefs, C2ObjPalRefs

; Read the bank-9 graphics pointer using sixteen-bit A*2, with no index bound check.
; Preserve BC/DE and restore the caller ROM bank after decoding.
ReadUiGfx:

Call_000_1a17:
    push de
    push bc

Jump_000_1a19:
    push af
    ld bc, UiGfxRefs
    ld a, UiResourceRomBank
    call PushRomBank
    pop af
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld a, [hl+]
    ld b, a
    ld l, c
    ld h, b
    call ReadGfx
    call PopRomBank
    pop bc
    pop de
    ret
; END MODULE ui_res.asm
; BEGIN MODULE action_run.asm

; Resolve the Case I action; use its fallback when the code is $ff, otherwise enter bank 6.
RunC1Action:


Call_000_1a37:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call PickC1Action
    call PopRomBank
    ld a, [wActionCode]
    cp $ff
    jr nz, C1ActionStartScript

    push af
    ld a, $02
    call PushRomBank
    pop af
    call FallbackC1
    call PopRomBank
    ret


; Enter the Case I script bank after a nonfallback action code.
C1ActionStartScript:
jr_000_1a59:
    ld a, $06
    call PushRomBank
    jp StartC1Script

; Run the original completion helper, then restore the bank through a tail jump.
EndBankAction:


Jump_000_1a61:
    call ClearTextUI
    jp PopRomBank

; Internal early-exit continuation: pop the nested bank, discard the opcode-loop
; CPU return address into BC, clear the text UI, then pop the outer action bank.
EndNestedAction:


Jump_000_1a67:
    call PopRomBank
    pop bc
    call ClearTextUI
    jp PopRomBank

; Resume the existing script pointer without looking up another action entry.
; Case I selects bank six; Case II selects the bank from the primary wItemType.
RunAltAction:


Call_000_1a71:
    ld a, [wCaseId]
    cp $00
    jr nz, C2AltSelectScriptBank

    ld a, $06
    call PushRomBank
    jp LoopC1Script


; Select the Case II operation-type bank for the alternate script path.
C2AltSelectScriptBank:
jr_000_1a80:
    ld a, [wItemType]
    ld c, a
    add a
    add c
    ld c, a
    ld b, $00
    ld hl, C2ScriptTypes+2
    add hl, bc
    ld a, [hl-]
    call PushRomBank
    jp RunBankScript
; END MODULE action_run.asm
; BEGIN MODULE script_arg.asm
; Read one script byte into arg 0, advance the pointer, and return arg 0 in A.
ReadArg:

Call_000_1a94:
    ld a, [wScriptPtr]
    ld l, a
    ld a, [wScriptPtr+1]
    ld h, a
    ld a, [hl+]
    ld [wArg0], a

; Store the advanced script pointer and return the first argument.
ReadArgAdvancePointer:
jr_000_1aa0:
    ld a, l
    ld [wScriptPtr], a
    ld a, h
    ld [wScriptPtr+1], a
    ld a, [wArg0]
    ret

; Read two script bytes into args 0..1; advance the pointer and return arg 0.
; Conditional branches consume both target bytes even when the condition fails.
ReadArgs2:

Call_000_1aac:
    ld a, [wScriptPtr]
    ld l, a
    ld a, [wScriptPtr+1]
    ld h, a
    ld a, [hl+]
    ld [wArg0], a
    ld a, [hl+]
    ld [wArg1], a
    jr ReadArgAdvancePointer

; Read three script bytes into args 0..2; advance the pointer and return arg 0.
ReadArgs3:

Call_000_1abe:
    ld a, [wScriptPtr]
    ld l, a
    ld a, [wScriptPtr+1]

Jump_000_1ac5:
    ld h, a
    ld a, [hl+]
    ld [wArg0], a

Jump_000_1aca:
    ld a, [hl+]
    ld [wArg1], a
    ld a, [hl+]
    ld [wArg2], a
    jr ReadArgAdvancePointer

; Read four script bytes into args 0..3; advance the pointer and return arg 0.
ReadArgs4:

Call_000_1ad4:
    ld a, [wScriptPtr]
    ld l, a
    ld a, [wScriptPtr+1]
    ld h, a
    ld a, [hl+]
    ld [wArg0], a
    ld a, [hl+]
    ld [wArg1], a
    ld a, [hl+]
    ld [wArg2], a
    ld a, [hl+]
    ld [wArg3], a
    jr ReadArgAdvancePointer
; END MODULE script_arg.asm
; BEGIN MODULE script_return.asm

; Return to the native opcode loop without consuming arguments or a script-call frame.
; The loop continues at the next script byte; this is not the $ff terminator.
ScriptRet:

    ret

; Wait sixty ticks and return without consuming script arguments.
ScriptWait60:


    ld a, $3c
    call WaitTicks
    ret
; END MODULE script_return.asm
; BEGIN MODULE audio_test_call.asm

; Call the bank-two audio selection screen, then refresh lists if that call returns.
AudioTestCall:


Jump_000_1af5:
    push af
    ld a, AudioTestRomBank
    call PushRomBank
    pop af
    call AudioTest
    call PopRomBank
    call RefreshLists
    ret
; END MODULE audio_test_call.asm
; BEGIN MODULE script_text.asm

; Read a script argument, then show a family 0 message.
ScriptMsg0:


    call ReadArg

; Keep the original callback, then show the family 0 message passed in A.
ShowMsg0:

Call_000_1b09:
Jump_000_1b09:
    call BeforeMsg0
    call ShowText0
    ret

; Read a script argument, then show a family 1 message.
ScriptMsg1:


    call ReadArg

; Keep the original callback, then show the family 1 message passed in A.
ShowMsg1:

Call_000_1b13:
    call BeforeMsg1
    call ShowText1
    ret

; Read a script argument, then show a family 2 message.
ScriptMsg2:


    call ReadArg

; Keep the original callback, then show the family 2 message passed in A.
ShowMsg2:

Call_000_1b1d:
    call BeforeMsg2
    call ShowText2
    ret

; Read a script argument, then show a family 3 message.
ScriptMsg3:


    call ReadArg

; Show the family 3 message passed in A.
ShowMsg3:

Call_000_1b27:
Jump_000_1b27:
    call ShowText3
    ret
; END MODULE script_text.asm
; BEGIN MODULE script_branch.asm

; Read a two-byte script target; branch only when result bit 0 is set.
BranchIfSet:


Jump_000_1b2b:
    call ReadArgs2
    ld a, [wStateResult]
    and $01
    jr nz, BranchScript

    ret

; Read a two-byte script target; branch only when result bit 0 is clear.
BranchIfClear:


Jump_000_1b36:
    call ReadArgs2
    ld a, [wStateResult]

Jump_000_1b3c:
    and $01
    jr z, BranchScript

    ret

; Copy the existing two argument bytes into wScriptPtr.
BranchScript:


Jump_000_1b41:
jr_000_1b41:
    ld a, [wArg0]
    ld [wScriptPtr], a
    ld a, [wArg1]
    ld [wScriptPtr+1], a
    ret
; END MODULE script_branch.asm
; BEGIN MODULE state_result.asm
; Set result bit 0; retain the other result bits.
SetResult:


Call_000_1b4e:
Jump_000_1b4e:
    ld a, [wStateResult]
    set 0, a
    ld [wStateResult], a
    ret
; Clear result bit 0; retain the other result bits.
ClearResult:


Call_000_1b57:
Jump_000_1b57:
    ld a, [wStateResult]
    res 0, a
    ld [wStateResult], a
    ret
; END MODULE state_result.asm
; BEGIN MODULE script_flow.asm

; Set the complete operation-slot offset to $0000.
SelectSlot0:


Call_000_1b60:
    xor a
    ldh [hItemSlot], a
    ldh [hItemSlot+1], a
    ret

; Set the complete operation-slot offset to $0010.
SelectSlot1:


Call_000_1b66:
    ld a, OpSlotAlternate
    ldh [hItemSlot], a

Call_000_1b6a:
    xor a
    ldh [hItemSlot+1], a
    ret

; Save the pointer after the two target bytes: push low, then high on the shared HRAM stack.
; Set wCallBank to zero so ReturnScript restores only the pointer.
CallScript:


    call ReadArgs2
    ld a, [wScriptPtr]
    call PushHramByte
    ld a, [wScriptPtr+1]
    call PushHramByte
    xor a
    ld [wCallBank], a
    jp BranchScript

; Save the pointer after all three operands: push low, high, then the old ROM bank.
; wCallBank holds the target bank and is not itself saved on the HRAM stack.
CallBankScript:


    call ReadArgs3
    ld a, [wScriptPtr]
    call PushHramByte
    ld a, [wScriptPtr+1]
    call PushHramByte
    ld a, [wArg2]
    ld [wCallBank], a
    call PushRomBank
    jp BranchScript

; A nonzero wCallBank pops the saved ROM bank before the return pointer.
; This path neither clears wCallBank nor restores an earlier value of it.
ReturnScript:


    ld a, [wCallBank]
    cp $00
    jr z, ReturnScriptRestorePtr

    call PopRomBank

; Restore the saved script pointer after an optional bank pop.
ReturnScriptRestorePtr:
jr_000_1ba9:
    call PopHramByte
    ld [wScriptPtr+1], a
    call PopHramByte
    ld [wScriptPtr], a
    ret

; Read a two-byte target and replace the script pointer.
JumpScript:


    call ReadArgs2
    jp BranchScript

; Replace the ROM bank and script pointer without pushing either.
; Keep the outer action bank save and the existing wCallBank value.
JumpBankScript:


    call ReadArgs3
    ld a, [wArg2]
    ldh [hRomBank], a
    ld [rROMB0], a
    jp BranchScript
; END MODULE script_flow.asm
INCLUDE "script_flags.asm"
; BEGIN MODULE item_bits.asm

; Read a script item ID, then test its first item-bitmap bit.
ReadItemArg:


    call ReadArg
    jr ReadItemFlag

; Test the first item-bitmap bit using the absolute first-slot item value.
GetItemFirst:

    ld a, [wItemId]
; A = item ID; read its bit in the item bitmap at wItemFlags.
ReadItemFlag:

Call_000_1d66:
jr_000_1d66:
    call SelectItemFlag
    call ReadBit
    ret

; Read a script item ID, then set its first item-bitmap bit.
SetItemArg:


Call_000_1d6d:
    call ReadArg
    jr SetItemFlag

; Set the first item-bitmap bit using the absolute first-slot item value.
SetItemFirst:

    ld a, [wItemId]
; A = item ID; set its bit in the item bitmap.
SetItemFlag:

Call_000_1d75:
jr_000_1d75:
    call SelectItemFlag
    ld bc, BitMasks
    jp SetBit

; Consume a script byte, then clear the first item-bitmap bit using the absolute first-slot value.
ClearItemArg:


    call ReadArg

; Clear the first item-bitmap bit using the absolute first-slot item value.
ClrItemFirst:
    ld a, [wItemId]
; A = item ID; clear its bit in the item bitmap.
ClearItemFlag:

Call_000_1d84:
    call SelectItemFlag
    ld bc, ClearMasks
    jp ClearBit
; Select the item ID and bitmap at wItemFlags.
SelectItemFlag:

Call_000_1d8d:
    ld [wArg0], a
    ld bc, wItemFlags
    ld a, c
    ld [wBitPtr], a
    ld a, b
    ld [wBitPtr+1], a
    ret
; END MODULE item_bits.asm
; BEGIN MODULE item_state.asm

; Test the second item-bitmap bit using the absolute first-slot item value.
GetItem2First:


    ld a, [wItemId]
    jr ReadItemState

; Read a script item ID, then test its second item-bitmap bit.
ReadItem2Arg:

    call ReadArg

; A = item bit ID; read its bit from the wItemState bitmap into result bit 0.
ReadItemState:

Call_000_1da4:
jr_000_1da4:
    call SelectItemState
    call ReadBit
    ret

; Read a script item ID, then jump to the second item-bitmap setter.
SetItem2ArgA:

    call ReadArg
    jr SetItemState

; Set the second item-bitmap bit using the absolute first-slot item value.
SetItem2First:

    ld a, [wItemId]
    jr SetItemState

; Read a script item ID, then enter the second item-bitmap setter.
SetItem2Arg:

    call ReadArg

; A = item bit ID; set its bit in the wItemState bitmap.
SetItemState:

Call_000_1db8:
jr_000_1db8:
    call SelectItemState
    ld bc, BitMasks
    jp SetBit

; Clear the second item-bitmap bit using the absolute first-slot item value.
ClrItem2First:

    ld a, [wItemId]
    jr ClearItemState

; Read a script item ID, then clear its second item-bitmap bit.
ClearItem2Arg:

    call ReadArg

; A = item bit ID; clear its bit in the wItemState bitmap.
ClearItemState:

Call_000_1dc9:
jr_000_1dc9:
    call SelectItemState
    ld bc, ClearMasks
    jp ClearBit

; Select the item bit ID and bitmap at wItemState.
SelectItemState:

Call_000_1dd2:
    ld [wBitId], a
    ld bc, wItemState
    ld a, c
    ld [wBitPtr], a
    ld a, b
    ld [wBitPtr+1], a
    ret
; END MODULE item_state.asm
; BEGIN MODULE op_attr.asm

; Test the selected attribute bit 0, then read a target and branch when set.
BranchAttr0:


    call TestAttr0
    jp BranchIfSet

; Test the selected attribute bit 0, then read a target and branch when clear.
BranchNoAttr0:


    call TestAttr0
    jp BranchIfClear

; Read an indexed property 4 byte and test bit 0; zero leaves the existing result bit unchanged.
TestProp4:


    call ReadArg
    ld l, a
    ld h, $00
    ld bc, wProp4
    add hl, bc
    ld a, [hl]
    jr TestAttrBit0Value

; Clear result bit 0, then test bit 0 of the selected operation attribute.
TestAttr0:

Call_000_1dfa:
    call ClearResult
    ld bc, wOpAttr

Call_000_1e00:
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]

; Set the result when A bit zero is set; otherwise retain the current result.
TestAttrBit0Value:
jr_000_1e08:
    bit 0, a
    ret z

    jp SetResult

; Set bit 0 of the selected operation attribute.
SetAttr0:


Call_000_1e0e:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    or OpAttrBit0Mask
    ld [hl], a
    ret

; Clear first-slot attribute bit 0, except when a nonzero slot low byte and alternate type/value 3/1 select the current slot.
ClearAttr0:


Call_000_1e1d:
    ldh a, [hItemSlot]
    cp OpSlotPrimary
    jr z, ClearAttr0Primary

    ld a, [wItemType+OpSlotAlternate]
    cp $03
    jr nz, ClearAttr0Primary

    ld a, [wItemId+OpSlotAlternate]
    cp $01
    jr z, ClearAttr0Selected

; Clear bit zero of the primary attribute outside the alternate-item exception.
ClearAttr0Primary:
jr_000_1e31:
    ld a, [wOpAttr]
    and OpAttrBit0ClearMask
    ld [wOpAttr], a
    ret


; Clear bit zero in the selected slot for alternate type three and ID one.
ClearAttr0Selected:
jr_000_1e3a:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and OpAttrBit0ClearMask
    ld [hl], a
    ret

; Clear result bit 0, then test bit 1 of the selected operation attribute.
TestAttr1:


Call_000_1e49:
    call ClearResult
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and OpAttrBit1Mask
    ret z

    call SetResult
    ret

; Set bit 1 of the selected operation attribute.
SetAttr1:


Call_000_1e5e:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a

Call_000_1e67:
    add hl, bc
    ld a, [hl]
    or OpAttrBit1Mask
    ld [hl], a
    ret

; Clear bit 1 of the selected operation attribute.
ClearAttr1:


    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and OpAttrBit1ClearMask
    ld [hl], a
    ret

; Test the selected attribute bit 2, then read a target and branch when set.
BranchAttr2:


    call TestAttr2
    jp BranchIfSet

; Test the selected attribute bit 2, then read a target and branch when clear.
BranchNoAttr2:


    call TestAttr2
    jp BranchIfClear

; Clear result bit 0, then test bit 2 of the selected operation attribute.
TestAttr2:


Call_000_1e88:
    call ClearResult
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and OpAttrBit2Mask
    ret z

    call SetResult
    ret

; Set bit 2 of the selected operation attribute.
SetAttr2:


Call_000_1e9d:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    or OpAttrBit2Mask
    ld [hl], a
    ret

; Clear bit 2 of the selected operation attribute.
ClearAttr2:


Call_000_1eac:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and OpAttrBit2ClearMask
    ld [hl], a
    ret
; END MODULE op_attr.asm
; BEGIN MODULE room.asm
; Test the selected item state without fetching a script operand.
; Accepted exits consume one destination byte in Case I, two in Case II.
; Rejected exits consume neither destination byte and end the action.
CheckRoomExit:

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jr nz, PrepRoomMove

    ld a, [wCaseId]
    cp $00
    jr nz, RejectCase2RoomExit

    ld a, $63
    call ShowMsg2
    pop bc
    jp EndBankAction


; Show the Case II message when the selected exit is unavailable.
RejectCase2RoomExit:
jr_000_1ee0:
    ld a, $d1
    call ShowMsg0
    pop bc
    jp EndBankAction

; Save state and return without reading script arguments.
SaveStateRet:


    call SaveState
    ret

; Restore Case I objects and update room-dependent object flags before moving.
; Case II opcode $3b enters here without checking the selected exit state.
PrepRoomMove:

jr_000_1eed:
    ld a, [wCaseId]
    cp $00
    jr nz, RoomMoveSaveState

    push af
    ld a, $02

Call_000_1ef7:
    call PushRomBank
    pop af
    call RestoreC1Objs
    call PopRomBank
    ld bc, wItemId

Jump_000_1f04:
    ldh a, [hItemSlot]
    ld l, a

Jump_000_1f07:
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp C1DoorIdBlueCabPeoria
    jr nz, RoomMoveCheckYellowCabEntry

    ld a, C1CabIsYellow

Jump_000_1f12:
    call ClearObjFlag
    jr RoomMoveCheckCabFare

; Check the Peoria yellow-cab item before selecting the cab color.
RoomMoveCheckYellowCabEntry:
RoomMoveCheckItem28:
jr_000_1f17:
    cp C1DoorIdYellowCabPeoria
    jr nz, RoomMoveCheckCabFare

    ld a, C1CabIsYellow

Call_000_1f1d:
    call SetObjFlag

Jump_000_1f20:
; Read the pending cab fare flag before leaving the room.
RoomMoveCheckCabFare:
jr_000_1f20:
    ld a, C1CabFarePending
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, RoomMoveClearCabFare

    ld a, [wRoomId]
    cp C1RoomIdBlueCabPeoria
    jr z, RoomMoveSetBlueCabDebt

    cp C1RoomIdYellowCabPeoria
    jr z, RoomMoveSetYellowCabDebt

    jr RoomMoveClearCabFare

; Set the blue cab debt flag when leaving room 26h.
RoomMoveSetBlueCabDebt:
jr_000_1f39:
    ld a, C1BlueCabDebt
    call SetObjFlag
    jr RoomMoveClearCabFare

Call_000_1f40:
; Set the yellow cab debt flag when leaving room 27h.
RoomMoveSetYellowCabDebt:
jr_000_1f40:
    ld a, C1YellowCabDebt
    call SetObjFlag

; Clear the pending cab fare flag after the room check.
RoomMoveClearCabFare:
jr_000_1f45:
    ld a, C1CabFarePending
    call ClearObjFlag

; Save the current state before flushing room changes.
RoomMoveSaveState:
jr_000_1f4a:
    call SaveState

; Flush pending changes, then read destination arguments and enter the room.
; Direct entry through Case II opcode $4f skips the SaveState call above.
MoveRoomFlush:
    push af
    ld a, $02
    call PushRomBank

Call_000_1f53:
    pop af
    call FlushChanges
    call PopRomBank
    ld a, [wChangeMode]
    cp $01
    jr nz, MoveRoom

    ld a, $02
    ld [wChangeMode], a
    call RefreshLists

; Save the previous room, read the case-specific destination arguments, then enter it.
MoveRoom:

jr_000_1f69:
    ld a, [wRoomId]
    ld [wPrevRoom], a
    ld a, [wCaseId]
    cp $00
    jr nz, RoomMoveReadCase2Args

    call ReadArg
    jr RoomMoveChooseDestination

; Read two room IDs for a Case II move; arg 1 is not a bank or opcode.
RoomMoveReadCase2Args:
jr_000_1f7b:
    call ReadArgs2

Call_000_1f7e:
; Use argument zero unless it matches the current room, then use argument one.
RoomMoveChooseDestination:
jr_000_1f7e:
    ld a, [wRoomId]
    ld d, a
    ld a, [wArg0]
    cp d
    jr nz, EnterRoom

    ld a, [wArg1] ; Case I only reads arg 0 here; arg 1 can retain its previous value.

; A = new room ID; use previous-room effects, then draw its scene and objects.
EnterRoom:

Call_000_1f8b:
Jump_000_1f8b:
jr_000_1f8b:
    ld [wRoomId], a
    call ResetObjScroll
    ld a, [wCaseId]
    cp $00
    jr nz, EnterCase2Room

    push af
    ld a, $01
    call PushRomBank
    pop af
    call PickC1Fx
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PickC1Scene
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FillRoomPanel
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawC1Marks
    call PopRomBank
    jr EnterRoomDrawScene

; Select Case II scene effects, art, panel, and object marks.
EnterCase2Room:
jr_000_1fce:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call PickC2Fx
    call PopRomBank
    push af
    ld a, $03
    call PushRomBank
    pop af
    call PickC2Scene
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FillRoomPanel
    call PopRomBank
    push af
    ld a, $03

Jump_000_1ff8:
    call PushRomBank

Call_000_1ffb:
    pop af

Jump_000_1ffc:
    call DrawC2Marks

Jump_000_1fff:
    call PopRomBank

Jump_000_2002:
; Draw the selected scene and build the room object list.
EnterRoomDrawScene:
jr_000_2002:
    call ShowScene
    call BuildObjList
    push af
    ld a, $03
    call PushRomBank
    pop af
    call PlayDesertMotion
    call PopRomBank
    ld a, [wRoomId]
    cp RoomTracksA
    jr c, ResetEscapeSteps

    ld a, [wC2EscapeSteps]
    inc a
    jr StoreEscapeSteps

; Clear the escape-step counter outside the tracked room range.
ResetEscapeSteps:
jr_000_2022:
    xor a

Call_000_2023:
; Store the updated escape-step counter before the end check.
StoreEscapeSteps:
jr_000_2023:
    ld [wC2EscapeSteps], a
    push af

Call_000_2027:
    ld a, $03
    call PushRomBank
    pop af
    call CheckDesertEnd
    call PopRomBank

Jump_000_2033:
    ret
; END MODULE room.asm
; BEGIN MODULE room_direct.asm

; Save the room state and changes, read the current passenger-room platform in bank three, then enter it.
LeaveTrain:
MoveC2Room:


    push af
    ld a, $00
    call PushRomBank
    pop af
    call StoreRoomState
    call PopRomBank

Jump_000_2041:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call TrainRoomExit

Call_000_204b:
    call PopRomBank
    jp EnterRoom

; Save state, flush changes, promote list mode one to two, and store the previous room ID.
StoreRoomState:


Call_000_2051:
    call SaveState
    push af
    ld a, $02
    call PushRomBank
    pop af
    call FlushChanges
    call PopRomBank
    ld a, [wChangeMode]
    cp $01
    jr nz, StorePreviousRoom

    ld a, $02
    ld [wChangeMode], a

Jump_000_206d:
    call RefreshLists

; Store the current room as the previous room after optional list-mode promotion.
StorePreviousRoom:
jr_000_2070:
    ld a, [wRoomId]

Call_000_2073:
    ld [wPrevRoom], a
    ret

; Read one room argument and enter the direct room drawing path.
ScriptRoomDraw:


    call ReadArg

; Set the room ID, select its scene and panel, then show the scene and build room objects.
DrawRoomAt:

Call_000_207a:
Jump_000_207a:
    ld [wRoomId], a
    call ResetObjScroll
    ld a, [wCaseId]

Jump_000_2083:
    cp $00
    jr nz, DrawRoomCase2

Jump_000_2087:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PickC1Scene
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FillRoomPanel

Jump_000_209e:
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawC1Marks
    call PopRomBank
    jr DrawRoomFinish

; Select the Case II scene, panel, and marks before the shared drawing tail.
DrawRoomCase2:
jr_000_20b0:
    push af
    ld a, $03
    call PushRomBank

Call_000_20b6:
    pop af
    call PickC2Scene
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FillRoomPanel
    call PopRomBank
    push af
    ld a, $03
    call PushRomBank
    pop af
    call DrawC2Marks
    call PopRomBank

; Retain the shared Case I mark call, show the scene, and build room objects.
DrawRoomFinish:
jr_000_20d7:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawC1Marks
    call PopRomBank
    call ShowScene
    call BuildObjList
    ret
; END MODULE room_direct.asm
; BEGIN MODULE state_view.asm

; Set the selected item state and attribute 2, play the case cue, and refresh the scene.
SetSelStateView:


    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call SetStateBit
    call SetAttr2
    ld bc, wItemId

Call_000_20ff:
Jump_000_20ff:
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call PlayCaseCue
    jp RefreshStateView

; Read a state ID, set its state and attribute 2, then play the cue and refresh.
ScriptSetStateView:


    call ReadArg
    call SetStateBit

Jump_000_2113:
    call SetAttr2
    ld a, [wArg0]
    call PlayCaseCue

; Reset object scrolling, pick the scene, and run the original case-specific refresh.
RefreshStateView:

Call_000_211c:
Jump_000_211c:
jr_000_211c:
    call ResetObjScroll
    ld a, [wCaseId]
    cp $00
    jr nz, RefreshStateCase2

    push af
    ld a, $01
    call PushRomBank
    pop af
    call PickC1Scene
    call PopRomBank
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RefreshC1
    call PopRomBank
    ret


Call_000_2141:
; Select the Case II scene in bank three and reload it.
RefreshStateCase2:
jr_000_2141:
    push af
    ld a, $03
    call PushRomBank
    pop af

Jump_000_2148:
    call PickC2Scene
    call PopRomBank
    call ReloadScene
    ret

; Read and set the current train-room fare-view state, then refresh without an attribute or cue change.
ShowCarFare:
SetC2RoomView:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call TrainRoomState
    call PopRomBank
    jr SetStateDraw

; Read a state ID and use the state-only refresh path.
ScriptSetStateDraw:

Call_000_2161:
    call ReadArg

; Set state A and refresh the scene, retaining the original lack of attribute and cue changes.
SetStateDraw:

Call_000_2164:
jr_000_2164:
    call SetStateBit
    ld a, [wArg0]
    jr RefreshStateView

; Clear the selected item state and attribute 2, play the case cue, and refresh the scene.
ClearSelStateView:

Call_000_216c:
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearStateBit
    call ClearAttr2
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a

Call_000_2183:
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc

Call_000_2187:
    ld a, [hl]
    call PlayCaseCue
    jp RefreshStateView

; Clear the current train-room fare-view state, play its cue, and refresh.
HideCarFare:
ClearC2RoomView:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call TrainRoomState
    call PopRomBank
    jp ClearStateView

; Clear boarding-door then destination-door state; retain both cue and scene refresh calls.
ClearTrainLinks:
ClearC2ExtraView:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call ReadTrainBoardingDoorState

Call_000_21a8:
    call PopRomBank
    call ClearStateView
    push af
    ld a, $03
    call PushRomBank
    pop af
    call ReadTrainDestinationDoorState
    call PopRomBank
    jp ClearStateView

; Read a state ID, clear it, play the case cue, and refresh the scene.
ScriptClrStateView:


    call ReadArg

; Clear state A, play the case cue, and refresh the scene.
ClearStateView:

Call_000_21c1:
Jump_000_21c1:
    call ClearStateBit
    call PlayCaseCue
    jp RefreshStateView
; END MODULE state_view.asm
; BEGIN MODULE script_room.asm

; Read a room argument and use the existing branch-if-set path on a match.
BranchRoomIs:


    call ScriptRoomIs
    jp BranchIfSet

; Read a room argument and use the existing branch-if-clear path on a mismatch.
BranchRoomNot:


    call ScriptRoomIs

Jump_000_21d3:
    jp BranchIfClear

; Read one argument and set the result when it matches the current room.
ScriptRoomIs:


Call_000_21d6:
    call ClearResult
    call ReadArg
    ld a, [wArg0]
    ld b, a
    ld a, [wRoomId]
    cp b
    ret nz

    call SetResult
    ret

; Read one argument and write the current room.
ScriptSetRoom:


    call ReadArg
    ld [wRoomId], a
    ret
; END MODULE script_room.asm
; BEGIN MODULE script_item.asm

; Save operation slots, read the first item type and ID, prepare the item, then select slot zero.
ScriptFirstItem:


    push af
    ld a, $01
    call PushRomBank

Jump_000_21f6:
    pop af
    call WriteOpSlots
    call PopRomBank
    call ReadArgs2

Jump_000_2200:
    ld a, [wArg0]
    ld [wItemType], a
    ld a, [wArg1]
    ld [wItemId], a
    push af
    ld a, $01

Call_000_220f:
    call PushRomBank
    pop af
    call PrepItem
    call PopRomBank
    xor a
    ldh [hItemSlot], a
    ret

; Save operation slots, read the alternate item type and ID, prepare the item, and restore the slot index.
ScriptAltItem:


    ldh a, [hItemSlot]
    push af
    push af
    ld a, $01

Call_000_2223:
    call PushRomBank

Jump_000_2226:
    pop af
    call WriteOpSlots
    call PopRomBank
    call ReadArgs2
    ld a, [wArg0]
    ld [wAltSlot], a
    ld a, [wArg1]
    ld [wAltSlot+1], a
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PrepItem
    call PopRomBank
    pop af
    ldh [hItemSlot], a
    ret

; Write both operation slots, then swap their original sixteen-byte records.
SwapOpSlots:


    push af

Jump_000_224e:
    ld a, $01
    call PushRomBank
    pop af
    call WriteOpSlots
    call PopRomBank
    ld e, $10
    ld hl, wListValue
    ld bc, wAltSlot+15

; Swap the next byte of the two operation-slot records.
SwapOpSlotsNextByte:
jr_000_2262:
    ld a, [hl]

Jump_000_2263:
    ld d, a
    ld a, [bc]

Jump_000_2265:
    ld [hl-], a

Jump_000_2266:
    ld a, d
    ld [bc], a
    dec bc
    dec e
    jr nz, SwapOpSlotsNextByte

    ret
; END MODULE script_item.asm
; BEGIN MODULE c2_panel_call.asm

; Fill the room panel, draw Case II marks, and submit the map queue.
DrawC2Panel:


Call_000_226d:
    push af
    ld a, $01
    call PushRomBank

Call_000_2273:
    pop af
    call FillRoomPanel
    call PopRomBank
    push af
    ld a, $03
    call PushRomBank
    pop af
    call DrawC2Marks
    call PopRomBank
    call SubmitMapQueue
    ret
; END MODULE c2_panel_call.asm
; BEGIN MODULE list_add.asm

; Call the selected-slot list insertion path.
AddSelList:


Call_000_228b:
    call AppendSelList
    ret

; Apply the selected-slot and case-specific list checks, append its packed value, and refresh state.
AppendSelList:


Call_000_228f:
    ld a, [wInputKind]
    cp InputKindListRow
    jr nz, AppendSelListCheckCase

    ld a, [wChangeMode]
    cp $01

Jump_000_229b:
    jr nz, AppendSelListCheckCase

    ld bc, wSelMode
    ldh a, [hItemSlot]

Jump_000_22a2:
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wChangeMode], a
    ld bc, wSelRow
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wListRow], a

Jump_000_22b9:
    call DropListHead
    call StoreWorkGroup

; Set the selected attribute and check Case II list restrictions.
; SetAttr0 changes the slot attribute; it does not directly set the loose-item bitmap.
AppendSelListCheckCase:
jr_000_22bf:
    call SetAttr0
    ld a, [wCaseId]
    cp $00
    jr z, AppendSelListStorePacked

    call CheckC2ListItem
    ld a, [wStateResult]
    and $01
    jr nz, AppendSelListFinishInput

; Append the selected packed value and update list end state.
AppendSelListStorePacked:
jr_000_22d3:
    call GetListEndPos
    ld bc, wListPacked
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a

Jump_000_22e2:
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wListBase
    add hl, bc
    ld [hl], a
    call ResumeTextUI
    call StoreListEnd
    ld a, [wListMax]
    ld [wOpByte], a
    call RefreshListMode
    push af
    ld a, $02
    call PushRomBank
    pop af
    call IncListEnd
    call PopRomBank

; Refresh object visibility or handle delayed list input.
AppendSelListFinishInput:
jr_000_230a:
    ld a, [wInputKind]
    cp InputKindListRow
    jr z, AppendSelListWaitForList

    ld a, [wHitObj]
    call ClearObjVisible

; Refresh objects and advance the current pending index beyond the last record.
FinishListAdd:

Jump_000_2317:
    call RefreshObjs
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a
    ret


; Wait before restoring list mode unless the wait is skipped.
AppendSelListWaitForList:
jr_000_2322:
    ld a, [wSkipListWait]
    cp ListWaitSkipEnabled
    ret z

    ld a, ListFeedbackWaitTicks
    call WaitTicks
    ld a, $01
    ld [wChangeMode], a
    call RefreshLists
    ret

; Set the item flag for A and enter the argument-value list insertion continuation.
AddItemList:


Call_000_2336:
Jump_000_2336:
    call SetItemFlag
    jr AddArgListStore

; Read and set an item flag, append argument zero at the list end, and refresh objects.
AddArgList:

    call SetItemArg

; Append argument zero to the active list and refresh objects.
AddArgListStore:
jr_000_233e:
    call GetListEndPos
    ld a, [wArg0]
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wListBase
    add hl, bc
    ld [hl], a
    ld a, [wListMax]
    ld [wOpByte], a
    call RefreshListMode
    push af
    ld a, $02
    call PushRomBank
    pop af
    call IncListEnd
    call PopRomBank
    jp FinishListAdd
; END MODULE list_add.asm
; BEGIN MODULE list_group.asm

; Locate the pending record using a 16-bit doubled index; accept only type two.
; The group offset below wraps to eight bits after three shifts.
StoreWorkGroup:


Call_000_236a:
    ld a, [wPendingCur]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, wPendingOps
    add hl, bc
    ld a, [hl+]
    cp $02
    ret nz

    ld a, [hl]
    sla a
    sla a
    sla a
    ld l, a
    ld h, $00
    ld a, [wCaseId]
    cp $00
    jr nz, StoreWorkGroupCase2

    ld bc, wGroupData
    add hl, bc
    ld bc, wWorkList
    ld e, $00

; Copy the next of seven Case I group-content bytes.
StoreWorkGroupCase1Next:
jr_000_2393:
    ld a, [bc]
    ld [hl+], a
    inc bc
    inc e
    ld a, e
    cp C1GroupStoreBytes
    jr c, StoreWorkGroupCase1Next

    ret


; Skip the Case II header and store bytes 1-6; byte 7 remains untouched.
StoreWorkGroupCase2:
jr_000_239d:
    ld bc, wGroupData+1
    add hl, bc
    ld bc, wWorkList
    ld e, $00

; Copy the next of six Case II group-content bytes.
StoreWorkGroupCase2Next:
jr_000_23a6:
    ld a, [bc]
    ld [hl+], a
    inc bc
    inc e
    ld a, e
    cp C2GroupStoreBytes
    jr c, StoreWorkGroupCase2Next

    ret
; END MODULE list_group.asm
; BEGIN MODULE change_keep.asm

; Keep the selected pair and append its pending record when capacity permits; retain the case-one type-one ID-six exception.
KeepSelChange:


    ld a, [wCaseId]
    cp $00
    jr nz, KeepChangeCheckCapacity

    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $01
    jr nz, KeepChangeCheckCapacity

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $06
    jr z, KeepChangeAppendSelected

; Accept an empty pending list or a last index below three.
KeepChangeCheckCapacity:
jr_000_23d5:
    ld a, [wPendingLast]
    cp $ff
    jr z, KeepChangeAppendSelected

    cp PendingKeepFullLastIndex
    jr c, KeepChangeAppendSelected

    ld a, [wCaseId]
    cp $00
    jr nz, KeepChangeFullCase2

    ld a, $71
    call ShowMsg2
    call ClearAttr2
    ret


; Show the Case II pending-list limit reply and clear selected attribute two.
KeepChangeFullCase2:
jr_000_23f0:
    ld a, $9d
    call ShowMsg1
    call ClearAttr2
    ret


; Apply the Case I presence hook, append the selected pair, and copy its list.
; CopySlotList uses the current snapshot after the pair write; it does not reread content.
KeepChangeAppendSelected:
jr_000_23f9:
    push af
    ld a, $02
    call PushRomBank
    pop af

Call_000_2400:
Jump_000_2400:
    call KeepC1Pair

Call_000_2403:
    call PopRomBank
    call SetAttr2
    ld a, [wPendingLast]
    inc a
    ld [wPendingLast], a
    ld [wPendingCur], a
    call WriteChange
    call ClearWorkList
    call CopySlotList

; Set the operation byte to one and refresh the list mode.
SelectListMode1:

Call_000_241c:
    ld a, $01
    ld [wOpByte], a
    call RefreshListMode
    ret
; END MODULE change_keep.asm
; BEGIN MODULE change_add_call.asm

; Read two script operands, then append and apply their type/value record.
ScriptAddChange:


    call ReadArgs2

; Append the current operands through bank 3; preserve the previous ROM bank.
AddChange:

Call_000_2428:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call AppendChange
    call PopRomBank
    ret
; END MODULE change_add_call.asm
INCLUDE "change_drop.asm"
; BEGIN MODULE obj_bits.asm


; Read an object ID from the script, then enter ReadObjVisible.
ScriptObjVisible:
    call ReadArg
; Bit masks in the fixed ROM bank.

; A = object ID; read its visibility bit from wObjVisible.
ReadObjVisible:

Call_000_2603:
Jump_000_2603:
    call SelectVisible
    call ReadBit
    ret

; Read an object ID from the script, then enter SetObjVisible.
ScriptShowObj:


    call ReadArg
; A = object ID; set its visibility bit.
SetObjVisible:

Call_000_260d:
    call SelectVisible
    ld bc, BitMasks
    jp SetBit

; Read an object ID from the script, then enter ClearObjVisible.
ScriptHideObj:


    call ReadArg
; A = object ID; clear its visibility bit.
ClearObjVisible:

Call_000_2619:
    call SelectVisible
    ld bc, ClearMasks
    jp ClearBit

; Select the object ID and visibility bitmap at wObjVisible.
SelectVisible:

Call_000_2622:
    ld [wBitId], a
    ld bc, wObjVisible
    ld a, c
    ld [wBitPtr], a
    ld a, b
    ld [wBitPtr+1], a
    ret

; A = object ID; read its presence bit from wObjPresent.
ReadObjPresent:

Call_000_2631:
    call SelectPresent
    call ReadBit
    ret

; A = object ID; set its presence bit.
SetObjPresent:

Call_000_2638:
    call SelectPresent
    ld bc, BitMasks
    jp SetBit
; Map the current item ID to its scene object, then clear that object presence bit.
ClearItemObj:


    push af
    ld a, $02
    call PushRomBank
    pop af
    call MapItemObj
    call PopRomBank
; A = object ID; clear its presence bit.
ClearObjPresent:

Call_000_264e:
    call SelectPresent

Jump_000_2651:
    ld bc, ClearMasks
    jp ClearBit

; Select the object ID and presence bitmap at wObjPresent.
SelectPresent:

Call_000_2657:
    ld [wBitId], a
    ld bc, wObjPresent
    ld a, c
    ld [wBitPtr], a
    ld a, b
    ld [wBitPtr+1], a
    ret
; END MODULE obj_bits.asm
; BEGIN MODULE objs_refresh.asm
; Reset object scrolling, rebuild the room list, render it and submit OAM.
RefreshObjs:


Call_000_2666:
    call ResetObjScroll
    call BuildObjList
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank
    call SubmitOam
    ret
; END MODULE objs_refresh.asm
; BEGIN MODULE list_quick.asm

; Read one script argument, run quick-list insertion, and preserve the shared scratch index.
AddQuickArg:


    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    call ReadArg
    call AddQuickValue
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Store argument zero in the first $ff of five quick-list entries and refresh mode zero through the original UI path.
AddQuickValue:


Call_000_2696:
    ld d, a
    ld a, $00
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

; Find the first $ff byte among the five quick-list entries.
QuickListFindEmpty:
jr_000_26a0:
    ld bc, wListBase
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $ff
    jr z, QuickListStoreValue

    ldh a, [hChangePos]
    inc a
    ldh [hChangePos], a
    cp ListQuickSlots
    jr c, QuickListFindEmpty

    ret


; Store wArg0 in the empty quick-list byte and choose the mode refresh path.
QuickListStoreValue:
jr_000_26b9:
    ld a, [wArg0]
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wListBase
    add hl, bc
    ld [hl], a
    ld a, [wChangeMode]
    cp $00
    jr z, QuickListRefreshMode0

    push af
    call ResumeTextUI
    xor a
    ld [wOpByte], a
    call RefreshListMode
    call ScrollListCursor
    ld a, ListFeedbackWaitTicks
    call WaitTicks
    pop af
    ld [wChangeMode], a
    call RefreshLists
    ret


; Refresh mode zero directly when it was already selected.
QuickListRefreshMode0:
jr_000_26eb:
    xor a
    ld [wOpByte], a
    call RefreshListMode
    ret
; END MODULE list_quick.asm
; BEGIN MODULE alt_target.asm

; Apply regional alternate-target checks and input loops; retain the caller-stack and ROM-bank exit paths.
PickAltTarget:


    ld a, [wCaseId]
    cp $00
    jr nz, C2AltTargetCheck

    ld a, C1AltTargetBypass
    call ReadObjFlag

Jump_000_26ff:
    ld a, [wStateResult]
    and $01
    jr nz, C1AltTargetBegin

    ld a, [wItemType]
    cp $03
    jr nz, C1AltTargetCheckAttr

    ld a, [wItemId]
    cp $08
    jr z, C1AltTargetBegin

    cp $2d
    jr z, C1AltTargetBegin

; Check attribute zero unless an ammunition item or bypass flag permits selection.
C1AltTargetCheckAttr:
jr_000_2718:
    call TestAttr0
    ld a, [wStateResult]
    and $01
    jr nz, C1AltTargetBegin

    pop bc
    jp EndBankAction


; Clear the bypass flag before entering alternate-target selection.
C1AltTargetBegin:
jr_000_2726:
    ld a, C1AltTargetBypass
    call ClearObjFlag

; Poll the cursor and process alternate input until the selection ends.
C1AltTargetInputLoop:
jr_000_272b:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PollCursor
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af

Call_000_273f:
    call HandleAltInput
    call PopRomBank
    ld a, C1AltTargetCancelled
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1AltTargetCancelExit

    ld a, [wStateResult]
    and $04
    jr nz, C1AltTargetInputLoop

    pop bc
    call PopRomBank
    ret


; Clear the cancellation flag and restore the original caller and ROM-bank exit.
C1AltTargetCancelExit:
jr_000_275d:
    ld a, C1AltTargetCancelled
    call ClearObjFlag
    pop bc
    call PopRomBank
    ret


; Check the Case II bypass flag and attribute-zero requirement.
C2AltTargetCheck:
jr_000_2767:
    ld a, C2AltTargetBypass
    call ReadObjFlag
    jr nz, C2AltTargetBegin

    call TestAttr0
    ld a, [wStateResult]
    and $01
    jr nz, C2AltTargetBegin

    ld a, [wSelAction]
    cp SelActionUse
    jr z, C2AltTargetUseReject

    ld a, $e5
    call ShowMsg0
    pop bc
    jp EndBankAction


; Show the use-action rejection and end the banked action.
C2AltTargetUseReject:
C2AltTargetAction2Reject:
jr_000_2788:
    ld a, $9e
    call ShowMsg1
    pop bc
    jp EndBankAction


; Clear the Case II bypass flag and choose the selection prompt.
C2AltTargetBegin:
jr_000_2791:
    ld a, C2AltTargetBypass
    call ClearObjFlag
    ld a, [wSelAction]
    cp SelActionUse
    jr z, C2AltTargetUsePrompt

    ld a, $a7
    call ShowMsg1
    jr C2AltTargetInputLoop

; Show the alternate-target prompt for use.
C2AltTargetUsePrompt:
C2AltTargetAction2Prompt:
jr_000_27a4:
    ld a, $15
    call ShowMsg1

; Poll the cursor and process alternate input using the Case II flags.
C2AltTargetInputLoop:
jr_000_27a9:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PollCursor
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call HandleAltInput
    call PopRomBank
    ld a, C2AltTargetCancelled
    call ReadObjFlag
    jr nz, C2AltTargetCancelExit

    ld a, [wStateResult]
    and $04
    jr nz, C2AltTargetInputLoop

    pop bc
    call PopRomBank
    ret


; Clear the Case II cancellation flag and restore the banked caller exit.
C2AltTargetCancelExit:
jr_000_27d6:
    ld a, C2AltTargetCancelled
    call ClearObjFlag
    pop bc
    call PopRomBank
    ret
; END MODULE alt_target.asm
; BEGIN MODULE alt_room_obj.asm

; Accept alternate type two, or scan the case-one room table for the first-slot type/ID and cursor hit.
CheckAltRoomObj:


    ld a, [wAltSlot]
    cp $02
    jr nz, C1AltRoomLoadRecords

    call SetResult
    ret


; Select bank five and resolve the current room object-record pointer.
C1AltRoomLoadRecords:
jr_000_27eb:
    ld a, $05
    call PushRomBank
    ld a, [wRoomId]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C1EntryRefs
    add hl, bc
    ld a, [hl+]
    ld [wRoomObjPtr], a
    ld a, [hl]

Call_000_2800:
Jump_000_2800:
    ld [wRoomObjPtr+1], a

; Scan the current alternate-object record for the selected item and cursor hit.
ScanAltRoom:

Jump_000_2803:
    ld a, [wRoomObjPtr]
    ld l, a
    ld a, [wRoomObjPtr+1]
    ld h, a
    ld a, [hl]
    cp $ff
    jp z, FailAltRoom

Call_000_2811:
    ld bc, $0004
    add hl, bc
    ld a, [hl+]
    and $7f
    ld c, a
    ld a, [wItemType]
    cp c
    jr nz, C1AltRoomNextRecord

    ld a, [hl-]
    ld c, a
    ld a, [wItemId]
    cp c
    jr nz, C1AltRoomNextRecord

    call ReadCursorBox
    ld a, [wStateResult]
    and $80
    jr z, C1AltRoomNextRecord

    ld a, [hl+]
    and $7f
    ld [wAltSlot], a
    ld a, [hl+]
    ld [wAltSlot+1], a
    ld a, [hl]
    ld [wHitObj], a
    call PopRomBank
    call SetResult
    ret

; On scan exhaustion, clear object flag $80, restore the bank, and clear the result.
FailAltRoom:


Jump_000_2846:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    call PopRomBank
    call ClearResult
    ret


; Advance seven bytes after a type, item ID, or cursor-bounds mismatch.
C1AltRoomNextRecord:
jr_000_2852:
    call NextRoomObj
    jp ScanAltRoom
; END MODULE alt_room_obj.asm
; BEGIN MODULE script_put.asm

; Case I uses the current selection without an operand.
; Case II reads one placement-mode byte before calling group placement.
ScriptPutItem:


    ld a, [wCaseId]
    cp $00
    jr nz, ScriptPutCaseII

    push af
    ld a, $02
    call PushRomBank
    pop af
    call CheckC1Put
    call PopRomBank
    ret


; Read and apply the Case II item-placement mode.
ScriptPutCaseII:
jr_000_286d:
    call ReadArg
    ld [wPutMode], a
    push af
    ld a, $03
    call PushRomBank
    pop af
    call BeginC2Put
    call PopRomBank
    ret
; END MODULE script_put.asm
; BEGIN MODULE c1_group_write.asm

; Force the first operation slot, encode its packed value, write it at the current group scratch offset, and call case-one put completion.
; Both scratch bytes are reloaded after packing and the bank helpers.
WriteC1Group:


Jump_000_2881:
    ld d, a
    ld a, OpSlotPrimary
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PackListItem
    call PopRomBank
    ld a, [wListCode]
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wGroupData
    add hl, bc
    ld [hl], a

; Run the Case I put completion in bank two and restore the previous ROM bank.
C1PutFinishCall:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call FinishC1Put
    call PopRomBank
    ret
; END MODULE c1_group_write.asm
; BEGIN MODULE c1_coins.asm

; Read one argument before adding Case I coins.
AddC1CoinsArg:
AddListCountArg:
    call ReadArg

; Add wArg0 modulo 256. Clearing wListName leaves the selection intact
; and returns the coin item ID (zero) in A for AddCoinFind.
AddC1Coins:
AddListCount:
Call_000_28b9:
    ld a, [wC1Coins]
    ld e, a
    ld a, [wArg0]
    add e
    ld [wC1Coins], a
    xor a
    ld [wListName], a
    ret

; Spend one coin and preserve the packed selection while refreshing its group.
UseC1Coin:
UseListCount:
    call ClearResult
    ld a, [wC1Coins]
    cp $00
    jr z, C1UseCoinEmpty

    dec a
    ld [wC1Coins], a
    xor a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    ld a, [wListPacked]
    push af
    call RefreshListMode
    pop af
    ld [wListPacked], a
    call SetResult
    ret

; The result is cleared before the message and left untouched after it.
C1UseCoinEmpty:
jr_000_28f3:
    ld a, $72
    call ShowMsg2 ; Message Text11Message72: THERE ARE NO MORE / COINS.[END]
    ret

; Deduct the fare before checking for an old debt. Only the yellow cab
; at Peoria uses the yellow debt flag. All other rooms use blue.
SpendC1Coins:
SpendListCount:
    call ReadArg
    ld a, [wC1Coins]

Call_000_28ff:
    ld hl, wArg0

Jump_000_2902:
    sub [hl]
    jr c, C1SpendCoinsInsufficient

    ld [wC1Coins], a
    ld a, [wRoomId]
    cp C1RoomIdYellowCabPeoria
    jr z, C1SpendCheckYellowDebt

    ld a, C1BlueCabDebt
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1SpendRefreshCoins

    jr C1SpendMarkFarePaid

C1SpendCheckYellowDebt:
jr_000_291d:
    ld a, C1YellowCabDebt
    call ReadObjFlag

Jump_000_2922:
    ld a, [wStateResult]
    and $01
    jr nz, C1SpendRefreshCoins

; Set the fare-paid flag only when the selected cab has no previous debt.
C1SpendMarkFarePaid:
jr_000_2929:
    ld a, C1CabFarePaid
    call SetObjFlag

; Refresh the coin list entry and return success after payment.
C1SpendRefreshCoins:
jr_000_292e:
    xor a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    call SetResult
    ret

; Only the two Peoria cab rooms record a debt when payment fails.
C1SpendCoinsInsufficient:
jr_000_2942:
    ld a, [wRoomId]
    cp C1RoomIdBlueCabPeoria
    jr z, C1SpendBlueDebt

    cp C1RoomIdYellowCabPeoria

Jump_000_294b:
    jr z, C1SpendYellowDebt

    call ClearResult
    ret

C1SpendBlueDebt:
jr_000_2951:
    ld a, C1BlueCabDebt
    call SetObjFlag

Jump_000_2956:
    call ClearResult
    ret

C1SpendYellowDebt:
jr_000_295a:
    ld a, C1YellowCabDebt
    call SetObjFlag
    call ClearResult
    ret
; END MODULE c1_coins.asm
INCLUDE "list_room.asm"
; BEGIN MODULE sel_name_test.asm

; Consume an argument, then compare the selected name against $cb: loading BC overwrites the argument in C.
TestSelNameArg:


    call ReadArg
    ld c, a
    ld bc, wSelName
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp c
    jr z, SelNameMatchesCb

Call_000_2a17:
    call ClearResult
    ret


; Set result bit zero when the selected name equals the overwritten C value $cb.
SelNameMatchesCb:
jr_000_2a1b:
    call SetResult
    ret
; END MODULE sel_name_test.asm
; BEGIN MODULE room_arg.asm

; Set the result on a room match; otherwise write argument 3 and set flag $83.
SetRoomArg3:


    call ClearResult
    ld a, [wRoomId]
    ld hl, wArg3
    cp [hl]
    jr nz, C1CabChangeRoom

    call SetResult
    ret


; Store the changed destination and set the cab-trip flag.
C1CabChangeRoom:
jr_000_2a2f:
    ld a, [wArg3]
    ld [wRoomId], a
    ld a, C1CabTripMade
    call SetObjFlag
    ret
; END MODULE room_arg.asm
; BEGIN MODULE pick_effect.asm

; Reset object scrolling, call the bank-three pick effect, and restore the previous ROM bank.
PlayPickEffect:


    call ResetObjScroll
    push af
    ld a, $03
    call PushRomBank
    pop af
    call PlayCabRide
    call PopRomBank
    ret
; END MODULE pick_effect.asm
; BEGIN MODULE text_hold.asm

; Set result bit 3. Case I consumes one extra byte; Case II consumes none.
; ReadArg still updates wArg0 even though this handler does not use the value.
ScriptHoldText:


Call_000_2a4c:
    ld a, [wStateResult]
    or $08
    ld [wStateResult], a
    ld a, [wCaseId]
    cp $00
    ret nz

    call ReadArg
    ret

; Restore a nonzero saved/group-search byte as list mode, refresh, then resume text cleanup.
RestoreTextLists:


Call_000_2a5e:
    ld a, [wSavedListMode]
    cp $00

Jump_000_2a63:
    jr z, ResumeTextUI

    ld [wChangeMode], a
    call RefreshLists

; Clear result bit 3 and apply the original text finishing conditions.
ResumeTextUI:

Call_000_2a6b:
Jump_000_2a6b:
jr_000_2a6b:
    ld a, [wStateResult]
    and $f7
    ld [wStateResult], a
    call FinishText
    ret

; Clear result bit 3 and return.
ClearTextHold:


Call_000_2a77:
Jump_000_2a77:
    ld a, [wStateResult]
    and $f7
    ld [wStateResult], a
    ret
; END MODULE text_hold.asm
; BEGIN MODULE text_names.asm

; Read one script argument into the first text name ID.
ScriptName0:


    call ReadArg
    ld [wTextName0], a
    ret

; Read one script argument into the second text name ID.
ScriptName1:


    call ReadArg
    ld [wTextName1], a
    ret

; Copy the absolute first-slot name ID into the first text name ID.
FirstName0:


    ld a, [wSelName]
    ld [wTextName0], a
    ret

; Copy the indexed slot name ID into the first text name ID.
SlotName0:


    ld bc, wSelName
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wTextName0], a
    ret

; Copy the indexed slot name ID into the second text name ID.
SlotName1:


    ld bc, wSelName
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wTextName1], a
    ret
; END MODULE text_names.asm
; BEGIN MODULE script_list.asm

; Compare a script argument with the first packed item and branch on equality.
BranchPackedIs:


    call TestPackedArg
    jp BranchIfSet

; Compare a script argument with the first packed item and branch on inequality.
BranchPackedNot:


    call TestPackedArg
    jp BranchIfClear

; Read one argument and set the result when it matches the first packed item.
TestPackedArg:


Call_000_2abf:
    call SetResult
    call ReadArg
    ld hl, wListPacked
    cp [hl]
    ret z

    call ClearResult
    ret
; END MODULE script_list.asm
; BEGIN MODULE obj_wait.asm

; Read a frame count and run the existing object-list wait loop.
ScriptWaitObjs:


    call ReadArg
    call WaitObjFrames
    ret

; Render and submit objects once per frame; input zero retains the original 256-frame loop.
WaitObjFrames:


Call_000_2ad5:
jr_000_2ad5:
    push af
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank
    call SubmitOam
    call WaitFrame
    pop af
    dec a
    jr nz, WaitObjFrames

    ret
; END MODULE obj_wait.asm
; BEGIN MODULE script_values.asm

; Read one script byte and store it in the first script-value byte.
ScriptValue0:


    call ReadArg
    ld [wScriptValue0], a
    ret

; Read two script bytes and store argument zero/one in the two script-value bytes.
ScriptValues01:


    call ReadArgs2
    ld [wScriptValue0], a
    ld a, [wArg1]
    ld [wScriptValue1], a
    ret

; Rebuild the room object list and return to the script runner.
ScriptBuildObjs:


Call_000_2b02:
    call BuildObjList
    ret
; END MODULE script_values.asm
; BEGIN MODULE script_match.asm

; Read type, ID, and script address tuples until the item matches; type $fe bypasses the item comparison.
MatchItemScript:


jr_000_2b06:
    call ReadArgs4
    ld a, [wArg0]
    cp $fe
    jr z, MatchItemApplyBranch

    ld d, a
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp d
    jr nz, MatchItemScript

    ld a, [wArg1]
    ld d, a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp d
    jr nz, MatchItemScript

; Replace the script pointer with the matching table target.
MatchItemApplyBranch:
jr_000_2b31:
    ld a, [wArg2]
    ld [wScriptPtr], a

Call_000_2b37:
    ld a, [wArg3]
    ld [wScriptPtr+1], a
    ret
; END MODULE script_match.asm
; BEGIN MODULE c2_quarters.asm

; Decrement Case II quarters with byte wrap and refresh lists.
; There is no zero guard or final result setter after RefreshLists.
DecC2Quarter:
DecC2Count:


    ld a, [wC2Quarters]

Jump_000_2b41:
    dec a
    ld [wC2Quarters], a
    call RefreshLists
    ret

; Set the result when Case II quarters are nonzero; otherwise clear it.
TestC2Quarters:
TestC2Count:


    ld a, [wC2Quarters]
    cp $00
    jr z, C2QuartersEmpty

    call SetResult
    ret


; Clear the result when no Case II quarter remains.
C2QuartersEmpty:
jr_000_2b54:
    call ClearResult
    ret
; END MODULE c2_quarters.asm
; BEGIN MODULE c1_coin_test.asm

; Opcode $4a sets the result if Ace has at most the specified number of coins.
TestC1Coins:
TestListCount:
    call ClearResult
    call ReadArg
    ld a, [wArg0]
    ld c, a
    ld a, [wC1Coins]
    cp c
    jr z, C1CoinLimitMet

    jr nc, C1CoinLimitReturn

C1CoinLimitMet:
jr_000_2b6a:
    call SetResult

C1CoinLimitReturn:
jr_000_2b6d:
    ret
; END MODULE c1_coin_test.asm
; BEGIN MODULE c1_held_item.asm

; Read an argument and set the result when it equals the case-one held-item byte.
TestHeldArg:


    call ClearResult
    call ReadArg
    ld hl, wC1HeldItem
    cp [hl]
    jr nz, C1HeldArgReturn

    call SetResult

; Return after comparing the script argument with the held-item byte.
C1HeldArgReturn:
jr_000_2b7d:
    ret

; When the held-item byte is zero, copy the first-slot item ID into it and set the result.
HoldItem:


    call ClearResult
    ld a, [wC1HeldItem]
    cp $00
    jr nz, C1HoldItemReturn

Jump_000_2b88:
    ld a, [wItemId]
    ld [wC1HeldItem], a
    call SetResult

; Return after checking or filling the held-item byte.
C1HoldItemReturn:
jr_000_2b91:
    ret

; Clear a nonzero held-item byte and set the result; a zero byte leaves the result clear.
ClearHeldItem:


    call ClearResult
    ld a, [wC1HeldItem]
    cp $00
    jr z, C1ClearHeldReturn

    xor a
    ld [wC1HeldItem], a
    call SetResult

; Return after checking or clearing the held-item byte.
C1ClearHeldReturn:
jr_000_2ba3:
    ret

; For a nonzero held item, write first-slot type three and its ID, prepare and append the selected slot, then clear the held byte.
ReturnHeldItem:


    call ClearResult
    ld a, [wC1HeldItem]
    cp $00
    ret z

    ld a, $01
    ld [wSkipListWait], a
    ld a, $03
    ld [wItemType], a
    ld a, [wC1HeldItem]
    ld [wItemId], a
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PrepItem
    call PopRomBank
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PackListItem
    call PopRomBank
    call ClearItemState
    call AddSelList
    xor a
    ld [wSkipListWait], a
    ld a, [wFoundRow]
    ld [wListRow], a
    xor a
    ld [wC1HeldItem], a
    call SetResult
    ret
; END MODULE c1_held_item.asm
; BEGIN MODULE c1_bullets.asm

; Add one script argument to the BULLET1 count with eight-bit wrap and write its name and packed selection.
; The name write is wListName scratch; decoded IDs and wSelName are not rewritten.
AddBullet1Arg:


Call_000_2bef:
    call ReadArg
    ld hl, wBullet1Count
    add [hl]
    ld [hl], a
    ld a, C1ItemBullet1
    ld [wListName], a
    ld [wListPacked], a

Call_000_2bff:
    ret

; Add the argument to BULLET1, refresh its list group, hide the hit object, and set the result.
; The returned search group is refreshed without a match check; success follows redraw.
PickBullet1:


    call AddBullet1Arg

Jump_000_2c03:
    ld a, C1ItemBullet1
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    ld a, [wHitObj]
    call ClearObjVisible
    call RefreshObjs
    call SetResult
    ret

; Increment the BULLET2 count with eight-bit wrap and write its name and packed selection.
AddBullet2:


Call_000_2c24:
    ld a, [wBullet2Count]
    inc a
    ld [wBullet2Count], a
    ld a, C1ItemBullet2
    ld [wListName], a
    ld [wListPacked], a
    ret

; Increment BULLET2, refresh its list group, hide the hit object, and set the result.
PickBullet2:


    call AddBullet2
    ld a, C1ItemBullet2
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a

Jump_000_2c48:
    call RefreshListMode
    ld a, [wHitObj]
    call ClearObjVisible
    call RefreshObjs
    call SetResult
    ret

; Consume one BULLET1 and refresh its list group; at zero, clear flag $80, show message $77, and clear the result.
; A positive decrement may reach zero; this path has no explicit reserve-entry deletion.
UseBullet1:


    ld a, [wBullet1Count]
    cp $00
    jr z, C1Bullet1Empty

Jump_000_2c5f:
    dec a
    ld [wBullet1Count], a
    ld a, C1ItemBullet1
    ld [wListName], a
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    call SetResult
    ret


; Clear the alternate-target bypass and show the first empty-reserve reply.
C1Bullet1Empty:
jr_000_2c7e:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    ld a, $77
    call ShowMsg2 ; Message Text11Message77: THERE ARE NO / BULLETS.[END]
    call ClearResult
    ret

; Consume one BULLET2 and refresh its list group; at zero, clear flag $80, show message $78, and clear the result.
UseBullet2:


    ld a, [wBullet2Count]
    cp $00
    jr z, C1Bullet2Empty

    dec a
    ld [wBullet2Count], a
    ld a, C1ItemBullet2
    ld [wListName], a
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    call SetResult
    ret


; Clear the alternate-target bypass and show the second empty-reserve reply.
C1Bullet2Empty:
jr_000_2cb2:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    ld a, $78
    call ShowMsg2 ; Message Text11Message78: THERE ARE NO / BULLETS.[END]
    call ClearResult
    ret
; END MODULE c1_bullets.asm
; BEGIN MODULE c1_ammo.asm

; Below six, add one loaded round if BULLET1 is nonzero and set the result; at six, clear flag $80 and the result.
IncGun1Ammo:
IncC1Count0:


    ld a, [wGun1Ammo]
    cp C1LoadedAmmoLimit
    jr nc, C1Gun1LoadFull

    ld a, [wBullet1Count]
    cp $00
    jr z, C1Gun1LoadResult

    ld a, [wGun1Ammo]
    inc a
    ld [wGun1Ammo], a

; Set the result after the first-gun reserve-count check.
C1Gun1LoadResult:
jr_000_2cd5:
    call SetResult
    ret


; Clear the alternate-target bypass and result when the first gun is full.
C1Gun1LoadFull:
jr_000_2cd9:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    call ClearResult
    ret

; Consume a loaded round when available and set the result; at zero, clear the result.
; Successful-shot Z is the decrement zero flag; SetResult does not change it.
DecGun1Ammo:
DecC1Count0:


    ld a, [wGun1Ammo]
    cp $00
    jr z, C1Gun1FireEmpty

    dec a
    ld [wGun1Ammo], a
    call SetResult
    ret


; Clear the result when the first gun has no loaded rounds.
C1Gun1FireEmpty:
jr_000_2cf1:
    call ClearResult
    ret

; Below six, add one loaded round if BULLET2 is nonzero and set the result; keep the original flag $b1/item $4b branch.
IncGun3Ammo:
IncC1Count2:


    ld a, [wGun3Ammo]
    cp C1LoadedAmmoLimit
    jr nc, C1Gun3LoadFull

    ld a, [wBullet2Count]
    cp $00
    jr z, C1Gun3LoadResult

    ld a, [wGun3Ammo]
    inc a
    ld [wGun3Ammo], a
    ld a, $b1
    call ReadObjFlag

Jump_000_2d0f:
    ld a, [wStateResult]
    and $01
    jr nz, C1Gun3LoadFlagSet

    ld a, $4b
    call ClearItemFlag

; Set the result after the third-gun loading checks.
C1Gun3LoadResult:
jr_000_2d1b:
    call SetResult
    ret


; Retain the original branch that sets an already-tested flag $b1.
C1Gun3LoadFlagSet:
jr_000_2d1f:
    ld a, $b1
    call SetObjFlag
    call SetResult
    ret


; Clear the alternate-target bypass and result when the third gun is full.
C1Gun3LoadFull:
jr_000_2d28:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    call ClearResult
    ret

; Consume a loaded round when available; successful shots return the result byte in A.
DecGun3Ammo:
DecC1Count2:


    call ClearResult
    ld a, [wGun3Ammo]
    cp $00
    jr z, C1Gun3FireReturn

    ld d, a
    ld a, [wGun3Ammo]
    dec a
    ld [wGun3Ammo], a
    ld a, d
    call SetResult

; Return after the third-gun round-consumption check.
C1Gun3FireReturn:
jr_000_2d47:
    ret

; Below six, add one loaded round if BULLET1 is nonzero and set the result; at six, clear flag $80 and the result.
IncGun2Ammo:
IncC1Count1:


    ld a, [wGun2Ammo]
    cp C1LoadedAmmoLimit
    jr nc, C1Gun2LoadFull

    ld a, [wBullet1Count]
    cp $00
    jr z, C1Gun2LoadResult

    ld a, [wGun2Ammo]
    inc a
    ld [wGun2Ammo], a

; Set the result after the second-gun reserve-count check.
C1Gun2LoadResult:
jr_000_2d5d:
    call SetResult
    ret


; Clear the alternate-target bypass and result when the second gun is full.
C1Gun2LoadFull:
jr_000_2d61:
    ld a, C1AltTargetBypass
    call ClearObjFlag
    call ClearResult
    ret

; Consume a loaded round when available; successful shots return the result byte in A.
DecGun2Ammo:
DecC1Count1:


    call ClearResult
    ld a, [wGun2Ammo]
    cp $00
    jr z, C1Gun2FireReturn

    ld d, a
    ld a, [wGun2Ammo]
    dec a
    ld [wGun2Ammo], a
    ld a, d
    call SetResult

; Return after the second-gun round-consumption check.
C1Gun2FireReturn:
jr_000_2d80:
    ret
; END MODULE c1_ammo.asm
; BEGIN MODULE c2_bullet_call.asm

; Load one inventory round into a chamber in bank three, then restore the ROM bank.
UseBulletCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call UseC2Bullet
    call PopRomBank
    ret

; Fire one loaded chamber in bank three without changing inventory, then restore the ROM bank.
TakeBulletCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call TakeC2Bullet
    call PopRomBank
    ret
; END MODULE c2_bullet_call.asm
; BEGIN MODULE c2_counter_call.asm

; Call the case-two indexed counter step in bank three and restore the previous ROM bank.
; This indexed script counter is separate from the event pipeline and train clock.
C2CounterCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call StepC2Counter
    call PopRomBank
    ret

; Return without reading arguments or changing state.
ScriptNoop:


Call_000_2dab:
    ret

; Read an index and clear the byte at the case-two counter base plus that index.
; Keep the result byte and text mode while zeroing the indexed counter.
ClearC2Counter:


    call ReadArg
    ld c, a
    ld b, $00
    ld hl, wC2Counters
    add hl, bc
    xor a
    ld [hl], a
    ret
; END MODULE c2_counter_call.asm
; BEGIN MODULE script_random.asm

; Advance the random byte and set the result only when its low two bits are zero.
TestRandomLow2:


    call ClearResult
    call NextRandom
    ldh a, [hRandByte]
    and $03
    ret nz

    call SetResult
    ret
; END MODULE script_random.asm
; BEGIN MODULE list_remove.asm

; Copy the selected slot group and row to the active list and enter the removal continuation.
; This path reads saved coordinates without searching for the selected packed value.
DropSelList:


Call_000_2dc8:
    ld bc, wSelMode
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wChangeMode], a
    ld bc, wSelRow
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wListRow], a

; Remove the active list entry, refresh lists, then decrement the list end.
FinishListDrop:

jr_000_2de4:
    call DropListEntry
    call RefreshLists
    call DecListEnd
    ret

; Read one script argument and enter list-value removal.
DropListArg:


    call ReadArg

; Find value A and enter removal without testing the search result.
DropListValue:

Call_000_2df1:
    ld [wFindListValue], a
    call FindListValue

; Copy the recorded found group and row, then remove the entry without checking whether a search succeeded.
DropFoundList:

Call_000_2df7:
    ld a, [wFoundGroup]
    ld [wChangeMode], a
    ld a, [wFoundRow]
    ld [wListRow], a

Jump_000_2e03:
    jr FinishListDrop
; END MODULE list_remove.asm
; BEGIN MODULE action_exit.asm

; Set state bit six, show case-two effect ten, play cue seven, wait, show message $4e, and resume the text UI.
PlayExitEffect:

Call_000_2e05:
Jump_000_2e05:
    ld a, [wStateResult]
    or $40
    ld [wStateResult], a
    ld a, $0a
    ld [wFxId], a
    push af
    ld a, $03
    call PushRomBank
    pop af
    call SaveC2Effect
    call PopRomBank
    ld a, $07
    call PlayAudio
    ld a, $78
    call WaitTicks
    ld a, $4e
    call ShowMsg1

; Resume the text UI and wait sixty ticks.
ResumeEffectUi:

Call_000_2e2e:
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    ret

; Reset scrolling, wait one tick, and play the exit effect.
; Discard the opcode-loop CPU return address and finish through EndBankAction.
; Consume no script operand; a following script $ff is left unread.
ExitActionFx:


    call ResetObjScroll
    ld a, $01
    call WaitTicks
    call PlayExitEffect
    pop bc
    jp EndBankAction

; Reset scrolling, wait one tick, and set result bit six.
; Discard the opcode-loop CPU return address and finish through EndBankAction.
; Consume no script operand; a following script $ff is left unread.
ExitActionFlag:


    call ResetObjScroll

Jump_000_2e49:
    ld a, $01
    call WaitTicks
    ld a, [wStateResult]
    or $40
    ld [wStateResult], a
    pop bc
    jp EndBankAction
; END MODULE action_exit.asm
; BEGIN MODULE scene_effect_call.asm

; Read the current passenger-room effect in bank three, then enter the shared effect selector.
TrainRoomEffect:
RoomEffect:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call TrainRoomFx
    call PopRomBank
    jr EffectValue

; Reset object scrolling, read one effect index, and enter the case-specific effect path.
ScriptEffect:

    call ResetObjScroll
    call ReadArg

; Store effect index A and dispatch to the case-one or case-two effect bank.
EffectValue:

jr_000_2e6f:
    ld [wFxId], a
    ld a, [wCaseId]
    cp $00
    jr nz, EffectValueCaseII

    push af
    ld a, $02
    call PushRomBank
    pop af
    call PlayC1Effect
    call PopRomBank
    ret


; Dispatch the selected effect to the Case II bank.
EffectValueCaseII:
jr_000_2e87:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call SaveC2Effect
    call PopRomBank
    ret

; Read an effect index and show the case-two effect without saving the prior scene again.
ScriptC2Effect:


    call ReadArg
    ld [wFxId], a
    push af
    ld a, $03
    call PushRomBank
    pop af
    call ShowC2Effect
    call PopRomBank
    ret

; Case I reads one end-effect index; Case II reads no operand and restores the saved effect.
FinishEffect:


    ld a, [wCaseId]
    cp $00
    jr nz, FinishEffectCaseII

    call ResetObjScroll
    call ReadArg
    ld [wFxId], a
    push af
    ld a, $02
    call PushRomBank
    pop af
    call FinishC1Effect
    call PopRomBank
    ret


; Restore the saved Case II scene effect.
FinishEffectCaseII:
jr_000_2ec7:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call RestoreC2Effect
    call PopRomBank
    ret
; END MODULE scene_effect_call.asm
; BEGIN MODULE script_audio.asm

; Read one script argument and pass it to PlayAudio.
ScriptPlayAudio:


    call ReadArg
    call PlayAudio
    ret
; END MODULE script_audio.asm
; BEGIN MODULE c1_coin_find.asm

; Read one argument before adding coins and searching the list.
AddCoinFindArg:
AddCountFindArg:
    call ReadArg

; AddC1Coins returns zero in A, which is also the inventory ID for coins.
AddCoinFind:
AddCountFind:
Call_000_2edf:
    call AddC1Coins
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    call RefreshLists
    ret
; END MODULE c1_coin_find.asm
; BEGIN MODULE c1_cash.asm

; Remove any bills and all coins, then redraw Joe's alley.
ClearC1Cash:
ClearC1Count:
Call_000_2eef:
    ld a, C1ItemTwentyDollarBill
    call ReadItemFlag
    ld a, [wStateResult]
    and $01
    jr z, C1ClearCashSecondBill

    ld a, C1ItemTwentyDollarBill
    call DropListValue
    ld a, C1ItemTwentyDollarBill
    call ClearItemFlag
    ld a, C1ItemTwentyDollarBill
    call SetItemState

; The two bills share a name but have separate inventory flags.
C1ClearCashSecondBill:
jr_000_2f0a:
    ld a, C1ItemTwentyDollarBillAlt
    call ReadItemFlag

Jump_000_2f0f:
    ld a, [wStateResult]
    and $01
    jr z, C1ClearCashCoins

    ld a, C1ItemTwentyDollarBillAlt
    call DropListValue
    ld a, C1ItemTwentyDollarBillAlt
    call ClearItemFlag
    ld a, C1ItemTwentyDollarBillAlt
    call SetItemState

; Refresh the coin entry even if Ace had neither bill.
C1ClearCashCoins:
jr_000_2f25:
    call ResumeTextUI
    xor a
    ld [wC1Coins], a
    ld [wArg0], a
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    ld a, C1RoomIdJoeAlley
    call DrawRoomAt
    ret
; END MODULE c1_cash.asm
; BEGIN MODULE c1_room_event_call.asm

; Run the Case I room-event check in bank two and restore the previous ROM bank.
C1RoomEventCall:


    push af
    ld a, $02
    call PushRomBank
    pop af
    call TryC1RoomEvent
    call PopRomBank
    ret
; END MODULE c1_room_event_call.asm
; BEGIN MODULE c1_coin_two.asm

; Opcode $67 charges for the bum's tip only if Ace can afford it.
SpendTwoCoins:
SpendListTwo:
    ld a, [wC1Coins]
    cp C1BumHintCost
    jr nc, C1SpendTwoCoinsReady

    call ClearResult
    ret

; AddCoinFind takes an 8-bit delta and refreshes the inventory.
C1SpendTwoCoinsReady:
jr_000_2f62:
    ld a, LOW(-C1BumHintCost)
    ld [wArg0], a
    call AddCoinFind
    call SetResult
    ret
; END MODULE c1_coin_two.asm
; BEGIN MODULE bj_call.asm

; Select bank $29, run the blackjack session, and restore the previous ROM bank.
BlackjackCall:


    push af
    ld a, $29
    call PushRomBank
    pop af
    call RunBlackjack
    call PopRomBank
    ret
; END MODULE bj_call.asm
; BEGIN MODULE c2_train_calls.asm

; Display trains two through five in bank three, then restore the previous ROM bank.
Trains2To5Call:
C2SchedLowCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call ShowTrains2To5
    call PopRomBank
    ret

; Display trains six through nine in bank three, then restore the previous ROM bank.
Trains6To9Call:
C2SchedHighCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call ShowTrains6To9
    call PopRomBank
    ret

; Select the current train fare in bank three, then restore the previous ROM bank.
TrainFareCall:
C2SchedCostCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call PickTrainFare
    call PopRomBank
    ret
; END MODULE c2_train_calls.asm
; BEGIN MODULE c2_cash_call.asm

; Compare Case II cash with wTrainFare in bank three, then restore the previous bank.
CheckCashCall:
CheckWordCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call TestC2Cash
    call PopRomBank
    ret

; Copy wTrainFare to wArg0 before spending Case II cash.
SpendCashCost:
SpendWordCost:


    ld a, [wTrainFare]
    ld [wArg0], a
    jr SpendCashArg

; Set wArg0 to one before spending one dollar of Case II cash.
SpendCashOne:
SpendWordOne:

    ld a, $01
    ld [wArg0], a

; Spend wArg0 dollars in bank three and refresh lists only when the result is set.
SpendCashArg:
SpendWordArg:

jr_000_2fc1:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call SpendC2Cash

Jump_000_2fcb:
    call PopRomBank
    ld a, [wStateResult]
    and $01

Jump_000_2fd3:
    ret z

    call RefreshLists
    ret
; END MODULE c2_cash_call.asm
; BEGIN MODULE chip_calls.asm

; Call chip purchase in bank three and restore the previous ROM bank.
BuyChipsCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call BuyChips
    call PopRomBank
    ret

; Call chip cash-out in bank three and restore the previous ROM bank.
SellChipsCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call SellChips
    call PopRomBank
    ret
; END MODULE chip_calls.asm
; BEGIN MODULE c2_desert_call.asm

; Move through the desert grid in bank three, then restore the previous ROM bank.
DesertMoveCall:
C2GridMoveCall:


    push af

Jump_000_2ff5:
    ld a, $03
    call PushRomBank
    pop af
    call MoveDesert
    call PopRomBank
    ret
; END MODULE c2_desert_call.asm
; BEGIN MODULE c2_shop_call.asm

; Run the purchase menu in bank three and restore the previous bank.
C2ShopCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call RunC2Shop
    call PopRomBank
    ret
; END MODULE c2_shop_call.asm
; BEGIN MODULE change_bank.asm

; Call ApplyChange in bank 3 and restore the previous ROM bank.
ApplyChangeBank:


Call_000_3010:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call ApplyChange
    call PopRomBank
    ret

; Call UndoC2Change in bank 3 and restore the previous ROM bank.
UndoChangeBank:


Call_000_301e:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call UndoC2Change
    call PopRomBank
    ret
; END MODULE change_bank.asm
; BEGIN MODULE c2_cells.asm

; Consume a battery when available, refresh lists, and set the result; at zero, clear the result.
; Success is set after RefreshLists returns; this helper makes no direct aggregate-flag removal.
UseC2Cell:
UseC2Count2:


    ld a, [wC2Cells]
    cp $00

Jump_000_3031:
    jr z, C2CellEmpty

    dec a
    ld [wC2Cells], a
    call RefreshLists
    call SetResult

Jump_000_303d:
    ret


; Clear the result when no Case II battery remains.
C2CellEmpty:
jr_000_303e:
    call ClearResult
    ret
; END MODULE c2_cells.asm
; BEGIN MODULE c2_view_reload.asm

; Load case-two palettes and select its scene through bank three, then call ReloadScene.
ReloadC2Map:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call LoadC2Pal
    call PopRomBank
    push af

Call_000_3050:
    ld a, $03
    call PushRomBank
    pop af
    call PickC2Scene
    call PopRomBank
    call ReloadScene
    ret
; END MODULE c2_view_reload.asm
; BEGIN MODULE map_step_calls.asm

; Select bank $29, draw rectangle states two and three with their original waits, and restore the bank.
MapPulse23Call:


Call_000_3060:
    push af

Call_000_3061:
    ld a, $29
    call PushRomBank
    pop af
    call MapPulse23
    call PopRomBank
    ret

; Select bank $29, run map steps one through twelve, and restore the bank.
MapStepsCall:


    push af
    ld a, $29
    call PushRomBank
    pop af
    call RunMapSteps
    call PopRomBank
    ret
; END MODULE map_step_calls.asm
; BEGIN MODULE audio_repeat.asm

; Initialize E to $18 and repeat cue $10 with six-tick waits until E reaches zero.
RepeatCue10:


Call_000_307c:
    ld e, $18

; Play cue ten and wait six ticks for each remaining iteration.
RepeatCue10Loop:
jr_000_307e:
    ld a, $10
    call PlayAudio
    ld a, $06

Jump_000_3085:
    call WaitTicks
    dec e
    jr nz, RepeatCue10Loop

    ret
; END MODULE audio_repeat.asm
; BEGIN MODULE list_refresh.asm

; Prepare the selected item through bank one and refresh lists.
RefreshItemList:


    push af
    ld a, $01
    call PushRomBank
    pop af
    call PrepItem
    call PopRomBank
    call RefreshLists
    ret
; END MODULE list_refresh.asm
; BEGIN MODULE c2_funds.asm

; Read a two-byte target and branch when chips are zero and Case II cash is below five dollars.
BranchNoFunds:
BranchWordFive:


    call TestC2Funds
    jp BranchIfClear

; Set the result when chips are nonzero or Case II cash is at least five dollars; otherwise clear it.
TestC2Funds:
TestWordFive:


Call_000_30a3:
    ld a, [wChips]
    cp $00
    jr nz, C2FundsAvailable

    ld a, [wC2Cash]

Jump_000_30ad:
    sub C2FundsMinimumCash
    ld a, [wC2Cash+1]
    sbc $00
    jr nc, C2FundsAvailable

    call ClearResult
    ret


Jump_000_30ba:
; Set the result when chips or sufficient cash are available.
C2FundsAvailable:
jr_000_30ba:
    call SetResult
    ret
; END MODULE c2_funds.asm
; BEGIN MODULE obj_blink.asm

; Wait sixteen ticks, call the object-pair effect once, then fall through and execute it a second time.
BlinkObjTwice:


    ld a, $10
    call WaitTicks
    call BlinkObjPair

; Hide object $0d, draw object $0e for forty-eight ticks, then restore their visibility and wait another forty-eight ticks.
BlinkObjPair:

Call_000_30c6:
    ld a, $0d
    call ClearObjVisible
    call BuildObjList
    ld a, $0e
    ld [wDrawObj], a
    call SetObjVisible
    push af
    ld a, $02
    call PushRomBank
    pop af
    call AddRoomObj
    call PopRomBank
    call ResetObjScroll
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank

Call_000_30f3:
    call SubmitOam
    ld a, $30
    call WaitTicks
    ld a, $0e
    call ClearObjVisible
    ld a, $0d
    call SetObjVisible
    call RefreshObjs
    ld a, $30
    jp WaitTicks
; END MODULE obj_blink.asm
; BEGIN MODULE c2_item_call.asm

; Call the bank-three selected list-item conversion and restore the previous ROM bank.
CheckC2ListItem:


Call_000_310d:
    push af
    ld a, $03

Call_000_3110:
    call PushRomBank
    pop af
    call MapC2ListItem
    call PopRomBank
    ret
; END MODULE c2_item_call.asm
; BEGIN MODULE c2_choice_call.asm

; Ask about blackjack rules in bank three and restore the previous bank.
C2ChoiceCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call Ask21Rules
    call PopRomBank
    ret
; END MODULE c2_choice_call.asm
; BEGIN MODULE list_clear.asm

; Write $ff to the type and ID fields of both operation slots.
ResetItemSlots:


    ld a, $ff
    ld [wItemType], a
    ld [wItemId], a
    ld [wAltSlot], a
    ld [wAltSlot+1], a
    ret

; Fill the regional working-list row with $ff.
ClearWorkList:


Call_000_3138:
Jump_000_3138:
    ld hl, wWorkList
    ld d, $00

Jump_000_313d:
; Write the next $ff working-list byte using the regional row length.
ClearWorkListNextByte:
jr_000_313d:
    ld a, $ff
    ld [hl+], a
    inc d
    ld a, d
    cp UsWorkListClearBytes
    jr c, ClearWorkListNextByte

    ret
; END MODULE list_clear.asm
; BEGIN MODULE pending.asm
; Double the last index in A; replace only the scratch low byte and inherit its high byte.
; Store selected type before reading selected ID; restore both scratch bytes on return.
WriteChange:

Call_000_3147:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    ld a, [wPendingLast]
    add a
    ldh [hChangePos], a
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wPendingOps
    add hl, bc
    ld [hl], a
    ld bc, wItemId
    ldh a, [hItemSlot]

Jump_000_3173:
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wPendingArgs
    add hl, bc
    ld [hl], a
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Zero-extend the current index and double HL before reading the type/value pair.
ReadChange:

Call_000_3190:
    ld a, [wPendingCur]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, wPendingOps

Jump_000_319a:
    add hl, bc
    ld a, [hl+]
    ld [wChangeType], a
    ld a, [hl]
    ld [wChangeValue], a
    ret
; END MODULE pending.asm
; BEGIN MODULE list_work.asm

; Select the operation list source; any nonzero slot low byte adds sixteen before copying.
CopySlotList:


Call_000_31a4:
    ld bc, wOpList
    ld a, c
    ld [wWorkSrc], a
    ld a, b
    ld [wWorkSrc+1], a
    ldh a, [hItemSlot]
    cp $00
    jr z, CopyWorkList

    ld a, [wWorkSrc]
    ld c, a
    ld a, [wWorkSrc+1]
    ld b, a
    ld hl, OpSlotAlternate
    add hl, bc
    ld a, l
    ld [wWorkSrc], a
    ld a, h
    ld [wWorkSrc+1], a

; Compact six source bytes, skipping $ff; leave the destination tail untouched.
; Preserve both scratch words. Callers clear the regional work list first.
CopyWorkList:

Call_000_31c9:
jr_000_31c9:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    ld d, a
    ld a, $00
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    ld d, a
    ld a, $00
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

Call_000_31ef:
; Read the next of six source bytes from the selected work-list source.
CopyWorkListScan:
jr_000_31ef:
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, [wWorkSrc]
    ld c, a
    ld a, [wWorkSrc+1]
    ld b, a
    add hl, bc
    ld a, [hl]
    cp $ff

Jump_000_3201:
    jr z, CopyWorkListAdvance

    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wWorkList
    add hl, bc

Call_000_320f:
    ld [hl], a
    ld d, a
    ldh a, [hItemSlot]
    inc a
    ldh [hItemSlot], a
    ld a, d

; Advance the source offset and continue until six bytes have been checked.
CopyWorkListAdvance:
jr_000_3217:
    ld d, a
    ldh a, [hChangePos]
    inc a
    ldh [hChangePos], a
    ld a, d
    ld d, a
    ldh a, [hChangePos]
    cp WorkListInputBytes
    ld a, d
    jr c, CopyWorkListScan

    pop hl
    push af
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret
; END MODULE list_work.asm
; BEGIN MODULE list_end.asm

; Set the list input and cursor, save the old mode, select the requested mode, and refresh lists.
RefreshListMode:


Call_000_3239:
    ld a, InputSelPrevPage
    ld [wInputSel], a
    ld a, $04
    ld [wCursorX], a
    ld a, $9c
    ld [wCursorY], a
    ld a, [wOpByte]

Jump_000_324b:
    ld d, a
    ld a, [wChangeMode]
    ld [wPrevListMode], a
    cp d
    jr z, RefreshListModeDraw

    ld a, [wOpByte]
    ld [wChangeMode], a

; Refresh the list after retaining or changing its selected mode.
RefreshListModeDraw:
jr_000_325b:
    call RefreshLists
    ret

; Clear the result; show message $73 and set it when the regional list capacity is reached.
CheckListFull:


    call ClearResult
    ld a, [wListMax]
    cp UsListFullGroupLimit
    jr c, CheckListFullReturn

    ld a, $73
    call ShowMsg2
    call SetResult

; Return the capacity result after the optional full-list reply.
CheckListFullReturn:
jr_000_3271:
    ret

; Decrement the end row; on underflow wrap to the regional final row and decrement the end group.
DecListEnd:


Call_000_3272:
    ld a, [wListEndRow]
    dec a
    ld [wListEndRow], a
    cp $ff
    ret nz

Jump_000_327c:
    ld a, UsListLastRowIndex
    ld [wListEndRow], a
    ld a, [wListMax]
    dec a
    ld [wListMax], a
    ret

; Store the end group and row into the selected operation slot mode and row fields.
StoreListEnd:


Call_000_3289:
    ld a, [wListMax]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wSelMode
    add hl, bc
    ld [hl], a
    ld a, [wListEndRow]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wSelRow
    add hl, bc
    ld [hl], a
    ret
; END MODULE list_end.asm
; BEGIN MODULE list_pos.asm

; Store mode * row stride + row in the scratch index; US stride is 7, JP stride is 8.
GetListPos:


Call_000_32aa:
    ld a, [wChangeMode]
    ld c, a
    add a
    add a
    add a
    sub c
    ld c, a
    ld a, [wListRow]
    add c
    ld c, a
    ld b, $00
    ld a, c
    ldh [hChangePos], a
    ld a, b
    ldh [hChangePos+1], a
    ret
; END MODULE list_pos.asm
; BEGIN MODULE list_end_pos.asm

; Store the byte-wrapped end-group/row offset with a zero scratch high byte.
GetListEndPos:


Call_000_32c1:
    ld a, [wListMax]
    ld c, a
    add a
    add a
    add a
    sub c
    ld c, a
    ld a, [wListEndRow]

Jump_000_32cd:
    add c
    ld c, a
    ld b, $00
    ld a, c
    ldh [hChangePos], a
    ld a, b
    ldh [hChangePos+1], a
    ret
; END MODULE list_end_pos.asm
; BEGIN MODULE change_list_call.asm

; Call the bank 5 list reader while preserving the scratch index and ROM bank.
PrepChangeList:


Call_000_32d8:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a

Jump_000_32df:
    pop af
    push hl
    push af
    ld a, $05
    call PushRomBank
    pop af
    call ReadChangeList
    call PopRomBank
    pop hl
    push af
    ld a, l

Call_000_32f1:
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret
; END MODULE change_list_call.asm
; BEGIN MODULE list_drop.asm

; Select the full-list counter endpoint before the shared byte-counter deletion loop.
DropListEntry:


Call_000_32f8:
    ld a, UsListDropFullEndOffset
    ld [wDropEnd], a

; Save the scratch index and resolve the row before shifting list entries.
DropListStart:
jr_000_32fd:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    call GetListPos
    ldh a, [hChangePos]
    ld c, a
    inc c
    ld b, $00
    ld hl, wListBase
    add hl, bc

; Test the byte counter before copying; C wraps while HL keeps advancing.
DropListShiftNext:
jr_000_3313:
    ld a, [wDropEnd]
    cp c
    jr z, DropListFinish

    ld a, [hl-]
    ld [hl+], a
    inc hl
    inc c
    jr DropListShiftNext

; Write the final $ff byte and restore the saved scratch index.
DropListFinish:
jr_000_331f:
    ld a, $ff
    dec hl
    ld [hl], a
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Use the first-two-group limit and enter the same list-entry deletion loop.
DropListHead:


Call_000_332d:
    ld a, UsListDropHeadEndOffset
    ld [wDropEnd], a
    jr DropListStart
; END MODULE list_drop.asm
; BEGIN MODULE list_find.asm

; Scan list groups from group two while preserving the shared scratch index.
FindListValue:

Call_000_3334:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af

Call_000_333c:
    push hl
    call ScanListValue
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Find the target in groups two onward; store its group and row and set the result on a match.
ScanListValue:


Call_000_334a:
    ld a, ListSearchFirstGroup
    ld [wFoundGroup], a
    xor a

Jump_000_3350:
    ld [wFoundRow], a
    ld d, a
    ld a, UsListSearchStartOffset
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

; Compare the target with the next stored list byte.
FindListNextValue:
jr_000_335d:
    ld bc, wListBase
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a

Call_000_3369:
    ld a, [wFindListValue]
    cp d
    jr z, FindListMatched

    ld a, [wFoundRow]
    inc a
    ld [wFoundRow], a
    cp UsListPageRows
    jr nz, FindListAdvance

    xor a
    ld [wFoundRow], a
    ld a, [wFoundGroup]
    inc a
    ld [wFoundGroup], a

; Advance the byte offset and continue until the regional full-list limit.
FindListAdvance:
jr_000_3385:
    ld d, a
    ldh a, [hChangePos]
    inc a
    ldh [hChangePos], a
    ld a, d
    ld d, a
    ldh a, [hChangePos]
    cp UsListSearchEndOffset
    ld a, d
    jr c, FindListNextValue

    call ClearResult
    ret


; Set result bit zero with the matched group and row retained.
FindListMatched:
jr_000_3398:
    call SetResult
    ret
; END MODULE list_find.asm
; BEGIN MODULE list_scroll.asm

; Set list cursor position and input selection, then call bank-one ScrollSelection.
ScrollListCursor:


Call_000_339c:
    ld a, $04
    ld [wCursorX], a
    ld a, $9c
    ld [wCursorY], a
    ld a, InputSelPrevPage
    ld [wInputSel], a
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ScrollSelection
    call PopRomBank
    ret
; END MODULE list_scroll.asm
; BEGIN MODULE list_head_drop.asm

; Read a target byte from the script and enter the head-list deletion path.
ScriptDropHead:


    call ReadArg

; Store target A, scan the head row, delete using that row, and refresh lists.
DropHeadValue:

Call_000_33bc:
    ld [wFindListValue], a

Call_000_33bf:
    call FindHeadValue
    ld a, $01
    ld [wChangeMode], a
    ld a, [wFoundRow]
    ld [wListRow], a
    call DropListHead
    call RefreshLists
    ret

; Call the original carry-controlled head-list scan.
FindHeadValue:


Call_000_33d4:
    call ScanHeadValue
    ret

; Compare the target with the head-list bytes and retain the original carry-controlled loop.
ScanHeadValue:


Call_000_33d8:
    xor a
    ld [wFoundRow], a
    ld c, UsListPageRows
    ld hl, wWorkList

; Compare the target with the head row, retaining the original carry-controlled retry.
FindHeadCompare:
jr_000_33e1:
    ld a, [wFindListValue]
    cp [hl]
    jr z, FindHeadReturn

    ld a, [wFoundRow]
    inc a
    ld [wFoundRow], a
    inc hl
    inc c
    ld a, UsListDropHeadEndOffset

Call_000_33f2:
    cp c
    ; Keep the original carry test: the normal first mismatch returns row one.
    jr c, FindHeadCompare

; Return the matched row or row one after the initial mismatch.
FindHeadReturn:
jr_000_33f5:
    ret
; END MODULE list_head_drop.asm
; BEGIN MODULE prop1_test.asm

; Read a property index from the script, set the result from its bit two, and preserve the shared scratch index.
TestProp1Arg:


    call ReadArg
    ld [wArg0], a
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    ld a, [wArg0]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    call ClearResult
    ld bc, wProp1
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and $04
    jr z, TestProp1RestoreIndex

    call SetResult

; Restore the saved HRAM scratch index after testing property-one bit two.
TestProp1RestoreIndex:
jr_000_3422:
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret
; END MODULE prop1_test.asm
; BEGIN MODULE prop1_bits.asm

; Read one property index and enter the existing bit-two setter.
ScriptSetProp1:


    call ReadArg
; A = property index; set bit 2 in wProp1, with the Case I index $06 presence callback.
SetProp1:

Call_000_342f:
    ld [wArg0], a
    push af
    ldh a, [hChangePos]

Call_000_3435:
    ld l, a
    ldh a, [hChangePos+1]

Call_000_3438:
    ld h, a
    pop af
    push hl
    ld a, [wArg0]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld bc, wProp1
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    or $04

Call_000_3450:
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wProp1
    add hl, bc
    ld [hl], a
    ld a, [wCaseId]
    cp $00
    jr nz, SetProp1RestoreIndex

Call_000_3464:
    ld a, [wArg0]
    cp $06
    jr nz, SetProp1RestoreIndex

    ld a, $18
    call SetObjPresent

; Restore the saved index after the property-one write and optional presence hook.
SetProp1RestoreIndex:
jr_000_3470:
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Read one property index and enter the existing bit-two clearer.
ScriptClrProp1:


    call ReadArg
; A = property index; clear bit 2 in wProp1 and preserve the scratch index.
ClearProp1:

Call_000_347d:
    ld [wArg0], a
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    ld a, [wArg0]

Call_000_348c:
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld bc, wProp1
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and $fb
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wProp1
    add hl, bc
    ld [hl], a
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret
; END MODULE prop1_bits.asm
INCLUDE "prop4_bits.asm"
; BEGIN MODULE group_header.asm

; Multiply the full index by eight in HL, unlike the wrapped content-list offset.
; OR zero and write back the unchanged group header.
TouchGroup:


Call_000_36a1:
    ld [wArg0], a
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    ld bc, wGroupData
    add hl, bc
    ld a, [hl]
    or $00
    ld [hl], a
    ret

; A = group index; retain only bits 0 and 4 of its eight-byte record header.
MaskGroup:


Call_000_36b3:
    ld [wArg0], a
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    ld bc, wGroupData
    add hl, bc
    ld a, [hl]
    and GroupHeaderRetainedBits
    ld [hl], a
    ret
; END MODULE group_header.asm
; BEGIN MODULE list_item.asm

; A = packed byte; store it in the selected slot at wListPacked, then decode it in bank 5.
SetListItem:

Call_000_36c5:
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wListPacked
    add hl, bc
    ld [hl], a
    push af
    ld a, $05
    call PushRomBank
    pop af
    call DecodeListItem
    call PopRomBank
    ret

; A = packed byte; decode the selected type/value in bank 5 without writing wListPacked.
DecodeList:

Call_000_36e0:
    push af
    ld a, $05
    call PushRomBank
    pop af
    call DecodeListItem
    call PopRomBank
    ret
; END MODULE list_item.asm
; BEGIN MODULE case_cue.asm

; Play audio $23 for Case I or $12 for Case II.
PlayCaseCue:


Call_000_36ee:
    ld a, [wCaseId]
    cp $00
    jr nz, CaseCueSelectCase2

    ld a, $23
    jr CaseCuePlaySelected

; Use cue $12 for Case II.
CaseCueSelectCase2:
jr_000_36f9:
    ld a, $12

; Submit the case-selected cue through PlayAudio.
CaseCuePlaySelected:
jr_000_36fb:
    call PlayAudio
    ret
; END MODULE case_cue.asm

ClearMasks:
Call_000_36ff:
Jump_000_36ff:
    db $fe, $fd, $fb, $f7, $ef, $df, $bf, $7f
INCLUDE "mono.asm"
; BEGIN MODULE save_call.asm

; Call LoadSave in bank 1 and restore the previous ROM bank.
LoadGame:


Call_000_3724:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call LoadSave
    call PopRomBank
    ret

; Call StoreSave in bank 1 and restore the previous ROM bank.
StoreGame:


Call_000_3732:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call StoreSave
    call PopRomBank
    ret

; Call the original partial ClearSave in bank 1 and restore the previous ROM bank.
EraseGame:


Call_000_3740:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ClearSave
    call PopRomBank
    ret

; Call ScanSaves in bank 1 and restore the previous ROM bank.
ScanGames:


Call_000_374e:
Jump_000_374e:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ScanSaves
    call PopRomBank
    ret
; END MODULE save_call.asm
; BEGIN MODULE state_call.asm

; Call SaveSnapshot in bank 1, then restore the previous ROM bank.
SaveState:


Call_000_375c:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call SaveSnapshot
    call PopRomBank
    ret

; Call LoadSnapshot in bank 1, then restore the previous ROM bank.
RestoreState:


Call_000_376a:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call LoadSnapshot
    call PopRomBank
    ret
; END MODULE state_call.asm
; BEGIN MODULE action_calls.asm

; Call CheckC1Rooms in bank 2 and restore the previous ROM bank.
CheckRooms:


    push af
    ld a, $02
    call PushRomBank
    pop af
    call CheckC1Rooms
    call PopRomBank
    ret

; Read one script argument from bank 6 and restore the previous ROM bank.
ReadC1Arg:


Call_000_3786:
    ld a, $06
    call PushRomBank
    call ReadArg
    call PopRomBank
    ret

; Call InitSelAction in bank 2 and restore the previous ROM bank.
InitAction:


Call_000_3792:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call InitSelAction
    call PopRomBank
    ret
; END MODULE action_calls.asm
; BEGIN MODULE view_call.asm

; Call FadeFromWhite in bank 1 and restore the previous ROM bank.
FadeIn:


Call_000_37a0:
Jump_000_37a0:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FadeFromWhite
    call PopRomBank
    ret

; Call FadeToWhite in bank 1 and restore the previous ROM bank.
FadeOut:


Call_000_37ae:
Jump_000_37ae:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call FadeToWhite
    call PopRomBank
    ret

; Call InitC1View in bank 1 and restore the previous ROM bank.
ReloadC1View:


Call_000_37bc:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call InitC1View
    call PopRomBank
    ret

; Call InitC2View in bank 3 and restore the previous ROM bank.
ReloadC2View:


Call_000_37ca:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call InitC2View
    call PopRomBank
    ret
; END MODULE view_call.asm
; BEGIN MODULE save_prompt_call.asm

; Run save confirmation in bank two and restore the previous ROM bank.
SavePromptCall:


Call_000_37d8:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RunSavePrompt
    call PopRomBank
    ret
; END MODULE save_prompt_call.asm
; BEGIN MODULE list_view_calls.asm

; Call DrawC1Marks in bank 1 and restore the previous ROM bank.
RefreshC1Marks:


    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawC1Marks
    call PopRomBank
    ret

; Call the list UI redraw in bank 1, then restore the previous ROM bank.
RefreshLists:


Call_000_37f4:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call DrawListUI
    call PopRomBank

Jump_000_3801:
    ret
; END MODULE list_view_calls.asm
; BEGIN MODULE effect_obj_call.asm

; Call the bank-two single-object list draw and restore the previous ROM bank.
DrawEffectObj:


Call_000_3802:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call BuildEffectObj
    call PopRomBank
    ret
; END MODULE effect_obj_call.asm
; BEGIN MODULE room_target_call.asm

; Run the Case I hit test in the current bank-one context, or switch to bank three for Case II.
PickRoomTarget:


    ld a, [wCaseId]
    cp $00
    jr nz, PickRoomTargetCase2

    call C1PickTarget
    ret


; Switch to bank three for the Case II room-target hit test.
PickRoomTargetCase2:
jr_000_381b:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call C2PickTarget
    call PopRomBank
    ret
; END MODULE room_target_call.asm
; BEGIN MODULE obj_render_call.asm

; Render the current object list in bank two and restore the previous ROM bank.
RenderObjsCall:


Call_000_3829:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call RenderObjList
    call PopRomBank
    ret
; END MODULE obj_render_call.asm
; BEGIN MODULE room_cue_call.asm

; Call the bank-two room audio selector with the original A and restore the previous ROM bank.
RoomCueCall:


Call_000_3837:
Jump_000_3837:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call PlayRoomCue
    call PopRomBank
    ret
; END MODULE room_cue_call.asm
; BEGIN MODULE c2_events_call.asm

; Call the case-two event chain in bank three and restore the previous ROM bank.
; Dispatched after a returned primary action, outside the frame-wait service.
C2EventsCall:


Call_000_3845:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call StepC2Events
    call PopRomBank
    ret
; END MODULE c2_events_call.asm
; BEGIN MODULE map_step_bank.asm

; Call the forward map-step transition in bank $29 and restore the bank.
MapStepsBank:


Call_000_3853:
    push af
    ld a, $29
    call PushRomBank
    pop af
    call RunMapSteps
    call PopRomBank
    ret

; Call the reverse map-step transition in bank $29 and restore the bank.
MapReverseBank:


Call_000_3861:
    push af
    ld a, $29
    call PushRomBank
    pop af
    call ReverseMapSteps
    call PopRomBank
    ret
; END MODULE map_step_bank.asm
; BEGIN MODULE item_prep_call.asm

; Call PrepItem in bank one with the original A and restore the previous ROM bank.
PrepItemBank:


Call_000_386f:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call PrepItem
    call PopRomBank
    ret
; END MODULE item_prep_call.asm
; BEGIN MODULE map_pulse_call.asm

; Select bank $29, draw rectangle states one and zero with the original wait, and restore the bank.
MapPulse10Call:


Call_000_387d:
    push af
    ld a, $29
    call PushRomBank
    pop af
    call MapPulse10
    call PopRomBank

Jump_000_388a:
    ret
; END MODULE map_pulse_call.asm
; BEGIN MODULE map_pulse_bank.asm

; Select bank zero, enter its bank-$29 rectangle-state wrapper, and restore the original bank stack.
MapPulse23Bank:


    push af
    ld a, $00
    call PushRomBank
    pop af
    call MapPulse23Call
    call PopRomBank
    ret
; END MODULE map_pulse_bank.asm
; BEGIN MODULE scroll_call.asm
; Call the bank 1 scroll reset while restoring the previous ROM bank.
ResetObjScroll:


Call_000_3899:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ResetScroll
    call PopRomBank
    ret
; END MODULE scroll_call.asm
; BEGIN MODULE video_call.asm

; Call bank 2 PlayAnim with the original A, then restore the previous ROM bank.
PlayBankAnim:


Call_000_38a7:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call PlayAnim
    call PopRomBank
    ret

; Call bank 2 StepC2Anim with the original A, then restore the previous ROM bank.
StepBankAnim:


Call_000_38b5:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call StepC2Anim
    call PopRomBank
    ret

; Call bank 1 ReadSceneGfx with the original A, then restore the previous ROM bank.
ReadBankGfx:


Jump_000_38c3:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ReadSceneGfx
    call PopRomBank
    ret

; Call bank 1 DrawCursor with the original A, then restore the previous ROM bank.
DrawBankCursor:


Call_000_38d1:
    push af
    ld a, $01
    call PushRomBank

Call_000_38d7:
    pop af
    call DrawCursor
    call PopRomBank
    ret
; END MODULE video_call.asm
; BEGIN MODULE c1_after_fx_call.asm

; Call the case-one post-effect text sequence in bank one and restore the previous ROM bank.
C1AfterFxCall:


Call_000_38df:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ShowC1AfterFx
    call PopRomBank
    ret
; END MODULE c1_after_fx_call.asm
; BEGIN MODULE credit_bg.asm

; Clear and submit OAM, read the scene background in bank one, then continue into ending graphics loading.
; The winning path retains object cache $83: ReadSceneBg requests $7f without replacing a valid ID.
LoadCreditBg:


Call_000_38ed:
    call ClearOam
    call SubmitOam
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ReadSceneBg

; Pop the previously pushed ROM bank, then continue into ending graphics loading.
FinishCreditBg:

Call_000_38fd:
    call PopRomBank

; Request the timer, disable LCD, load indexed bank-$3e map and palette data, restore LCD and blank OAM.
LoadCreditGfx:
    call RequestTimer
    call DisableLcd
    ld a, [wCreditIndex]
    push af
    ld a, $3e
    call PushRomBank
    pop af
    call LoadCreditMap
    call PopRomBank
    call StopTimer
    call RestoreLcd
    call BlankOam
    ret
; END MODULE credit_bg.asm
; BEGIN MODULE c2_put_refresh_call.asm

; Call RefreshC2Put in bank three with the original A, then restore the previous ROM bank.
C2PutRefreshCall:


    push af
    ld a, $03
    call PushRomBank
    pop af
    call RefreshC2Put
    call PopRomBank
    ret
; END MODULE c2_put_refresh_call.asm
; BEGIN MODULE list_mark_call.asm

; Call ClearListMark in bank one with the original A, then restore the previous ROM bank.
ClearListMarkCall:


Call_000_392e:
    push af
    ld a, $01
    call PushRomBank
    pop af
    call ClearListMark
    call PopRomBank
    ret
; END MODULE list_mark_call.asm
; BEGIN MODULE change_flush_call.asm

; Call FlushChanges in bank two with the original A, then restore the previous ROM bank.
FlushChangesCall:


Call_000_393c:
    push af
    ld a, $02
    call PushRomBank
    pop af
    call FlushChanges
    call PopRomBank
    ret
; END MODULE change_flush_call.asm
; BEGIN MODULE action_c2.asm

; Keep the regional take-action list limit; resolve the action code, then use the fallback or start its script.
RunC2Action:


Call_000_394a:
    ld a, [wCaseId]
    cp $00
    jr z, C2ActionLookup

    ld a, [wSelAction]
    cp SelActionTake
    jr nz, C2ActionLookup

    ld a, [wListMax]
    cp UsListFullGroupLimit
    jr c, C2ActionLookup

    ld a, $93
    call ShowMsg1
    ret


; Resolve the Case II action code after the regional capacity gate.
C2ActionLookup:
jr_000_3965:
    push af
    ld a, $03
    call PushRomBank
    pop af
    call PickC2Action
    call PopRomBank
    ld a, [wActionCode]
    cp $ff
    jr nz, StartC2Script

    push af
    ld a, $03
    call PushRomBank
    pop af
    call FallbackC2
    call PopRomBank
    ret

; Select the first operation type bank, resolve value and action-code pointers, then enter the script loop.
StartC2Script:


jr_000_3987:
    ld a, [wItemType]
    ld c, a
    add a
    add c
    ld c, a
    ld b, $00
    ld hl, C2ScriptTypes+2
    add hl, bc
    ld a, [hl-]
    push hl
    call PushRomBank
    pop hl
    ld b, [hl]
    dec hl
    ld c, [hl]
    ld a, [wItemId]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld b, [hl]
    ld a, [wActionCode]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld b, [hl]
    ld a, c
    ld [wScriptPtr], a
    ld a, b
    ld [wScriptPtr+1], a

; Read opcodes through wScriptPtr until $ff; dispatch each opcode, then run completion and restore one bank.
RunBankScript:

Jump_000_39bb:
jr_000_39bb:
    call ReadArg
    cp $ff
    jr nz, C2ActionDispatchOpcode

; End the action directly through mode-dependent UI cleanup, then restore its bank.
EndC2ScriptAction:
    call ClearTextUI
    jp PopRomBank


; Dispatch a nonterminal Case II opcode and continue the script loop.
C2ActionDispatchOpcode:
jr_000_39c8:
    call DispatchC2Op
    jr RunBankScript
; END MODULE action_c2.asm
; BEGIN MODULE c2_types.asm

C2ScriptTypes:
    dw C2Type0Refs ; type 0
    db $07
    dw C2Type1Refs ; type 1
    db $07
    dw C2Type2Refs ; type 2
    db $07
    dw C2Type3Refs ; type 3
    db $07
    dw C2Type4Refs ; type 4
    db $07
    dw C2Type5Refs ; type 5
    db $08
; END MODULE c2_types.asm
; BEGIN MODULE c2_ops.asm

; Dispatch one Case II opcode through the inline pointer table.
DispatchC2Op:
    rst RST_00

C2OpCalls:
    dw ScriptMsg0 ; opcode $00
    dw ScriptMsg1 ; opcode $01
    dw ScriptMsg2 ; opcode $02
    dw BranchIfSet ; opcode $03
    dw BranchIfClear ; opcode $04
    dw CallScript ; opcode $05
    dw ReturnScript ; opcode $06
    dw JumpScript ; opcode $07
    dw BranchFlagSet ; opcode $08
    dw ScriptSetFlag ; opcode $09
    dw ScriptClrFlag ; opcode $0a
    dw ReadStateBit ; opcode $0b; no operand; dispatch A selects state $16
    dw SetStateBit ; opcode $0c; no operand; dispatch A selects state $18
    dw ClearStateBit ; opcode $0d; no operand; dispatch A selects state $1a
    dw ScriptGetState ; opcode $0e
    dw ScriptSetState ; opcode $0f
Jump_000_3a00:
    dw ScriptClrState ; opcode $10
    dw ReadItemArg ; opcode $11
    dw SetItemArg ; opcode $12
    dw ClearItemArg ; opcode $13
    dw ReadItem2Arg ; opcode $14
    dw SetItem2Arg ; opcode $15
    dw ClearItem2Arg ; opcode $16
    dw BranchAttr0 ; opcode $17
    dw SetAttr0 ; opcode $18
    dw ClearAttr0 ; opcode $19
    dw TestAttr1 ; opcode $1a
    dw SetAttr1 ; opcode $1b
    ; Pointer to ClearAttr1; split bytes retain the original interior label.
    db LOW(ClearAttr1) ; opcode $1c
jr_000_3a19:
    db HIGH(ClearAttr1)
    dw BranchAttr2 ; opcode $1d
    ; Pointer to SetAttr2; split bytes retain the original interior label.
    db LOW(SetAttr2) ; opcode $1e
jr_000_3a1d:
    db HIGH(SetAttr2)
    dw ClearAttr2 ; opcode $1f
    ; Pointer to CheckRoomExit; split bytes retain the original interior label.
    db LOW(CheckRoomExit) ; opcode $20; 2 destination bytes on success
Jump_000_3a21:
    db HIGH(CheckRoomExit)
    dw SetSelStateView ; opcode $21
    dw ScriptSetStateDraw ; opcode $22
    dw ClearSelStateView ; opcode $23
    dw ScriptClrStateView ; opcode $24
    dw BranchRoomIs ; opcode $25
    dw AddSelList ; opcode $26
    ; Pointer to KeepSelChange; split bytes retain the original interior label.
    db LOW(KeepSelChange) ; opcode $27
Call_000_3a2f:
    db HIGH(KeepSelChange)
    ; Pointer to ScriptObjVisible; split bytes retain the original interior label.
    db LOW(ScriptObjVisible) ; opcode $28
Jump_000_3a31:
    db HIGH(ScriptObjVisible)
    dw ScriptShowObj ; opcode $29
    dw ScriptHideObj ; opcode $2a
    dw RefreshObjs ; opcode $2b
    dw ScriptMsg3 ; opcode $2c
    dw PickAltTarget ; opcode $2d
    dw ScriptHoldText ; opcode $2e; no operand
    dw ResumeTextUI ; opcode $2f
    ; Pointer to ScriptName0; split bytes retain the original interior label.
    db LOW(ScriptName0) ; opcode $30
jr_000_3a41:
    db HIGH(ScriptName0)
jr_000_3a42:
    dw ScriptName1 ; opcode $31
    dw MatchItemScript ; opcode $32
    dw DropSelList ; opcode $33
    dw DropListArg ; opcode $34
    dw SelectSlot0 ; opcode $35
    dw SelectSlot1 ; opcode $36
    dw ExitActionFx ; opcode $37; no operand; ends the action
    dw RemoveChange ; opcode $38
    dw ScriptEffect ; opcode $39
    dw FinishEffect ; opcode $3a; no operand
    dw PrepRoomMove ; opcode $3b; 2 destination bytes; no exit-state check
    dw DrawC2Panel ; opcode $3c
    dw ScriptDropHead ; opcode $3d
    ; Pointer to ScriptPlayAudio; split bytes retain the original interior label.
    db LOW(ScriptPlayAudio) ; opcode $3e
jr_000_3a5d:
    db HIGH(ScriptPlayAudio)
    dw ScriptDropChange ; opcode $3f
    dw C2CounterCall ; opcode $40
    dw ScriptNoop ; opcode $41
    dw ClearC2Counter ; opcode $42
    dw TestRandomLow2 ; opcode $43
    dw AddQuickArg ; opcode $44
    dw FirstName0 ; opcode $45
    dw BranchPackedIs ; opcode $46
    dw ScriptWaitObjs ; opcode $47
jr_000_3a70:
    dw SlotName0 ; opcode $48
    dw ScriptValue0 ; opcode $49
    dw ScriptValues01 ; opcode $4a
    dw ScriptBuildObjs ; opcode $4b
    dw AddArgList ; opcode $4c
    dw TestSelNameArg ; opcode $4d
    dw DropItemChange ; opcode $4e
    dw MoveRoomFlush ; opcode $4f; 2 destination bytes; skip state save
    dw ScriptSetRoom ; opcode $50
    dw SlotName1 ; opcode $51
    dw UseBulletCall ; opcode $52
jr_000_3a86:
    dw TakeBulletCall ; opcode $53
    dw BranchFlagClr ; opcode $54
    dw BranchRoomNot ; opcode $55
    dw BranchPackedNot ; opcode $56
    dw BlackjackCall ; opcode $57
    dw Trains2To5Call ; opcode $58
    ; Pointer to Trains6To9Call; split bytes retain the interior label.
    db LOW(Trains6To9Call) ; opcode $59
jr_000_3a93:
    db HIGH(Trains6To9Call)
    dw RoomCueCall ; opcode $5a
    dw BranchNoAttr2 ; opcode $5b
    dw TestC2Quarters ; opcode $5c
Jump_000_3a9a:
    dw DecC2Quarter ; opcode $5d
    dw TrainFareCall ; opcode $5e
    dw BranchNoTrainPass ; opcode $5f
    dw LeaveTrain ; opcode $60
    dw ClearTrainLinks ; opcode $61
    dw ShowCarFare ; opcode $62
    dw TrainRoomEffect ; opcode $63
    dw SetTrainPass ; opcode $64
    dw ScriptPutItem ; opcode $65; 1 placement-mode byte
    dw ScriptC2Effect ; opcode $66
    dw SpendCashOne ; opcode $67
    dw SpendCashCost ; opcode $68
    dw BuyChipsCall ; opcode $69
    dw SellChipsCall ; opcode $6a
Call_000_3ab6:
    dw ScriptRet ; opcode $6b
    dw DesertMoveCall ; opcode $6c
    dw C2ShopCall ; opcode $6d
    dw BranchNoAttr0 ; opcode $6e
    dw HideCarFare ; opcode $6f
    dw ScriptAddChange ; opcode $70
    dw CheckCashCall ; opcode $71
    dw UseC2Cell ; opcode $72
    dw ReloadC2Map ; opcode $73
    dw PickListRoom ; opcode $74
    dw MapPulse23Call ; opcode $75
    dw MapStepsCall ; opcode $76
    dw RepeatCue10 ; opcode $77
    dw RefreshItemList ; opcode $78
    dw BranchNoFunds ; opcode $79
    dw BlinkObjTwice ; opcode $7a
    dw C2ChoiceCall ; opcode $7b
    dw CallBankScript ; opcode $7c
    dw JumpBankScript ; opcode $7d
    dw ScriptWait60 ; opcode $7e
    dw ResetItemSlots ; opcode $7f
    dw SaveStateRet ; opcode $80
; END MODULE c2_ops.asm

FixedBankPad:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
jr_000_3af2:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00
Call_000_3b03:
    db $00, $00, $00, $00, $00, $00
jr_000_3b09:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3b13:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3b21:
    db $00, $00, $00, $00
Jump_000_3b25:
    db $00, $00, $00, $00, $00, $00, $00
jr_000_3b2c:
    db $00, $00, $00, $00, $00, $00
Jump_000_3b32:
    db $00
Jump_000_3b33:
    db $00, $00, $00, $00, $00, $00, $00, $00
jr_000_3b3b:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
jr_000_3b4b:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00
Call_000_3b80:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3b9a:
    db $00, $00, $00, $00, $00, $00, $00
Jump_000_3ba1:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00
Call_000_3bb2:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3bbf:
    db $00, $00, $00, $00, $00
Jump_000_3bc4:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3bd2:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3c00:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3c20:
    db $00, $00, $00, $00
Call_000_3c24:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3c60:
    db $00
Jump_000_3c61:
    db $00, $00, $00, $00, $00, $00
Jump_000_3c67:
    db $00, $00, $00, $00
Call_000_3c6b:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3c99:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00
Call_000_3cbc:
    db $00, $00, $00, $00
Call_000_3cc0:
Jump_000_3cc0:
    db $00, $00, $00
Jump_000_3cc3:
    db $00, $00, $00, $00
Jump_000_3cc7:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00
Jump_000_3cda:
    db $00
Jump_000_3cdb:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00
Call_000_3cf1:
Jump_000_3cf1:
    db $00, $00, $00, $00, $00, $00
Jump_000_3cf7:
    db $00, $00, $00, $00, $00
Jump_000_3cfc:
    db $00
Jump_000_3cfd:
    db $00, $00
Jump_000_3cff:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3d18:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00
Call_000_3def:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3dff:
    db $00
Jump_000_3e00:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00
Jump_000_3e37:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00
Call_000_3e6a:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00
Jump_000_3eff:
    db $00, $00, $00, $00
Call_000_3f03:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3f0f:
    db $00, $00, $00, $00, $00
Call_000_3f14:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3f21:
    db $00, $00
Jump_000_3f23:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3f30:
    db $00, $00, $00, $00, $00
Jump_000_3f35:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3f40:
    db $00
Call_000_3f41:
Jump_000_3f41:
    db $00, $00, $00, $00, $00, $00
Jump_000_3f47:
    db $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3f4f:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00
Call_000_3f74:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Jump_000_3fb2:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3fbf:
    db $00
Call_000_3fc0:
    db $00, $00, $00, $00, $00, $00, $00
Jump_000_3fc7:
    db $00, $00, $00, $00
Jump_000_3fcb:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
    db $00, $00, $00, $00
Call_000_3fef:
    db $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00, $00
Call_000_3fff:
Jump_000_3fff:
    db $00

; End of the original fixed bank.
