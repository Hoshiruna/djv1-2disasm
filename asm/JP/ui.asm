; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (Japan).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $001", ROMX[$4000], BANK[$1]

; BEGIN MODULE video_init.asm
; Set double speed, install DMA code, clear VRAM, configure video, then enter the original startup continuation.
InitVideo:
    call SetDoubleSpeed
    xor a
    ldh [rSVBK], a
    call InstallOamDma
    ld hl, $8000
    ld bc, $1800
    call ZeroBytes
    call ClearBgMaps
    xor a
    ldh [rBGP], a
    ldh [rOBP0], a
    ldh [rOBP1], a
    ld a, $00
    ldh [hVideoFlags], a
    ld a, $01
    ldh [rIE], a
    ldh a, [hLcdc]
    ldh [rLCDC], a
    ei
    call InitAudio
    ld hl, wFrameFlags
    set 0, [hl]
    jp MainGame

; If not already double speed, save IE, mask IRQs, prepare KEY1, STOP, then restore IE.
SetDoubleSpeed:


Call_001_4034:
    ldh a, [rKEY1]
    and $80
    ret nz

    ldh a, [rIE]
    ld [wIrqSave], a
    xor a
    ldh [rIE], a
    ld a, $30
    ldh [rP1], a
    ld a, $01
    ldh [rKEY1], a
    stop
    ld a, [wIrqSave]
    ldh [rIE], a
    ret

; Copy the twelve-byte OamDmaCode routine to HRAM $ff80.
InstallOamDma:


Call_001_4051:
    ld c, $80
    ld b, $0c
    ld hl, OamDmaCode

; Copy the next of twelve DMA-routine bytes into HRAM.
InstallOamDmaNextByte:
jr_001_4058:
    ld a, [hl+]
    ldh [c], a
    inc c
    dec b
    jr nz, InstallOamDmaNextByte

    ret
; END MODULE video_init.asm
; BEGIN MODULE video.asm

; Consume graphics, map, and palette requests with WRAM bank 1 selected.
VBlankVideo:
    ldh a, [rSVBK]
    push af
    ld a, $01
    ldh [rSVBK], a
    ld hl, hVideoFlags
    bit 7, [hl]
    call nz, hOamDma
    bit 3, [hl]
    jp z, VideoMapStep

    call TransferGfx
    jp VideoPalStep

; Consume a pending map queue when the graphics-transfer branch was skipped.
VideoMapStep:


Jump_001_4079:
    bit 6, [hl]
    jr z, VideoPalStep

    res 6, [hl]
    ldh a, [hMapQueueLen]
    cp $00
    call nz, FlushMapQueue

; Clear palette request bit 0 before uploading both live sets in WRAM bank 1.
VideoPalStep:

Jump_001_4086:
jr_001_4086:
    bit 0, [hl]
    jr z, VideoFinishFrame

    res 0, [hl]
    call UploadPals

; Update timer, scroll, and frame counters after video requests.
VideoFinishFrame:
jr_001_408f:
    ldh a, [hVideoFlags]
    bit 4, a
    call nz, StartTimer
    ld a, [wScrollX]
    ldh [rSCX], a
    ld a, [wScrollY]
    ldh [rSCY], a
    ld a, [wVBlankCount]
    inc a
    ld [wVBlankCount], a
    ld hl, hFrameTick
    inc [hl]
    pop af
    ldh [rSVBK], a
    ret

; HRAM source: start DMA from $c000, wait, then clear request bit 7 at HL.
OamDmaCode:


    ld a, $c0
    ldh [rDMA], a
    ld a, $28

; Delay until the OAM DMA transfer can finish.
OamDmaWait:
jr_001_40b5:
    dec a
    jr nz, OamDmaWait

    res 7, [hl]
    ret

; Transfer $400 bytes from WRAM bank 2 via CGB general-purpose DMA.
TransferGfx:
Call_001_40bb:
    push hl
    ldh a, [rSVBK]
    push af
    ld a, $02
    ldh [rSVBK], a
    ldh a, [hGfxVramBank]
    and $01
    ldh [rVBK], a
    ldh a, [hGfxSrcHi]
    ldh [rHDMA1], a
    ldh a, [hGfxSrcLo]
    ldh [rHDMA2], a
    ldh a, [hGfxDstHi]
    ldh [rHDMA3], a
    ldh a, [hGfxDstLo]
    ldh [rHDMA4], a
    ld a, $3f
    ldh [rHDMA5], a
    ldh a, [hGfxSrcHi]
    add $04
    ldh [hGfxSrcHi], a
    xor a
    ldh [rVBK], a
    pop af
    ldh [rSVBK], a
    pop hl
    res 3, [hl]
    ret

; Write queued tile/attribute rows or columns to VRAM.
FlushMapQueue:
Call_001_40ed:
    push hl
    ld de, wMapQueue
    ld c, a

; Read high/low destination and length/flags; an unflagged first entry keeps incoming VBK.
MapQueueNextEntry:
jr_001_40f2:
    ld a, [de]
    ld h, a
    inc de
    ld a, [de]
    ld l, a
    inc de
    ld a, [de]
    ld b, a
    inc de
    bit MapQueueAttrBit, b
    jr z, MapQueueCheckColumn

    res MapQueueAttrBit, b
    ld a, $01
    ldh [rVBK], a

; Choose row or column copying from length bit seven.
MapQueueCheckColumn:
jr_001_4105:
    bit MapQueueColumnBit, b
    jr nz, MapQueueBeginColumn

    ld a, c
    sub b
    sub MapQueueEntryHeaderBytes
    ld c, a

; Copy one queued byte to a consecutive VRAM address.
MapQueueWriteRowByte:
jr_001_410e:
    ld a, [de]
    ld [hl+], a
    inc de
    dec b
    jr nz, MapQueueWriteRowByte

; Restore tile VRAM bank and check remaining queue bytes.
MapQueueAfterEntry:
jr_001_4114:
    xor a
    ldh [rVBK], a
    cp c
    jr nz, MapQueueNextEntry

    ldh [hMapQueueLen], a
    pop hl
    ret


; Clear the column flag and subtract this entry from queue length.
MapQueueBeginColumn:
jr_001_411e:
    res MapQueueColumnBit, b
    ld a, c
    sub b
    sub MapQueueEntryHeaderBytes
    ld c, a

; Write a column byte, add $20, then clear address bit 10 for the next byte.
MapQueueWriteColumnByte:
jr_001_4125:
    ld a, [de]
    ld [hl], a
    inc de
    ld a, l
    add $20
    ld l, a
    ld a, h
    adc $00
    and $fb
    ld h, a
    dec b
    jr nz, MapQueueWriteColumnByte

    jr MapQueueAfterEntry
; END MODULE video.asm
; BEGIN MODULE joy.asm

; Read directions/buttons, store held and newly pressed bits, and test the reset chord.
ReadJoy:

    ld a, $20
    ldh [rP1], a
    ldh a, [rP1]
    ldh a, [rP1]
    cpl
    and $0f
    swap a
    ld b, a
    ld a, $10
    ldh [rP1], a
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    ldh a, [rP1]
    cpl
    and $0f
    or b
    ld c, a
    ld a, [wJoyHeld]
    xor c
    and c
    ld [wJoyPress], a
    ld a, c
    ld [wJoyHeld], a
    and $0f
    cp $0f
    jp z, SoftReset

    ld a, $30
    ldh [rP1], a
    ret
; END MODULE joy.asm
; BEGIN MODULE video_pal.asm

; Upload 64 live OBJ bytes, then 64 live BG bytes; staged buffers are not read.
UploadPals:
Call_001_4172:
    call UploadObjPal
    call UploadBgPal
    ret

; Copy wBgPal to the eight CGB background palettes.
UploadBgPal:
Call_001_4179:
    ld hl, wBgPal
    ld d, PaletteSetByteCount
    ld a, $80
    ldh [rBCPS], a
    ld c, $69
    jr UploadPalNextByte

; Copy wObjPal to the eight CGB object palettes.
UploadObjPal:
Call_001_4186:
    ld hl, wObjPal
    ld d, PaletteSetByteCount
    ld a, $80
    ldh [rOCPS], a
    ld c, $6b

; Write the next of sixty-four palette bytes through the selected CGB data port.
UploadPalNextByte:
jr_001_4191:
    ld a, [hl+]
    ldh [c], a
    dec d
    jr nz, UploadPalNextByte

    ret
; END MODULE video_pal.asm
; BEGIN MODULE timer_init.asm

; Consume video request bit 4, initialize timer registers, and switch IE from VBlank to timer.
StartTimer:


Call_001_4197:
    res 4, a
    ldh [hVideoFlags], a
    ld a, $80
    ldh [rTMA], a
    xor a
    ldh [rTAC], a
    ldh [rTIMA], a
    ld a, $04
    ldh [rTAC], a
    ldh a, [rIE]
    or $04
    and $fe
    ldh [rIE], a
    ret
; END MODULE timer_init.asm
; BEGIN MODULE intro.asm

; Run the region-specific boot-screen resource sequence and its shared display helper.
ShowBoot:


    call DisableLcd
    call LoadBootGfx
    ld a, UiMapIdDeveloperLogo
    call DrawBoot
    call DisableLcd
; Fall through to DrawBoot with the copyright map at index zero.
    xor a

; Load map A and object palette 2, fade in, wait $78 ticks, then fade out.
DrawBoot:

Call_001_41c0:
    call ReadUiMap
    ld a, UiPalIdCommonObjects
    call StageUiObjPal
    call RestoreLcd
    call BlankOam
    call FadeFromWhite
    ld a, $78
    call WaitTicks
    call FadeToWhite
    ret

; Load the title resources, wait for A/Start, fade out, and run the original trailing helper.
ShowTitle:


    call LoadTextSet
    call DisableLcd
    call LoadTitleGfx
    ld a, UiMapIdTitle
    call ReadUiMap
    ld a, UiPalIdCommonObjects
    call StageUiObjPal
    call RestoreLcd
    call BlankOam
    call FadeFromWhite
    call WaitStart
    call FadeToWhite
    call StoreTextSet
    ret

; Run the original title helper and poll new A/Start presses; play audio $19 on exit.
WaitStart:


Call_001_4200:
jr_001_4200:
    call NextRandom
    call PollJoy
    ld a, [wJoyPress]
    bit 0, a
    jr nz, TitleConfirmStart

    bit 3, a
    jr nz, TitleConfirmStart

    jr WaitStart

; Play cue $19 after a newly pressed A or Start button.
TitleConfirmStart:
jr_001_4213:
    ld a, $19
    call PlayAudio
    ret
; END MODULE intro.asm
; BEGIN MODULE c1_marks.asm

; Save the HRAM work index, draw Case I room marks, then restore the index.
DrawC1Marks:


Call_001_4219:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    call DoC1Marks
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Read current three-byte room records; queue eligible marks until the first byte is $ff.
DoC1Marks:


Call_001_422f:
    call ReadC1Room

; Read the next room mark, skip flagged records, and draw marks whose hidden result is clear.
C1MarkRecordLoop:

jr_001_4232:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl+]
    cp C1RoomRecordEnd
    ret z

    bit 7, a
    jr nz, C1MarkNextRecord

    call HideC1Mark
    ld a, [wStateResult]
    and $01
    jr nz, C1MarkNextRecord

    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl]
    call C1MarkPos
    ld hl, C1MarkTile
    call QueueTileRect

; Advance the mark record pointer by three bytes and continue scanning.
C1MarkNextRecord:

jr_001_425e:
    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    inc bc
    inc bc
    inc bc
    ld a, c
    ld [wRoomDataPtr], a
    ld a, b
    ld [wRoomDataPtr+1], a
    jr C1MarkRecordLoop

; Test a record condition at HL; result bit 0 means the mark is hidden.
HideC1Mark:

Call_001_4273:
    call ClearResult
    ld a, [hl+]
    bit 7, a
    ret z

; Test the conditional mark ID in A; preserve the original result-bit handling.
C1MarkCond:

Call_001_427a:
    and $7f
    ld [wC1MarkId], a
    ld e, a
    ld d, a
    ld a, $00
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

; Match the conditional mark ID against the first byte of each two-byte test row.
C1MarkTestLoop:

jr_001_428a:
    ld bc, C1MarkTests
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wC1MarkTest], a
    cp e
    jr nz, C1MarkNextTest

    ld d, a
    ldh a, [hChangePos]
    cp $04
    ld a, d
    jr nc, C1MarkCheckSpecialId

    ld a, [wC1MarkTest]
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jp z, SetResult

    jp ClearResult

; Use the matched special mark ID for the flag-$bb visibility check.
C1MarkCheckSpecialId:


jr_001_42b4:
    ld a, e
    call CheckC1CabColorHidden
    ret

; Advance the HRAM test-row offset by two and try the next mark ID.
C1MarkNextTest:


jr_001_42b9:
    ldh a, [hChangePos]
    inc a
    inc a
    ldh [hChangePos], a
    jr C1MarkTestLoop

; Two-byte rows; the current lookup reads only each row's first byte.
C1MarkTests:
    db C1StateRackPassageOpen, $6f
    db C1StateYellowCabView, $bb
    db C1DoorIdBlueCabStanford, $ff
    db C1DoorIdYellowCabStanford, $ff
    db C1DoorIdBlueCabBungalow, $ff
    db C1DoorIdYellowCabBungalow, $ff
    db C1DoorIdBlueCabOfficeBuilding, $ff
    db C1DoorIdYellowCabOfficeBuilding, $ff
    db C1DoorIdBlueCabEstate, $ff
    db C1DoorIdYellowCabEstate, $ff

; Check hidden status for non-Peoria cab entries; clear it for other IDs.
CheckC1CabEntryHidden:
HideC1MarkId:

Call_001_42d5:
    cp C1DoorIdBlueCabStanford
    jr z, CheckC1CabColorHidden

    cp C1DoorIdBlueCabBungalow
    jr z, CheckC1CabColorHidden

    cp C1DoorIdBlueCabOfficeBuilding
    jr z, CheckC1CabColorHidden

    cp C1DoorIdBlueCabEstate
    jr z, CheckC1CabColorHidden

    cp C1DoorIdYellowCabStanford
    jr z, CheckC1CabColorHidden

    cp C1DoorIdYellowCabBungalow
    jr z, CheckC1CabColorHidden

    cp C1DoorIdYellowCabOfficeBuilding
    jr z, CheckC1CabColorHidden

    cp C1DoorIdYellowCabEstate
    jr nz, C1MarkNotHidden

; Hide the entry when its cab color differs from C1CabIsYellow.
CheckC1CabColorHidden:
HideC1MarkBB:

Call_001_42f5:
jr_001_42f5:
    and $08
    jr nz, CheckC1YellowCabHidden

    ld a, C1CabIsYellow
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, C1MarkNotHidden

    call SetResult
    ret

; A yellow cab entry is hidden when C1CabIsYellow is clear.
CheckC1YellowCabHidden:
C1MarkInvertBB:


jr_001_4309:
    ld a, C1CabIsYellow
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C1MarkNotHidden

    call SetResult
    ret

; Clear the hidden-mark result and return.
C1MarkNotHidden:


jr_001_4319:
    call ClearResult
    ret

; Return BC=$98cf plus row*32 and column decoded from A; preserve HL.
C1MarkPos:


Call_001_431d:
    push hl
    push af
    and $07
    swap a
    ld l, a
    ld h, $00
    add hl, hl
    pop af
    swap a
    and $07
    or l
    ld l, a
    ld bc, $98cf
    add hl, bc
    ld c, l
    ld b, h
    pop hl
    ret
; END MODULE c1_marks.asm
INCLUDE "c1_room.asm"
; BEGIN MODULE c1_flags.asm

; Set exactly $23 initial state bits and restore caller scratch at hItemSlot/hItemSlot+1.
InitC1Bits:

Call_001_45ef:
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    ld d, $00
    ld hl, C1StartBits

; Set the next initial state bit and stop after the original $23 entries.
C1InitStateBitLoop:

jr_001_45fd:
    ld a, [hl+]
    push hl
    push de
    call SetStateBit
    pop de
    pop hl
    inc d
    ld a, d
    cp $23
    jr c, C1InitStateBitLoop

    pop hl
    push af
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    ret

C1StartBits:
    db C1StateBarStairsPassable, C1StateRackSewerLadderPassable, C1StateCasinoLiftPassagePassable, C1StateFireEscape3To2Passable, C1StateFireEscape2ToAlleyPassable, C1StateJoeStreetAlleyPassable, C1StateJoeStreetNewsstandPassable, C1StateJoeStreetPoliceFrontPassable, C1StateJoeStreetCarRearPassable, C1StateNewsstandGunShopPassable, C1StateGunShopPeoriaPassable, C1StatePeoriaCabStopsPassable, C1StateConstructionPitEntryPassable, C1DoorIdBlueCabPeoria, C1DoorIdBlueCabStanford, C1DoorIdBlueCabBungalow
    db C1DoorIdBlueCabOfficeBuilding, C1DoorIdBlueCabEstate, C1DoorIdYellowCabPeoria, C1DoorIdYellowCabStanford, C1DoorIdYellowCabBungalow, C1DoorIdYellowCabOfficeBuilding, C1DoorIdYellowCabEstate, C1StateAceOfficeStairsPassable, C1StateDoctorOfficeHallPassable, C1StateEstateApproachPassable, C1StateMansionStairsPassable, C1StateJoeStreetSewerLadderPassable, C1StateJoeAlleySewerLadderPassable, C1StateJoeStreetSewerJunctionPassable, C1StateRackSewerJunctionPassable, C1StateLiftToRackSewerPassable
    db C1StateDeepestSewerTunnelPassable, C1StateMansionFrontDoorOpen, C1DoorIdLiftSewerExit

; Clear presence for initial absent-object IDs until $ff; restore caller scratch.
InitC1Absent:

Call_001_4638:
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    ld hl, C1StartAbsent

; Clear the next initial presence bit until the $ff terminator.
C1InitAbsentLoop:

jr_001_4644:
    ld a, [hl+]
    cp $ff
    jr z, C1InitAbsentRestore

    push hl
    call ClearObjPresent
    pop hl
    jr C1InitAbsentLoop

; Restore the caller's HRAM item-slot index after initial presence setup.
C1InitAbsentRestore:

jr_001_4650:
    pop hl
    push af

jr_001_4652:
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    ret

C1StartAbsent:
    db C1ObjectStartWashroomMirror, C1ObjectWomenWashroomMirror, C1ObjectBarStreetWindow, C1ObjectPenthouseRoundMirror, C1ObjectGuestBedroomMirror, C1ObjectGunShopWindow, C1ObjectDoctorCabinet, C1ObjectAceCabinet, $ff
; END MODULE c1_flags.asm
; BEGIN MODULE scene_res.asm

; Look up the scene BG/object pair and load changed resources.
ReadSceneGfx:
    ld a, [wCaseId]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, CaseGfxRefs
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    ld a, [wSceneId]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ldh [hBgGfx], a
    ld a, [hl]
    ldh [hObjGfx], a
    call LoadSceneGfx
    ret

; Request the scene BG and object ID $7f; retain a valid object cache.
ReadSceneBg:
    ld a, [wCaseId]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, CaseGfxRefs
    add hl, bc
    ld c, [hl]
    inc hl
    ld b, [hl]
    ld a, [wSceneId]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, bc
    ld a, [hl+]
    ldh [hBgGfx], a
    ld a, $7f
    ldh [hObjGfx], a
    call LoadSceneGfx
    ret
CaseGfxRefs:
    dw Case1GfxPairs, Case2GfxPairs
; Per scene: BG ID, object ID. BG also loads ID+1.
Case1GfxPairs:
    db $02, $c1, $02, $c1, $04, $c2, $06, $c2, $08, $00, $08, $00, $08, $00, $08, $00
    db $0a, $c2, $0a, $c2, $0c, $c2, $0c, $c2, $0e, $00, $0e, $00, $10, $c2, $10, $c2
    db $10, $c2, $10, $c2, $12, $ca, $12, $ca, $14, $00, $14, $00, $14, $00, $14, $00
    db $16, $00, $16, $00, $18, $00
jr_001_46de:
    db $18, $00
jr_001_46e0:
    db $1a, $00, $1a, $00, $1a, $00, $1a, $00, $1c, $c1, $1c, $c1, $1c, $c1, $1c, $c1
    db $1e, $00, $1e, $00, $20, $00
jr_001_46f6:
    db $20, $00
jr_001_46f8:
    db $22, $00, $22, $00, $22, $00, $22, $00, $24
jr_001_4701:
    db $00, $24
jr_001_4703:
    db $00, $26, $00, $26, $00, $28, $00
jr_001_470a:
    db $2a, $00, $28, $00
jr_001_470e:
    db $28, $00
jr_001_4710:
    db $28, $00
jr_001_4712:
    db $2a, $00, $2a, $00, $2a, $00, $28, $00
jr_001_471a:
    db $28, $00
jr_001_471c:
    db $28, $00
jr_001_471e:
    db $2a, $00, $2a, $00, $2a, $00, $28, $00
jr_001_4726:
    db $2a, $00, $2c, $c3, $2e, $00, $2e, $00, $30, $00
jr_001_4730:
    db $32, $c3, $34, $c3, $36, $c3, $38, $c9, $38, $c9, $3a, $c3, $3c, $c6, $3e, $00
    db $40, $c3, $42, $00, $44, $00, $46, $00, $48, $00, $4a, $00, $4a, $00, $4c, $ca
    db $4e, $00, $50, $00, $52, $c3, $54, $00, $56, $c3, $56, $c3, $56, $c3, $56, $c3
    db $58, $00, $58, $00, $58, $00, $58, $00, $5a, $00, $5a, $00, $5c, $00, $5c, $00
    db $5c, $00, $5e, $c9, $60
jr_001_4775:
    db $00, $60, $00, $62, $00, $62, $00, $64, $c3, $66, $00, $66
jr_001_4781:
    db $00, $68, $00, $68, $00, $a2, $00, $6a, $00, $6a, $00, $6c, $c6, $6e, $c4, $6e
    db $c4
jr_001_4792:
    db $70, $c5, $70, $c5, $72, $00, $74, $00
jr_001_479a:
    db $76, $00, $78, $00, $7a, $00, $7a, $00, $7c, $c5
jr_001_47a4:
    db $7e, $00, $7e, $00, $7e, $00, $7e, $00, $80, $c5, $80, $c5, $82, $c5, $82, $c5
    db $84, $00, $86, $00, $86, $00, $84, $00, $88, $00, $8a, $00, $8a, $00, $8c, $00
    db $8e, $00, $90, $c7, $92, $00, $94, $00, $96, $00, $98, $00, $9a, $00, $9c, $00
    db $9e, $00, $a0, $00, $90, $c8
; Per scene: BG ID, object ID. BG also loads ID+1.
; The final $43 row duplicates UI card graphics; it has no ordinary scene-map slot.
Case2GfxPairs:
    db $02, $81, $04, $82, $06, $82, $08, $82, $0a, $7f, $0c, $82, $0e, $7f, $10, $82
    db $12, $82, $12, $82, $16, $83, $18, $83, $1a, $7f, $1c, $83, $1e, $89, $1e, $89
    db $1e, $89, $20, $83, $22, $83, $24, $83, $26, $81, $26, $81, $28, $8a, $2a, $7f
    db $2c, $8a, $2a, $7f, $26, $81, $26, $81, $2e, $84, $30, $84, $32, $88, $34, $7f
    db $36, $86, $38, $86, $3a, $7f, $3c, $7f, $3e, $7f, $40, $7f, $42, $7f, $44, $7f
    db $46, $7f, $48, $86, $4a, $7f, $4c, $7f, $4e, $84, $50, $87, $52, $87, $54, $87
    db $56, $7f, $58, $88, $5a, $88, $5c, $7f, $5e, $8b, $60, $88, $62, $7f, $64, $88
    db $66, $88, $68, $85, $6a, $7f, $6c, $7f, $6e, $7f, $70, $7f, $72, $7f, $74, $7f
    db $76, $7f, $78, $7f, $78, $7f, $7a, $7f

; Map the Case I scene ID to a palette ID, then stage both sets.
LoadC1Pal:
Call_001_4862:
    ld a, [wSceneId]
    ld e, a
    ld d, $00
    ld hl, Case1PalIds
    add hl, de
    ld a, [hl]
    ld [wScenePalId], a
    call StagePals
    ret
; One palette ID per Case I scene; shared IDs use shared palette sets.
Case1PalIds:
    db $00, $00, $01, $02, $03, $03, $03, $03, $04, $04, $05, $05, $06, $06, $07, $07
    db $07, $07, $08, $08, $09, $09, $09, $09, $0a, $0a, $0b, $0b, $0c, $0c, $0c, $0c
    db $0d, $0d, $0d, $0d, $0e, $0e, $0f, $0f, $10, $10, $10, $10, $11, $11, $12, $12
    db $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13, $13
    db $14, $15, $15, $16, $17, $18, $19, $1a, $1a, $1b, $1c, $1d, $1e, $1f, $20, $21
    db $22, $23, $23, $24, $25, $26, $27, $28, $29, $29, $2a, $2a, $2b, $2b, $2c, $2c
jr_001_48d4:
    db $2d, $2d, $2e, $2e, $2e, $2f, $30, $30, $31, $31, $32, $33, $33, $34, $34, $35
    db $36, $36, $37, $38, $38, $39, $39, $3a, $3b, $3c, $3d, $3e, $3e, $3f, $40, $40
    db $41, $41
jr_001_48f6:
    db $42, $42, $43, $43, $44, $45, $46, $47, $48, $49, $49, $4a, $4b, $4c, $4d, $4e
    db $4f, $50, $51, $52, $53, $54
jr_001_490c:
    db $55

; Copy 128 staged palette bytes into active sets and request their upload.
ApplyScenePal:
    ld bc, wBgPalNext
    ld hl, wBgPal
    ld d, $80

; Copy the next staged background or object palette byte into the active sets.
ApplyScenePalNextByte:
jr_001_4915:
    ld a, [bc]
    inc bc
    ld [hl+], a
    dec d
    jr nz, ApplyScenePalNextByte

    call WaitVideo
    call RequestPals

jr_001_4921:
    ret
; END MODULE scene_res.asm
; BEGIN MODULE pal_fade.asm

; Select mode 2 and step the live BG palette toward the staged BG palette.
FadeBg:


    push hl
    push bc
    ld a, FadeModeBgToStaged
    jr FadeSetMode

; Fill both live sets white, then select FadeModeAllToStaged with the original XOR.
FadeFromWhite:

Call_001_4928:
    push hl
    push bc
    call FillWhitePals
    xor a
    jr FadeSetMode

; Select mode 1 and raise both live palette sets toward white.
FadeToWhite:

Call_001_4930:
    push hl
    push bc
    ld a, FadeModeAllToWhite

; Store the selected palette transition mode.
FadeSetMode:
jr_001_4934:
    ld [wFadeMode], a

; Run a fade step until the selected palette target is reached.
FadeStepLoop:
jr_001_4937:
    call StepFade
    jr nz, FadeWaitFourFrames

    pop bc
    pop hl
    ret


; Wait four frames after every changing step, including the last one before equality.
FadeWaitFourFrames:
jr_001_493f:
    ld c, FadeStepDelayFrames

; Wait for the next frame of the fade delay.
FadeWaitFrame:
jr_001_4941:
    call WaitFrame
    dec c
    jr nz, FadeWaitFrame

    jr FadeStepLoop

; Dispatch the current fade mode through the inline three-pointer table.
StepFade:

Call_001_4949:
    ld a, [wFadeMode]
    rst RST_00

FadeCalls:
    dw StepAllFade, StepWhiteFade, StepBgFade

; Stop when both palette sets are white; otherwise lighten both and request upload.
StepWhiteFade:
    call PalsAreWhite
    jr nz, StepWhiteFadeLighten

    ret


; Lighten both live palette sets and request an upload.
StepWhiteFadeLighten:
jr_001_4959:
    push hl
    push bc
    push de
    ld hl, wBgPal
    call LightPal
    ld hl, wObjPal
    call LightPal
    call RequestPals
    pop de
    pop bc
    pop hl
    or $ff
    ret

; Raise each component of 32 colors toward 31 by at most four.
LightPal:


Call_001_4971:
    ld d, PaletteSetColorCount

; Lighten each component of the next live palette color.
LightPalNextColor:
jr_001_4973:
    ld a, [hl+]
    ld c, a
    ld a, [hl-]
    ld b, a
    call UnpackColor
    ld a, [wPalR]
    call LightColor
    ld [wPalR], a
    ld a, [wPalG]
    call LightColor
    ld [wPalG], a
    ld a, [wPalB]
    call LightColor
    ld [wPalB], a
    call PackColor
    ld a, c
    ld [hl+], a
    ld a, b
    ld [hl+], a
    dec d
    jr nz, LightPalNextColor

    ret

; Stop when BG matches the staged set; otherwise step BG components toward their targets.
StepBgFade:


    call BgPalMatches
    jr nz, StepBgFadeUpdate

    ret


; Move the live BG palette toward its staged target.
StepBgFadeUpdate:
jr_001_49a6:
    push hl
    push bc
    push de
    ld hl, wBgPal
    ld de, wBgPalNext
    call StepBgPal
    call RequestPals
    pop de
    pop bc
    pop hl
    or $ff
    ret

; Move 32 current colors toward the target colors in DE using StepColor.
StepBgPal:


Call_001_49bb:
    ld b, PaletteSetColorCount

; Move the next BG color toward its target components.
StepBgPalNextColor:
jr_001_49bd:
    push bc
    ld a, [hl+]
    ld c, a
    ld a, [hl-]
    ld b, a
    call UnpackColor
    ld a, [de]
    ld c, a
    inc de
    ld a, [de]
    ld b, a
    inc de
    push de
    call UnpackGoal
    ld a, [wGoalR]
    ld c, a
    ld a, [wPalR]
    call StepColor
    ld [wPalR], a
    ld a, [wGoalG]
    ld c, a
    ld a, [wPalG]
    call StepColor
    ld [wPalG], a
    ld a, [wGoalB]
    ld c, a
    ld a, [wPalB]
    call StepColor
    ld [wPalB], a
    call PackColor
    ld a, c
    ld [hl+], a
    ld a, b
    ld [hl+], a
    pop de
    pop bc
    dec b
    jr nz, StepBgPalNextColor

    ret

; Stop when both sets match; otherwise apply the original downward component step to both.
StepAllFade:


    call PalsMatch
    jr nz, StepAllFadeUpdate

    ret


; Darken both live palette sets toward staged targets.
StepAllFadeUpdate:
jr_001_4a09:
    push hl
    push bc
    push de
    ld hl, wBgPal
    ld de, wBgPalNext
    call DarkPal
    ld hl, wObjPal
    ld de, wObjPalNext
    call DarkPal
    call RequestPals
    pop de
    pop bc
    pop hl
    or $ff
    ret

; Apply DarkColor to all components of 32 colors toward targets in DE.
DarkPal:


Call_001_4a27:
    ld b, PaletteSetColorCount

; Apply the downward step to the next palette color.
DarkPalNextColor:
jr_001_4a29:
    push bc
    ld a, [hl+]
    ld c, a
    ld a, [hl-]
    ld b, a
    call UnpackColor
    ld a, [de]
    ld c, a
    inc de
    ld a, [de]
    ld b, a
    inc de
    push de
    call UnpackGoal
    ld a, [wGoalR]
    ld c, a
    ld a, [wPalR]
    call DarkColor
    ld [wPalR], a
    ld a, [wGoalG]
    ld c, a
    ld a, [wPalG]
    call DarkColor
    ld [wPalG], a
    ld a, [wGoalB]
    ld c, a
    ld a, [wPalB]
    call DarkColor
    ld [wPalB], a
    call PackColor
    ld a, c
    ld [hl+], a
    ld a, b
    ld [hl+], a
    pop de
    pop bc
    dec b
    jr nz, DarkPalNextColor

    ret
; END MODULE pal_fade.asm
; BEGIN MODULE pal_check.asm

; Compare all 64 live BG/object RGB555 colors with $7fff; return the original comparison flags.
PalsAreWhite:


Call_001_4a6f:
    push de
    push hl
    ld hl, wBgPal
    ld d, PalettePairColorCount

; Compare the next live palette color with RGB555 white.
PalsAreWhiteNextColor:
jr_001_4a76:
    ld a, [hl+]
    cp $ff
    jr nz, PalsAreWhiteDone

    ld a, [hl+]
    cp $7f
    jr nz, PalsAreWhiteDone

    dec d
    jr nz, PalsAreWhiteNextColor

; Return after a mismatch or after all 64 colors match.
PalsAreWhiteDone:
jr_001_4a83:
    pop hl
    pop de
    ret

; Compare 64 live BG palette bytes with the staged BG bytes; preserve BC/DE/HL.
BgPalMatches:


Call_001_4a86:
    push de
    push bc
    push hl
    ld hl, wBgPal
    ld bc, wBgPalNext
    ld d, PaletteSetByteCount
    jr ComparePalsNextByte

; Compare all 128 live BG/object palette bytes with their staged bytes.
PalsMatch:

Call_001_4a93:
    push de
    push bc
    push hl
    ld hl, wBgPal
    ld bc, wBgPalNext
    ld d, PalettePairByteCount

; Compare the next live and staged palette bytes.
ComparePalsNextByte:
jr_001_4a9e:
    ld a, [bc]
    inc bc
    ld e, a
    ld a, [hl+]
    cp e
    jr nz, ComparePalsDone

    dec d
    jr nz, ComparePalsNextByte

; Return after a mismatch or after the requested byte count.
ComparePalsDone:
jr_001_4aa8:
    pop hl
    pop bc
    pop de
    ret

; Fill all 64 live BG/object colors with $7fff; preserve BC/DE/HL without requesting upload.
FillWhitePals:


Call_001_4aac:
    push de
    push hl
    push bc
    ld hl, wBgPal
    ld d, PalettePairColorCount
    ld bc, Rgb555White
    xor a

; Store white into the next live palette color.
FillWhitePalsNextColor:
jr_001_4ab8:
    ld a, c
    ld [hl+], a
    ld a, b
    ld [hl+], a
    dec d
    jr nz, FillWhitePalsNextColor

    pop bc
    pop hl
    pop de
    ret
; END MODULE pal_check.asm
; BEGIN MODULE pal_color.asm

; Move A up or down toward C by at most four, stopping when equal.
StepColor:


Call_001_4ac3:
    cp c
    ret z

    jr c, StepColorIncrease

    jr DarkColor

; Set C to 31 and enter the original four-increment path.
LightColor:

Call_001_4ac9:
    ld c, Rgb555ComponentMax

; Increase a color component toward its target by up to four.
StepColorIncrease:
jr_001_4acb:
    cp c
    ret z

    inc a
    cp c
    ret z

    inc a
    cp c
    ret z

    inc a
    cp c
    ret z

    inc a
    ret

; Decrement A up to four times, stopping when it equals C.
DarkColor:


Call_001_4ad8:
jr_001_4ad8:
    cp c
    ret z

    dec a
    cp c
    ret z

    dec a
    cp c
    ret z

    dec a
    cp c
    ret z

    dec a
    ret

; Split BC RGB555 into current R/G/B scratch; BC ends shifted right by ten.
UnpackColor:


Call_001_4ae5:
    ld a, c
    and Rgb555ComponentMax
    ld [wPalR], a
    call ColorShr5
    ld a, c
    and Rgb555ComponentMax
    ld [wPalG], a
    call ColorShr5
    ld a, c
    and Rgb555ComponentMax
    ld [wPalB], a
    ret

; Pack current R/G/B scratch into BC with the original OR operations.
PackColor:


Call_001_4afe:
    ld b, $00
    ld a, [wPalB]
    ld c, a
    call ColorShl5
    ld a, [wPalG]
    or c
    ld c, a
    call ColorShl5
    ld a, [wPalR]
    or c
    ld c, a
    ret

; Split BC RGB555 into target R/G/B scratch; BC ends shifted right by ten.
UnpackGoal:


Call_001_4b15:
    ld a, c
    and Rgb555ComponentMax
    ld [wGoalR], a
    call ColorShr5
    ld a, c
    and Rgb555ComponentMax
    ld [wGoalG], a
    call ColorShr5
    ld a, c
    and Rgb555ComponentMax
    ld [wGoalB], a
    ret

; Pack target R/G/B scratch into BC with the original OR operations.
PackGoal:


    ld b, $00
    ld a, [wGoalB]
    ld c, a
    call ColorShl5
    ld a, [wGoalG]
    or c
    ld c, a
    call ColorShl5
    ld a, [wGoalR]
    or c
    ld c, a
    ret

; Shift BC right by five bits, using SRL B and RR C.
ColorShr5:


Call_001_4b45:
    srl b
    rr c
    srl b
    rr c
    srl b
    rr c
    srl b
    rr c
    srl b
    rr c
    ret

; Shift BC left by five bits, using SLA C and RL B.
ColorShl5:


Call_001_4b5a:
    sla c
    rl b
    sla c
    rl b
    sla c
    rl b
    sla c
    rl b
    sla c
    rl b
    ret
; END MODULE pal_color.asm
; BEGIN MODULE room_panel.asm

; Queue a 5-by-5 fill of tile $70 at map address $98cf.
FillRoomPanel:


    ld bc, $98cf
    ld hl, RoomPanelFill
    call QueueFillRect
    ret

RoomPanelFill:
    db $05, $05, $70
; END MODULE room_panel.asm
INCLUDE "list_layout.asm"
INCLUDE "scene_mask.asm"
; BEGIN MODULE c1_target.asm

; Preserve the room-record index low byte around the Case I cursor hit test.
C1PickTarget:
    ldh a, [hRoomHitPos]

jr_001_55a6:
    push af
    call C1FindTarget
    pop af
    ldh [hRoomHitPos], a
    ret

; Pack the cursor cell from X minus $78 and Y minus $30, then scan Case I room triples.
C1FindTarget:


Call_001_55ae:
    call ReadC1Room
    ld a, [wCursorY]
    sub $30
    srl a
    srl a
    srl a
    ld [wRoomHitCell], a
    ld a, [wCursorX]
    sub $78
    add a
    and $f0
    push af
    ld a, [wRoomHitCell]
    ld b, a
    pop af
    or b
    ld [wRoomHitCell], a
    ld d, a
    ld a, $00
    ldh [hRoomHitPos], a
    ld a, $00
    ldh [hRoomHitPos+1], a
    ld a, d

; Skip hidden marks and nonmatching cells; resolve a marked ID, store type five in the selected slot, and initialize its action.
C1ScanTarget:

Jump_001_55db:
    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    ldh a, [hRoomHitPos]
    ld l, a
    ldh a, [hRoomHitPos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp C1RoomRecordEnd
    ret z

    inc hl
    ld a, [hl]
    and $7f
    call CheckC1CabEntryHidden
    ld a, [wStateResult]
    and $01
    jr nz, C1NextTarget

    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    ldh a, [hRoomHitPos]
    ld l, a
    ldh a, [hRoomHitPos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld c, a
    ld a, [wRoomHitCell]
    ld b, a
    ld a, c
    cp b
    jr nz, C1NextTarget

    ld d, a
    ldh a, [hRoomHitPos]
    inc a
    ldh [hRoomHitPos], a
    ld a, d
    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    ldh a, [hRoomHitPos]
    ld l, a
    ldh a, [hRoomHitPos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    bit 7, a
    jr z, C1StoreMarkTarget

    call C1MarkCond
    ld a, [wStateResult]
    and $01
    ret nz

    ld a, [wRoomHitId]

; Store the resolved mark ID as a type-five target in the selected slot and initialize its action.
C1StoreMarkTarget:

jr_001_563c:
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ld a, $05
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemType
    add hl, bc
    ld [hl], a
    call InitAction
    ret

; Advance the room-record index low byte by three and continue scanning.
C1NextTarget:


jr_001_565c:
    ldh a, [hRoomHitPos]
    inc a
    inc a
    inc a
    ldh [hRoomHitPos], a
    jp C1ScanTarget
; END MODULE c1_target.asm
; BEGIN MODULE item_prep.asm

; Prepare the first-slot class, selected-slot name, attributes and six-byte list in the original order.
PrepItem:


Call_001_5666:
    call PickOpClass
    call PickItemName
    call ReadOpAttr
    call ReadOpList
    ret

; Map the first operation type/value through Case II triples; other cases or unmatched entries use the first type.
PickOpClass:


Call_001_5673:
    ld a, [wCaseId]
    cp $00
    jr z, PickOpClassDefault

    ld a, [wItemType]
    ld d, a
    ld a, [wItemId]
    ld e, a
    ld hl, C2OpClasses

; Compare the next Case II type and value triple.
PickOpClassNextTriple:
jr_001_5685:
    ld a, [hl+]
    cp $ff
    jr z, PickOpClassDefault

    cp d
    jr nz, PickOpClassSkipType

    ld a, [hl+]
    cp e
    jr nz, PickOpClassSkipResult

    ld a, [hl]
    ld [wOpClass], a
    ret


; Skip the value byte after an unmatched operation type.
PickOpClassSkipType:
jr_001_5696:
    inc hl

; Skip the class byte and continue the triple scan.
PickOpClassSkipResult:
jr_001_5697:
    inc hl
    jr PickOpClassNextTriple

; Use the first item type when no Case II triple matches.
PickOpClassDefault:
jr_001_569a:
    ld a, [wItemType]
    ld [wOpClass], a
    ret

; Clear the selected attribute byte, then dispatch by its operation type.
ReadOpAttr:


Call_001_56a1:
    xor a
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    rst RST_00

OpAttrReads:
    dw SkipOpAttr
    dw ReadOpProp1
    dw ReadOpGroup
    dw ReadOpBits
    dw ReadOpProp4
    dw ReadOpState
    dw SkipOpAttr

; Copy property 1 at the selected operation value into its attribute byte.
ReadOpProp1:
    ld d, a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    ld bc, wProp1
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a

; Shared return for attribute types 0 and 6, also used by the attribute write table.
SkipOpAttr:
    ret

; Case II reads group value*8 in HL without byte wrap; Case I leaves the cleared attribute.
ReadOpGroup:


    ld a, [wCaseId]
    cp $00
    ret z

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    inc hl
    ld e, l
    ld d, h
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    ld bc, wGroupData
    add hl, bc
    ld a, [hl]
    ld [de], a
    ret

; Read item maps into attribute bits 0/1; only the first read inherits hChangePos+1.
ReadOpBits:


    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    push af
    srl a
    srl a
    srl a
    ld [wOpByte], a
    ldh [hChangePos], a
    pop af
    and $07
    ld [wSceneVariant], a
    ld bc, wItemFlags
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [wSceneVariant]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    push af
    ld bc, BitMasks
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    and b
    jr z, ReadOpBitsState

    ld a, OpAttrBit0Mask
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a

; Check the selected state bitmap after the item flag bitmap.
ReadOpBitsState:
jr_001_5767:
    ld d, a
    ld a, [wOpByte]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    ld bc, wItemState
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [wSceneVariant]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    push af
    ld bc, BitMasks
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    and b
    jr nz, ReadOpBitsSetState

    ret


; Set operation attribute bit one for the selected item state.
ReadOpBitsSetState:
jr_001_5798:
    ld a, OpAttrBit1Mask
    push af
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    or b
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a
    ret

; Copy property 4 at the selected operation value into its attribute byte.
ReadOpProp4:


    ld d, a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    ld bc, wProp4
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a
    ret

; Set attribute value 4 when the selected state bit is set; the bitmap lookup keeps the HRAM index high byte.
ReadOpState:


    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    push af
    srl a
    srl a
    srl a
    ldh [hChangePos], a
    pop af
    and $07
    ld [wSceneVariant], a
    ld bc, wStateBits
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [wSceneVariant]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    push af
    ld bc, BitMasks
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    and b
    jr nz, ReadOpStateSetAttr

    ret


; Set operation attribute value four when the state bit is set.
ReadOpStateSetAttr:
jr_001_5823:
    ld a, OpAttrBit2Mask
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpAttr
    add hl, bc
    ld [hl], a
    ret
; END MODULE item_prep.asm
; BEGIN MODULE item_write.asm

; Write attributes from the alternate slot, then slot zero; leave the slot offset at zero.
WriteOpSlots:


Call_001_5833:
    ld d, a
    ld a, OpSlotAlternate
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    call WriteOpAttr
    ld d, a
    ld a, OpSlotPrimary
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    call WriteOpAttr
    ret

; Skip a $ff operation type; otherwise dispatch the selected slot through the attribute write table.
WriteOpAttr:


Call_001_584e:
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $ff
    ret z

    rst RST_00

OpAttrWrites:
    dw SkipOpAttr
    dw WriteOpProp1
    dw WriteOpGroup
    dw WriteOpBits
    dw WriteOpProp4
    dw WriteOpState
    dw SkipOpAttr

; Copy the selected attribute byte to property 1 at its operation value.
WriteOpProp1:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wProp1
    add hl, bc
    ld [hl], a
    ret

; Copy the selected attribute byte to property 4 at its operation value.
WriteOpProp4:


    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ldh [hChangePos], a
    xor a
    ldh [hChangePos+1], a
    ld a, d
    ld b, a
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    ld a, b
    ld bc, wProp4
    add hl, bc
    ld [hl], a
    ret

; For a nonzero case, write the group header using value*8 in HL without byte wrap.
WriteOpGroup:


    ld a, [wCaseId]
    cp $00
    ret z

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    inc hl
    ld e, l
    ld d, h
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    ld bc, wGroupData
    add hl, bc
    ld a, [de]
    ld [hl], a
    ret

; Write attribute bit 0 to the first item bitmap, then bit 1 to the second bitmap.
; Each bitmap helper restores both HRAM indices; ID and bitmap-pointer scratch remain.
; Type-three writes use wItemId independently of the current packed list byte.
WriteOpBits:


    call WriteOpFlag1
    call WriteOpFlag2
    ret

; Set or clear the first item bitmap entry according to attribute bit 0.
WriteOpFlag1:


Call_001_58e9:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and $01
    jr nz, WriteOpSetItemFlag

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearItemFlag
    ret


; Set the selected item flag when operation attribute bit zero is set.
WriteOpSetItemFlag:
jr_001_5907:
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call SetItemFlag
    ret

; Set or clear the second item bitmap entry according to attribute bit 1.
WriteOpFlag2:


Call_001_5916:
    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    srl a
    and $01
    jr nz, WriteOpSetItemState

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearItemState
    ret


; Set the selected item-state bit when operation attribute bit one is set.
WriteOpSetItemState:
jr_001_5936:
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call SetItemState
    ret

; Set or clear the state bitmap entry according to attribute bit 2.
WriteOpState:


    ld bc, wOpAttr
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    srl a
    srl a
    and $01
    jr nz, WriteOpSetRoomState

    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ClearStateBit
    ret


; Set the selected room-state bit when operation attribute bit two is set.
WriteOpSetRoomState:
jr_001_5967:
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call SetStateBit
    ret
; END MODULE item_write.asm
; BEGIN MODULE item_list.asm

; Prepare the selected type/value list, then copy all six scratch bytes into the operation slot.
; This filtered slot snapshot is copied by KeepSelChange without another content-table read.
ReadOpList:


Call_001_5976:
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wChangeType], a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wChangeValue], a
    call PrepChangeList
    ld a, [wListScratch]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList
    add hl, bc
    ld [hl], a
    ld a, [wListScratch+1]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList+1
    add hl, bc
    ld [hl], a
    ld a, [wListScratch+2]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList+2
    add hl, bc
    ld [hl], a
    ld a, [wListScratch+3]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList+3
    add hl, bc
    ld [hl], a
    ld a, [wListScratch+4]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList+4
    add hl, bc
    ld [hl], a
    ld a, [wListScratch+5]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wOpList+5
    add hl, bc
    ld [hl], a
    ret

; Case II type, target ID, operation-class triples; $ff ends the table.
C2OpClasses:
    db $00, C2TargetBathColdTap, $01
    db $00, C2TargetBathHotTap, $01
    db $00, C2TargetBedroomCurtain, $01
    db $00, C2TargetTrainShade, $01
    db $00, C2TargetChicagoNewsstand, $01
    db $00, C2TargetChicagoNewsDog, $06
    db $00, C2TargetAdisonScratchedMailbox, $01
    db $00, C2TargetAdisonDentedMailbox, $01
    db $00, C2TargetAdisonCurtains, $01
    db $00, C2TargetJoeBarCounter, $01
    db $00, C2TargetJoeRearNailedBoards, $06
    db $00, C2TargetJoeWineSpigot, $01
    db $00, C2TargetJoeBoardedWindow, $06
    db $00, C2TargetJoeOfficeShade, $01
    db $00, C2TargetMorgueCounter, $01
    db $00, C2TargetMorgueGate, $01
    db $00, C2TargetCleanersCounter, $01
    db $00, C2TargetCleanersOfficeDrape, $01
    db $00, C2TargetVentiniThinBlinds, $01
    db $00, C2TargetVentiniWhiteBlinds, $01
    db $00, C2TargetMaloneSilkCurtain, $01
    db $00, C2TargetMorgueDrawer1, $01
    db $00, C2TargetMorgueDrawer2, $01
    db $01, C2ContainerSugarWardrobe, $06
    db $03, C2ItemTimetable, $04
    db $03, C2ItemLiftButton, $06
    db $03, C2ItemRailwayPamphlet, $04
    db $03, C2Bottle, $06
    db $03, C2Knife, $04
    db $03, C2SiegelDiary, $04
    db $03, C2ItemBankSlips, $04
    db $03, C2Ledger, $04
    db $03, C2Paperweight, $06
    db $03, C2DeskMat, $04
    db $03, C2Banana, $04
    db $03, C2ItemRecord2, $04
    db $04, C2ItemFlashlight, $03
    db $05, C2TargetCasinoFrontDoor, $06
    db $05, C2TargetCleanersEntrance, $06
    db $05, C2TargetVegasStationEntrance, $06
    db $05, C2TargetChicagoStationEntrance, $06
    db $05, C2TargetChicagoStationCab, $06
    db $05, C2TargetAdisonCab, $06
    db $05, C2TargetCottageCab, $06
    db $05, C2TargetJoeFrontCab, $06
    db $05, C2TargetMorgueCab, $06
    db $05, C2TargetAdisonBuildingEntrance, $06
    db $05, C2TargetJoeBarFrontDoor, $06
    db $05, C2TargetPoliceStationDoor, $06
    db $05, C2TargetMorgueEntranceDoor, $06
    db $ff
; END MODULE item_list.asm
; BEGIN MODULE input_apply.asm

; Mode zero applies cursor coordinates; other modes dispatch in slot zero and restore the original slot on return.
HandleInput:
    ld a, [wInputMode]
    cp InputModeCursor
    jr nz, HandleInputDispatch

; Copy candidate coordinates to the current cursor without changing the operation slot.
ApplyCursor:

Call_001_5a94:
    ld a, [wInputX]
    ld [wCursorX], a
    ld a, [wInputY]
    ld [wCursorY], a
    ret


; Save the current operation slot and dispatch input in the primary slot.
HandleInputDispatch:
jr_001_5aa1:
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    ld d, a
    ld a, OpSlotPrimary
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    call DispatchInput
    ld a, [wSelAction]
    cp $ff
    jr z, HandleInputRestoreSlot

    ld a, [wItemType]
    cp $ff
    jr z, HandleInputRestoreSlot

    call PrepItem
    ld a, [wCaseId]
    cp $00
    jr nz, HandleInputCase2Action

    call RunC1Action
    jr HandleInputActionDone

; Run the Case II action for the prepared primary target.
HandleInputCase2Action:
jr_001_5ad4:
    call RunC2Action

; Clear target marks, write operation slots, and process case-specific events.
HandleInputActionDone:
jr_001_5ad7:
    ld a, [wSelRow]
    ld [wListMarkRow], a
    call ClearListMark
    ld a, [wSelRow+OpSlotAlternate]
    ld [wListMarkRow], a
    call ClearListMark
    call ClearTargetMark
    call WriteOpSlots
    ld a, [wCaseId]
    cp $00
    jr z, HandleInputClearSlots

    call C2EventsCall

; Clear both operation slots and check whether the selected action must reset.
HandleInputClearSlots:
jr_001_5af9:
    call ClearSelect
    call ClearAltSlot
    ld a, AutoActionResetPending
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, HandleInputRestoreSlot

    ld a, $ff
    ld [wSelAction], a
    ld a, AutoActionResetPending
    call ClearObjFlag

; Restore the saved operation-slot offset before returning.
HandleInputRestoreSlot:
jr_001_5b15:
    pop hl
    push af
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    ret

; Set result bit 2 and dispatch in the alternate slot; only the completed target path resets the slot and clears that bit here.
HandleAltInput:


    ld a, [wStateResult]
    or $04
    ld [wStateResult], a
    ld a, [wInputMode]
    cp InputModeCursor
    jr nz, HandleAltInputDispatch

    call ApplyCursor
    ret


; Dispatch input in the alternate slot and run a completed alternate target.
HandleAltInputDispatch:
jr_001_5b32:
    ld d, a
    ld a, OpSlotAlternate
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    call DispatchInput
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    cp $ff
    jr z, HandleAltInputReturn

    call PrepItem
    call RunAltAction
    call WaitFrame
    ld a, [wSelRow+OpSlotAlternate]
    ld [wListMarkRow], a
    call ClearListMark
    call ClearTargetMark
    ld d, a
    ld a, OpSlotPrimary
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    ld a, [wStateResult]
    and $fb
    ld [wStateResult], a

; Return after checking the alternate target, preserving the incomplete-selection path.
HandleAltInputReturn:
jr_001_5b75:
    ret

; Draw CursorOff09 at destination 9, submit its map update and wait one frame.
ClearTargetMark:


Call_001_5b76:
    ld a, [CursorDst+18]
    ld c, a
    ld a, [CursorDst+19]
    ld b, a
    ld hl, CursorOff09
    call QueueTileRect
    call SubmitMapQueue
    call WaitFrame
    ret
; END MODULE input_apply.asm
; BEGIN MODULE select_state.asm

; Save the current coordinate bytes, then dispatch by the five-entry input-mode table.
DispatchInput:


Call_001_5b8b:
    ld a, [wCursorX]
    ld [wInputX], a
    ld a, [wCursorY]
    ld [wInputY], a
    ld a, [wInputMode]
    rst RST_00

InputModes:
    dw InputMode0Return ; InputModeCursor
    dw SelectInput ; InputModeConfirm
    dw CancelSelect ; InputModeCancel
    dw InputMode3Return
    dw InputMode4Return

; Cancel the alternate slot when its offset is $10; otherwise reset selection and clear the previous cursor.
CancelSelect:
    ldh a, [hItemSlot]
    cp OpSlotAlternate
    jr nz, CancelSelectPrimary

    ld a, [wSelRow]
    ld [wListMarkRow], a
    call ClearListMark
    call ClearAltSlot
    ld a, [wStateResult]
    and $fb
    ld [wStateResult], a
    ld a, [wCaseId]
    cp $00
    jr nz, CancelSelectCase2Flag

    ld a, C1AltTargetCancelled
    jr CancelSelectRestoreList

; Choose the Case II cancellation flag for the alternate slot.
CancelSelectCase2Flag:
jr_001_5bca:
    ld a, C2AltTargetCancelled

; Set the selected cancellation flag and restore the previous list selection.
CancelSelectRestoreList:
jr_001_5bcc:
    call SetObjFlag
    ld a, [wListPrev]
    ld [wListSel], a
    ret


; Reset the primary selection and clear its list cursor.
CancelSelectPrimary:
jr_001_5bd6:
    call ResetSelect
    call ClearListCursor
    ld a, $ff
    ld [wListSel], a
    ret

; Clear the selected action, then fall through to ClearSelect.
ResetSelect:


Call_001_5be2:
    ld a, $ff
    ld [wSelAction], a

; Fill the first 16-byte operation slot and wOpClass/wActionCode with $ff; leave the action unchanged.
ClearSelect:

Call_001_5be7:
    ld a, $ff
    ld [wOpClass], a
    ld [wActionCode], a
    ld hl, wItemType
    ld d, OpSlotSize

; Fill the sixteen-byte primary operation slot with $ff.
ClearSelectSlotLoop:
jr_001_5bf4:
    ld [hl+], a
    dec d
    jr nz, ClearSelectSlotLoop

    ret

; Fill the alternate 16-byte operation slot at wAltSlot with $ff.
ClearAltSlot:


Call_001_5bf9:
    ld hl, wAltSlot
    ld a, $ff
    ld d, OpSlotSize

; Fill the sixteen-byte alternate operation slot with $ff.
ClearAltSlotLoop:
jr_001_5c00:
    ld [hl+], a
    dec d
    jr nz, ClearAltSlotLoop

    ret


; Input mode 3 returns here.
InputMode3Return:
    ret


; Input mode 4 returns here.
InputMode4Return:
    ret


; Input mode 0 returns here.
InputMode0Return:
    ret
; END MODULE select_state.asm
; BEGIN MODULE list_input.asm

; Classify the input selection, update the cursor when allowed, then dispatch by selection kind.
SelectInput:


    ld hl, wInputSel
    ld a, [hl]
    ld hl, InputKinds
    ld c, a
    ld b, $00
    add hl, bc
    ld a, [hl]
    ld hl, wInputKind
    ld [hl], a
    cp InputKindCount
    ret nc

    ld a, [wInputSel]
    cp InputSelRoomFineStart
    jr z, SelectInputDispatch

    cp InputSelRoomFine
    jr z, SelectInputDispatch

    ld [wListSel], a
    cp InputSelAux
    jr z, SelectInputCheckAction

    cp InputSelSelf
    jr nc, SelectInputDispatch

    ld hl, wStateResult
    ld a, [hl]
    and $04
    jr nz, SelectInputDispatch

; Move the cursor while preserving the operation-slot offset.
SelectInputMoveCursor:
jr_001_5c39:
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    call MoveListCursor
    pop hl
    push af
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    jr SelectInputDispatch

; Allow selection ten to move the cursor only when no action is selected.
SelectInputCheckAction:
jr_001_5c50:
    ld a, [wSelAction]
    cp $ff
    jr z, SelectInputMoveCursor

; Dispatch the classified input kind.
SelectInputDispatch:
jr_001_5c57:
    ld a, [wInputKind]
    rst RST_00

; Kinds zero, one and two select a room target, an action, or a list row.
InputHandlers:
    dw BuildRoomItem
    dw PickAction
    dw SelectListRow

InputKinds:
; $00-$0c: action, navigation and auxiliary selectors.
    db InputKindAction, InputKindAction, InputKindAction, InputKindAction
    db InputKindAction, InputKindAction, InputKindAction, InputKindAction
    db InputKindAction, InputKindAction, InputKindAction, InputKindAction
    db InputKindAction
; $0d-$14: declared list-row selectors.
    db InputKindListRow, InputKindListRow, InputKindListRow, InputKindListRow
    db InputKindListRow, InputKindListRow, InputKindListRow, InputKindListRow
; $15-$16: room-target selectors.
    db InputKindRoom, InputKindRoom
; $17-$17: command selector.
    db InputKindAction
; $18-$19: ignored selectors.
    db InputKindIgnored, InputKindIgnored

; For selections below 9, save the action unless result bit 2 is set; dispatch other selections by table.
PickAction:
    ld a, [wListSel]
    cp InputSelSelf
    jr nc, PickActionTargetDispatch

    ld hl, wStateResult
    ld a, [hl]
    and $04
    jr z, PickActionStore

    ret


; Store the selected action after checking result bit two.
PickActionStore:
jr_001_5c8b:
    ld a, [wListSel]
    ld [wSelAction], a
    ret


; Dispatch selections nine and above through the target table.
PickActionTargetDispatch:
jr_001_5c92:
    sub InputSelSelf
    rst RST_00

ActionTargets:
    dw PickFixedTarget
    dw SelectAux
    dw ApplyListPage
    dw ApplyListPage
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw SkipSelect
    dw PickRoomTarget

; Return without changing selection state.
SkipSelect:

    ret

; Unless result bit 2 is set, call the original bank-2 helper and clear selection state.
SelectAux:


    ld a, [wStateResult]
    and $04
    ret nz

    call SavePromptCall
    ldh a, [hItemSlot]
    cp OpSlotAlternate
    jr nz, SelectAuxReset

    call ClearAltSlot
    ld a, [wStateResult]
    and $fb
    ld [wStateResult], a
    ld a, [wCaseId]
    cp $00
    jr nz, SelectAuxCase2Flag

    ld a, C1AltTargetCancelled
    jr SelectAuxCancelAlt

; Choose the Case II alternate-selection cancellation flag.
SelectAuxCase2Flag:
jr_001_5cd9:
    ld a, C2AltTargetCancelled

; Set the cancellation flag and restore the previous list selection.
SelectAuxCancelAlt:
jr_001_5cdb:
    call SetObjFlag
    ld a, [wListPrev]
    ld [wListSel], a

; Reset selection state and clear the list cursor after the auxiliary prompt.
SelectAuxReset:
jr_001_5ce4:
    call ResetSelect
    call ClearListCursor
    ld a, $ff
    ld [wListSel], a
    ld a, $ff
    ld [wSelAction], a
    ret

; If an action is selected, draw selection nine and set the case-specific type-zero self target.
PickFixedTarget:


    ld a, [wSelAction]
    cp $ff
    jr nz, PickFixedTargetDraw

    ret


; Draw the fixed-target cursor and set the selected slot type to zero.
PickFixedTargetDraw:
jr_001_5cfd:
    ld hl, CursorOn09
    ld a, [CursorDst+18]
    ld c, a
    ld a, [CursorDst+19]
    ld b, a
    call QueueTileRect
    call SubmitMapQueue
    call WaitFrame
    xor a
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemType
    add hl, bc
    ld [hl], a
    ld a, [wCaseId]
    cp $00
    jr nz, PickFixedTargetCase2

    ld a, C1TargetSelf
    jr PickFixedTargetStore

; Choose the Case II self target.
PickFixedTargetCase2:
jr_001_5d2a:
    ld a, C2TargetSelf

; Write the case-specific fixed target ID into the selected operation slot.
PickFixedTargetStore:
jr_001_5d2c:
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ret
; END MODULE list_input.asm
; BEGIN MODULE list_select.asm

; For an active action and nonzero mode, copy the selected row to the operation slot and save its mode/row.
SelectListRow:


    ld a, [wSelAction]
    cp $ff
    ret z

    ld a, [wChangeMode]
    cp $00
    ret z

    ld hl, wListSel
    ld a, [hl]
    sub InputSelListFirst
    ld [wListRow], a
    call LoadListRow
    ld a, [wStateResult]
    and $02
    jr z, SelectListRowCopy

    ret


; Copy the valid list row into the selected operation slot and draw its mark.
SelectListRowCopy:
jr_001_5d5a:
    ld bc, wListType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl+]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemType
    add hl, bc
    ld [hl], a
    ld bc, wListValue
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ld a, [wListRow]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wSelRow
    add hl, bc
    ld [hl], a
    ld a, [wChangeMode]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wSelMode
    add hl, bc
    ld [hl], a
    ld bc, wSelRow
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wListMarkRow], a
    call DrawListMark
    ret
; END MODULE list_select.asm
; BEGIN MODULE list_cursor.asm

; Draw the one-tile selected-row mark at wListMarkRow; $ff returns without drawing.
DrawListMark:


Call_001_5dbc:
    ld hl, ListMarkOn

; Queue the selected or cleared row mark unless the row is FF.
DrawListMarkCore:
jr_001_5dbf:
    ld a, [wListMarkRow]
    cp $ff
    ret z

    push hl
    add a
    ld e, a
    ld d, $00
    ld hl, ListMarkDst
    add hl, de
    ld a, [hl+]
    ld c, a
    ld b, [hl]
    pop hl
    call QueueTileRect
    call SubmitMapQueue
    call WaitFrame
    ret

ListMarkDst:
    dw $9ac0
    dw $9b00
    dw $9b40
    dw $9b80
    dw $9aca
    dw $9b0a
    dw $9b4a
    dw $9b8a

; Draw the one-tile unselected-row mark through the shared mark routine.
ClearListMark:

Call_001_5dec:
    ld hl, ListMarkOff
    jr DrawListMarkCore

; Clear the previous cursor, set the slot offset to zero, save the new selection and draw its cursor.
MoveListCursor:

Call_001_5df1:
    call ClearListCursor
    ld d, a
    ld a, CursorMapOnOffset
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    ld a, [wListSel]
    ld [wListPrev], a
    call PickCursorMap
    ld a, [wListPrev]
    call DrawListCursor
    ret

; Draw the previous selection with the off maps using slot offset 2; restore the caller slot offset.
ClearListCursor:


Call_001_5e0e:
    push af
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    pop af
    push hl
    ld d, a
    ld a, CursorMapOffOffset
    ldh [hItemSlot], a
    ld a, $00
    ldh [hItemSlot+1], a
    ld a, d
    ld a, [wListPrev]
    call PickCursorMap
    ld a, [wListPrev]
    call DrawListCursor
    pop hl
    push af
    ld a, l
    ldh [hItemSlot], a
    ld a, h
    ldh [hItemSlot+1], a
    pop af
    ret

; A = selection, HL = cursor map; queue it at the selection destination and wait for video requests; $ff returns.
DrawListCursor:


Call_001_5e37:
    cp $ff
    ret z

    push hl
    add a
    ld e, a
    ld d, $00
    ld hl, CursorDst
    add hl, de
    ld a, [hl+]
    ld c, a
    ld b, [hl]
    pop hl
    call QueueTileRect
    call SubmitMapQueue
    call WaitVideo
    ret

; A = selection; use the slot offset to select the on/off pointer table and return its map in HL; $ff returns.
PickCursorMap:


Call_001_5e51:
    cp $ff
    ret z

    push af
    ld bc, CursorMaps
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl+]
    ld d, a
    ld h, [hl]
    ld l, d
    pop af
    add a
    ld c, a
    ld b, $00
    add hl, bc
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    ret

CursorDst:
    dw $99e1
    dw $99e8
    dw $99e3
    dw $99f1
    dw $99e5
    dw $99ea
    dw $99ef
    dw $99ed
    dw $9971
    dw $984f
    dw $9852
    dw $9a6d
    dw $9a60
    dw $9ac0
    dw $9aca
    dw $9b00
    dw $9b0a
    dw $9b40
    dw $9b4a
    dw $9b80
    dw $9b8a

CursorMaps:
    dw CursorOnTable
    dw CursorOffTable

CursorOnTable:
    dw CursorOn00
    dw CursorOn01
    dw CursorOn02
    dw CursorOn03
    dw CursorOn04
    dw CursorOn05
    dw CursorOn06
    dw CursorOn07
    dw CursorOn08
    dw CursorOn09
    dw CursorOn0a
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn
    dw ListMarkOn

CursorOffTable:
    dw CursorOff00
    dw CursorOff01
    dw CursorOff02
    dw CursorOff03
    dw CursorOff04
    dw CursorOff05
    dw CursorOff06
    dw CursorOff07
    dw CursorOff08
    dw CursorOff09
    dw CursorOff0a
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff
    dw ListMarkOff

CursorOn00:
    db $02, $02, $1a, $1b, $2a, $2b

CursorOn01:
    db $02, $02, $30, $31, $40, $41

CursorOn02:
    db $02, $02, $1c, $1d, $2c, $2d

CursorOn03:
    db $02, $02, $38, $39, $48, $49

CursorOn04:
    db $02, $02, $1e, $1f, $2e, $2f

CursorOn05:
    db $02, $02, $32, $33, $42, $43

CursorOn06:
    db $02, $02, $36, $37, $46, $47

CursorOn07:
    db $02, $02, $34, $35, $44, $45

CursorOn08:
    db $02, $02, $18, $19, $28, $29

CursorOn09:
    db $02, $02, $14, $15, $24
jr_001_5f2a:
    db $25

CursorOn0a:
    db $02, $02, $16, $17, $26, $27

ListMarkOn:
    db $01, $01, $72

CursorOff00:
    db $02, $02, $50, $51, $60, $61

CursorOff01:
    db $02, $02
jr_001_5f3c:
    db $56, $57
jr_001_5f3e:
    db $66, $67

CursorOff02:
    db $02, $02, $52, $53, $62, $63

CursorOff03:
    db $02, $02, $5e, $5f, $6e, $6f

CursorOff04:
    db $02, $02
jr_001_5f4e:
    db $54, $55, $64, $65

CursorOff05:
    db $02, $02, $58, $59, $68, $69

CursorOff06:
    db $02, $02, $5c, $5d, $6c, $6d

CursorOff07:
    db $02, $02, $5a, $5b, $6a, $6b

CursorOff08:
    db $02, $02, $3e, $3f, $4e, $4f

CursorOff09:
    db $02, $02, $3a, $3b, $4a, $4b

CursorOff0a:
    db $02, $02, $3c, $3d, $4c, $4d

ListMarkOff:
    db $01, $01, $71
; END MODULE list_cursor.asm
; BEGIN MODULE input_wait.asm

; Set InputModeCursor with xor a, copy candidate coordinates, then wait for cursor input.
PollCursor:
    xor a
    ld [wInputMode], a
    ld a, [wCursorX]
    ld [wInputX], a
    ld a, [wCursorY]
    ld [wInputY], a
    call WaitCursor
    ret


; Use the selection index to choose the directional repeat delay.
WaitCursorSetDirectionalDelay:
jr_001_5f8d:
    ld a, [wInputSel]
    cp $08
    jr c, WaitCursorSetLongDelay

    ld d, $07
    jr WaitCursorPollRepeat

; Use the longer repeat delay for selection indices below eight.
WaitCursorSetLongDelay:
jr_001_5f98:
    ld d, $12
    jr WaitCursorPollRepeat

; Redraw and poll input with the original repeat delay; preserve direction priority and button mode/selection handling.
WaitCursor:

Call_001_5f9c:
    ld a, [wInputSel]
    cp InputSelRoomGrid
    jr z, WaitCursorSetDirectionalDelay

    cp InputSelRoomFine
    jr nc, WaitCursorPollButtons

    ld a, [wJoyHeld]
    bit 6, a
    jr nz, WaitCursorSetDirectionalDelay

    bit 7, a
    jr nz, WaitCursorSetDirectionalDelay

    ld d, $0c

; Poll held input while the repeat delay counts down.
WaitCursorPollRepeat:
jr_001_5fb4:
    call PollJoy
    ld a, [wJoyHeld]
    cp $00
    jr z, WaitCursorPollButtons

    push de
    call DrawCursorObjs
    call SubmitOam
    pop de
    dec d
    jr nz, WaitCursorPollRepeat

; Keep drawing the cursor until held or newly pressed input arrives.
WaitCursorPollButtons:
jr_001_5fc9:
    call DrawCursorObjs
    call SubmitOam
    call PollJoy
    ld a, [wJoyHeld]
    cp $00
    jr z, WaitCursorPollButtons

    and $f0
    jp nz, MoveCursor

    ld a, [wJoyPress]
    cp $00
    jr z, WaitCursorPollButtons

    bit 0, a
    jr nz, WaitCursorPressA

    bit 1, a
    jr nz, WaitCursorPressB

    bit 3, a
    jr nz, WaitCursorSetSpecialSelection

    jr WaitCursorPollButtons

; Start presets the fine room selector and candidate X/Y to $38.
WaitCursorSetSpecialSelection:
jr_001_5ff3:
    ld a, InputSelRoomFineStart
    ld [wInputSel], a
    ld a, $38
    ld [wInputX], a
    ld [wInputY], a
    ret


    ret


; Play the select sound and return InputModeConfirm.
WaitCursorPressA:
jr_001_6002:
    ld a, $19
    call PlayAudio
    ld a, $05
    call WaitTicks
    ld a, InputModeConfirm
    ld [wInputMode], a
    ret


; Return InputModeCancel.
WaitCursorPressB:
jr_001_6012:
    ld a, InputModeCancel
    ld [wInputMode], a
    ret
; END MODULE input_wait.asm
; BEGIN MODULE cursor_move.asm

; Move one candidate axis by two pixels from the current cursor; left/up stop at zero, right/down keep byte wrap.
StepCursorFine:


Call_001_6018:
    ld a, [wJoyHeld]
    bit 4, a
    jr nz, CursorFineRight

    bit 5, a
    jr nz, CursorFineLeft

    bit 7, a
    jr nz, CursorFineDown

    bit 6, a
    ret z

    ld a, [wCursorY]
    cp $00
    ret z

    dec a
    jr z, CursorFineStoreY

    dec a

; Store the two-pixel vertical candidate, retaining the zero boundary on upward movement.
CursorFineStoreY:
jr_001_6034:
    ld [wInputY], a
    ret


; Advance the vertical candidate by two pixels.
CursorFineDown:
jr_001_6038:
    ld a, [wCursorY]
    inc a
    inc a
    jr CursorFineStoreY

; Advance the horizontal candidate by two pixels.
CursorFineRight:
jr_001_603f:
    ld a, [wCursorX]
    inc a
    inc a
    jr CursorFineStoreX

; Decrease the horizontal candidate unless it is already zero.
CursorFineLeft:
jr_001_6046:
    ld a, [wCursorX]
    cp $00
    ret z

    dec a
    jr z, CursorFineStoreX

    dec a

; Store the two-pixel horizontal candidate.
CursorFineStoreX:
jr_001_6050:
    ld [wInputX], a
    ret

; Move one candidate axis by eight pixels; only the right path rejects a result >= $a0.
StepCursorGrid:


Call_001_6054:
    ld a, [wJoyHeld]
    bit 4, a
    jr nz, CursorGridRight

    bit 5, a
    jr nz, CursorGridLeft

    bit 7, a
    jr nz, CursorGridDown

    bit 6, a
    jr nz, CursorGridUp

    ret


; Advance eight pixels only while the candidate stays below $a0.
CursorGridRight:
jr_001_6068:
    ld a, [wCursorX]
    add $08
    cp $a0
    ret nc

    ld [wInputX], a
    ret


; Subtract eight pixels from the horizontal candidate.
CursorGridLeft:
jr_001_6074:
    ld a, [wCursorX]
    sub $08
    ld [wInputX], a
    ret


; Subtract eight pixels from the vertical candidate.
CursorGridUp:
jr_001_607d:
    ld a, [wCursorY]
    sub $08
    ld [wInputY], a
    ret


; Add eight pixels to the vertical candidate.
CursorGridDown:
jr_001_6086:
    ld a, [wCursorY]
    add $08
    ld [wInputY], a
    ret

; Update scroll for the current selection, then fall through to DrawCursorRaw.
DrawCursor:


Call_001_608f:
    call ScrollCursor

; Draw sprite $80 at cursor X minus 5 and cursor Y minus the current sprite scroll.
DrawCursorRaw:

Call_001_6092:
    ld a, [wCursorX]
    sub $05
    ldh [hSpriteX], a
    push bc
    ld a, [wSpriteScrollY]
    ld b, a
    ld a, [wCursorY]
    sub b
    ldh [hSpriteY], a
    pop bc
    ld a, $80
    jp DrawSprite

; Copy the candidate X/Y coordinates to the current cursor position.
CommitCursor:


Call_001_60aa:
    ld a, [wInputX]
    ld [wCursorX], a
    ld a, [wInputY]
    ld [wCursorY], a
    ret

; Use direction links for normal selections or coordinate checks for special selections; keep the original page shortcuts.
MoveCursor:


Jump_001_60b7:
    ld a, [wInputSel]
    cp InputSelRoomGrid
    jr z, CursorGridHitTest

    cp InputSelRoomFine
    jr nc, CursorFineHitTest

    ld a, [wJoyHeld]
    swap a
    and $0f
    ld e, a
    ld d, $00
    ld hl, CursorDirs
    add hl, de
    ld a, [hl]
    cp $04
    ret z

    ld [wCursorDir], a
    ld e, a
    ld a, [wInputSel]
    add a
    add a
    or e
    ld e, a
    ld d, $00
    ld hl, CursorLinks
    add hl, de
    ld a, [hl]
    cp CursorLinkNextPage
    jp z, GoNextList

    cp CursorLinkPrevPage
    jp z, GoPrevList

    cp $ff
    ret z

    ld [wInputSel], a
    call SnapCursor
    ret


; Classify the room grid cursor position.
CursorGridHitTest:
jr_001_60fa:
    call StepCursorGrid
    ld a, [wInputX]
    cp $78
    jr c, CursorGridLeftArea

    ld a, [wInputY]
    cp $30
    jr c, CursorGridTopRight

    cp $58
    ret c

    ld a, $08
    jr CursorGridSnap

; Choose the upper-right grid selection from candidate coordinates.
CursorGridTopRight:
jr_001_6112:
    ld a, [wInputX]
    cp $90
    jr c, CursorGridTopMiddle

    ld a, InputSelAux
    jr CursorGridSnap

; Choose the upper-middle grid selection.
CursorGridTopMiddle:
jr_001_611d:
    ld a, InputSelSelf
    jr CursorGridSnap

; Return to the fine room selector in the left grid area.
CursorGridLeftArea:
jr_001_6121:
    ld a, InputSelRoomFine

; Store the classified selection and snap to its coordinate pair.
CursorGridSnap:
jr_001_6123:
    ld [wInputSel], a
    jp SnapCursor


; Classify fine cursor movement using the horizontal or vertical hit table.
CursorFineHitTest:
jr_001_6129:
    call StepCursorFine
    ld a, [wInputX]
    cp $70
    jr nc, CursorFineRightArea

    ld a, [wInputY]
    cp $70
    ret c

    ld a, [wInputX]
    srl a
    srl a
    srl a
    ld e, a
    ld d, $00
    ld hl, CursorHitX
    add hl, de
    ld a, [hl]
    ld [wInputSel], a
    jp SnapCursor

CursorHitX:
    db $00, $00, $00, $02, $02, $04, $04, $01, $01, $01, $05, $05, $05, $07, $07

; Use the vertical hit table for positions at or beyond X $70.
CursorFineRightArea:
jr_001_615f:
    ld a, [wInputY]
    srl a
    srl a
    srl a
    ld e, a
    ld d, $00
    ld hl, CursorHitY
    add hl, de
    ld a, [hl]
    ld [wInputSel], a
    call SnapCursor
    ret

CursorHitY:
    db InputSelSelf, InputSelSelf, InputSelSelf, InputSelSelf, InputSelSelf, InputSelRoomGrid, InputSelRoomGrid, InputSelRoomGrid, InputSelRoomGrid, InputSelRoomGrid, InputSelRoomGrid, $08, $08, $08, $08, $08

; Copy the selected coordinate pair to the candidate position.
SnapCursor:

    ld a, [wInputSel]

    add a
    ld e, a
    ld d, $00
    ld hl, CursorPos
    add hl, de
    ld a, [hl+]
    ld [wInputX], a
    ld a, [hl]
    ld [wInputY], a
    ret

CursorDirs:
    db $04, $00, $01, $04, $03, $04, $04, $04, $02, $04, $04, $04, $04, $04, $04, $04
; END MODULE cursor_move.asm
; BEGIN MODULE cursor_scroll.asm

; Internal scroll branch: A = next scroll value; draw a frame, then fall through to ScrollCursor.
StepCursorScroll:

jr_001_61ab:
    ld [wSpriteScrollY], a
    ld [wScrollY], a
    call DrawCursorRaw
    call DrawRoomObjs
    call SubmitOam

; Use table scroll targets below InputSelRoomFine; room selectors use zero.
ScrollCursor:

Call_001_61ba:
    ld a, [wInputSel]
    cp InputSelRoomFine
    jr c, ScrollSelection

    xor a
    jr ScrollCursorCheckTarget

; A = selection; read its scroll target; ignore $ff, animate the two endpoints and assign other targets directly.
ScrollSelection:

Call_001_61c4:
jr_001_61c4:
    ld e, a
    ld d, $00
    ld hl, CursorScroll
    add hl, de
    ld a, [hl]

; Ignore $ff, animate regional endpoints, and assign other scroll targets directly.
ScrollCursorCheckTarget:
jr_001_61cc:
    cp $ff
    ret z

    cp $00
    jr z, ScrollCursorAnimateEndpoint

    cp $60
    jr z, ScrollCursorAnimateEndpoint

    ld [wSpriteScrollY], a
    ld [wScrollY], a
    ret


; Compare the current sprite scroll with the zero or regional bottom endpoint.
ScrollCursorAnimateEndpoint:
jr_001_61de:
    ld b, a
    ld a, [wSpriteScrollY]
    cp b
    ret z

    jr c, ScrollCursorIncrease

    sub $08
    jr StepCursorScroll

; Increase the scroll by eight before drawing and rechecking the selection.
ScrollCursorIncrease:
jr_001_61ea:
    add $08
    jr StepCursorScroll
; END MODULE cursor_scroll.asm
; BEGIN MODULE scroll_reset.asm
; Preserve registers while restoring the sprite and hardware Y scroll to zero.
ResetScroll:

    push af
    push bc
    push de
    push hl
    call DrainScroll
    pop hl
    pop de
    pop bc
    pop af
    ret

; Subtract eight from sprite and hardware Y scroll each frame until zero; retain byte wrap.
DrainScroll:


Call_001_61fa:
jr_001_61fa:
    ld a, [wSpriteScrollY]
    cp $00
    ret z

    sub $08
    ld [wSpriteScrollY], a
    ld [wScrollY], a
    call DrawRoomObjs
    call SubmitOam
    jr DrainScroll
; END MODULE scroll_reset.asm
; BEGIN MODULE list_pick.asm

; Pick a restricted list selection or $ff, mark a confirmed row, then restore the action cursor.
ChooseListRow:

    ld a, [wListBase]
    cp $ff
    jr z, ListPickNoEntries

    ld a, InputSelListFirst
    ld [wInputSel], a

; Wait for list input and redraw the selected cursor.
ListPickInputLoop:
jr_001_621c:
    call WaitListPick
    call CommitCursor
    call DrawCursor
    call DrawRoomObjs
    call SubmitOam
    ld a, [wJoyPress]

; Check whether A confirmed the current list row.
ListPickCheckConfirm:
jr_001_622e:
    bit PADB_A, a
    jr nz, ListPickConfirm

; Check whether B canceled list selection.
ListPickCheckCancel:
jr_001_6232:
    bit PADB_B, a
    jr nz, ListPickCancel

    jr ListPickInputLoop

; Show the message used when the list has no entries.
ListPickNoEntries:
jr_001_6238:
    ld a, $69
    call ShowMsg2

; Return FF as the list selection.
ListPickCancel:
jr_001_623d:
    ld a, $ff
    jr ListPickRestoreCursor

; Mark the selected list row and play the confirm cue.
ListPickConfirm:
jr_001_6241:
    ld a, $19
    call PlayAudio
    ld a, [wInputSel]
    sub InputSelListFirst
    ld [wListMarkRow], a
    call DrawListMark
    ld a, $10
    call WaitTicks
    ld a, [wInputSel]

; Store the result and return the cursor to its action position.
ListPickRestoreCursor:
jr_001_6259:
    ld [wListPick], a
    ld a, $10
    ld [wCursorX], a
    ld a, $80
    ld [wCursorY], a
    ld a, $00
    ld [wInputSel], a
    call ScrollSelection
    ret

; Poll fresh button and direction presses; confirm/cancel return before following a list link.
WaitListPick:


Call_001_626f:
jr_001_626f:
    call PollJoy
    ld a, [wJoyPress]
    bit PADB_A, a
    ret nz

    bit PADB_B, a
    ret nz

    ld a, [wJoyPress]
    swap a
    and $0f
    ld e, a
    ld d, $00
    ld hl, CursorDirs
    add hl, de
    ld a, [hl]
    cp $04
    jr z, WaitListPick

    ld e, a
    ld a, [wInputSel]
    add a
    add a
    or e
    ld e, a
    ld d, $00
    ld hl, ListLinks
    add hl, de
    ld a, [hl]
    cp $ff
    jr z, WaitListPick

    ld [wInputSel], a
    call SnapCursor
    ret
; END MODULE list_pick.asm
; BEGIN MODULE cursor_tables.asm

CursorPos:
    db $10, $80
    db $48, $80
    db $20, $80
    db $90, $80
    db $30, $80
    db $58, $80
    db $80, $80
    db $70, $80
    db $90, $60
    db $80, $18
    db $98, $18
    db $6c, $9c
    db $04, $9c
    db $04, $b4
    db $04, $c4
    db $04, $d4
    db $04, $e4
    db $54, $b4
    db $54, $c4
    db $54, $d4
    db $54, $e4
    db $64, $34
    db $38, $5a
    db $8c, $44

CursorLinks:
    db $02, $03, InputSelPrevPage, InputSelRoomFineStart
    db $05, $04, InputSelNextPage, InputSelRoomFineStart
    db $04, $00, InputSelPrevPage, InputSelRoomFineStart
    db $00, $06, InputSelNextPage, $08
    db $01, $02, InputSelPrevPage, InputSelRoomFineStart
    db $07, $01, InputSelNextPage, InputSelRoomFineStart
    db $03, $07, InputSelNextPage, $08
    db $06, $05, InputSelNextPage, $08
    db $ff, InputSelRoomFine, $03, InputSelRoomGrid
    db InputSelAux, InputSelRoomFine, InputSelRoomGrid, $ff
    db $ff, InputSelSelf, InputSelRoomGrid, $ff
    db CursorLinkNextPage, InputSelPrevPage, $11, $07
    db InputSelNextPage, CursorLinkPrevPage, InputSelListFirst, $00
    db $11, CursorLinkPrevPage, $0e, InputSelPrevPage
    db $12, CursorLinkPrevPage
jr_001_6312:
    db $0f, InputSelListFirst
    db $13, CursorLinkPrevPage, $10, $0e
    db $14, CursorLinkPrevPage, $ff, $0f
    db CursorLinkNextPage, InputSelListFirst, $12, InputSelNextPage
    db CursorLinkNextPage, $0e, $13, $11
    db CursorLinkNextPage, $0f, $14, $12
    db CursorLinkNextPage, $10, $ff
jr_001_632b:
    db $13

ListLinks:
    db $ff, $ff, $ff, $ff
jr_001_6330:
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff
jr_001_633a:
    db $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $ff, $ff, $ff, $ff
    db $11, $ff, $0e, $ff
    db $12, $ff, $0f, InputSelListFirst
    db $13, $ff, $10, $0e
    db $14, $ff, $ff, $0f
    db $ff, InputSelListFirst, $12, $ff
    db $ff, $0e, $13, $11
    db $ff, $0f, $14, $12
    db $ff, $10, $ff, $13

CursorScroll:
    db $ff, $ff, $ff, $ff, $ff, $ff, $ff, $ff
    db $00, $00, $00, $60, $60, $60, $60, $60
    db $60, $60, $60, $60, $60, $00, $00, $00
; END MODULE cursor_tables.asm
; BEGIN MODULE list_pack.asm

; Encode the selected operation, then save the scratch result in its packed field even if encoding returned early.
PackListItem:
    call EncodeList
    ld a, [wListCode]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wListPacked
    add hl, bc
    ld [hl], a
    ret

; Map operation type to a packed prefix and OR the unmasked value; a $ff prefix leaves the scratch result unchanged.
EncodeList:


Call_001_63ac:
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld l, a
    ld h, $00
    ld a, [wCaseId]
    cp $00
    jr nz, EncodeListCase2Types

    ld bc, C1PackTypes
    jr EncodeListReadPrefix

; Select the Case II operation-type to packed-prefix table.
EncodeListCase2Types:
jr_001_63c6:
    ld bc, C2PackTypes

; Read the selected type prefix and retain the original unmasked value OR.
EncodeListReadPrefix:
jr_001_63c9:
    add hl, bc
    ld a, [hl]
    cp ListUnencodablePrefix
    jr z, EncodeListReturn

    add a
    add a
    add a
    add a
    add a
    push af
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    or b
    ld [wListCode], a

; Return after encoding or leave wListCode unchanged for prefix $ff.
EncodeListReturn:
jr_001_63e6:
    ret

C1PackTypes:
    db ListUnencodablePrefix, $04, $05, $00
    db $03, ListUnencodablePrefix

C2PackTypes:
    db ListUnencodablePrefix, $05, $06, $00
    db $04, ListUnencodablePrefix, $07
; END MODULE list_pack.asm
; BEGIN MODULE item_name.asm

; Copy operation type/value to list fields, resolve its name and save it in the selected operation slot.
PickItemName:

Call_001_63f4:
    ld bc, wItemType
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wListType
    add hl, bc
    ld [hl], a
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wListValue
    add hl, bc
    ld [hl], a
    call PickListName
    ld a, [wListName]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wSelName
    add hl, bc
    ld [hl], a
    ret
; END MODULE item_name.asm
INCLUDE "list_text.asm"
; BEGIN MODULE c1_room_fx.asm
; Match the selected item against previous-room records and select its scene effect.
PickC1Fx:

    call ReadC1Prev
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a

; Scan previous-room triples for the selected object ID, ignoring its high marker bit.
ScanC1FxRows:

jr_001_6587:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl+]
    cp C1RoomRecordEnd
    ret z

    ld a, [hl+]
    and $7f
    cp d
    jr z, SetC1RoomFx

    call NextC1State
    jr ScanC1FxRows

; Store the matching room record effect byte in the scene effect state.
SetC1RoomFx:

jr_001_659e:
    ld a, [hl]
    ld [wSceneFx], a
    ret


; Advance the room record pointer by three bytes.
NextC1State:
Call_001_65a3:
    push hl
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    inc hl
    inc hl
    ld a, l
    ld [wRoomDataPtr], a
    ld a, h
    ld [wRoomDataPtr+1], a
    pop hl
    ret
; END MODULE c1_room_fx.asm
; BEGIN MODULE c1_scene.asm


; Update room state, then select wSceneId from the room scene list and wSceneVariant.
PickC1Scene:
    call BuildC1Scene
    ld a, [wRoomId]
    ld l, a
    ld h, $00
    add hl, hl
    ld de, C1SceneRefs
    add hl, de
    ld a, [hl+]
    ld [wRoomDataPtr], a
    ld a, [hl]
    ld [wRoomDataPtr+1], a
    ld a, [wSceneVariant]
    ld e, a
    ld d, $00
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    add hl, de
    ld a, [hl]
    ld [wSceneId], a
    ret


; Build the scene-list offset from the room records and state bits.
BuildC1Scene:
Call_001_65e3:
    call ReadC1Room
    xor a
    ld [wSceneVariant], a
    ld d, a
    ld a, [wRoomId]
    ld e, a
    ld hl, C1StateCounts
    add hl, de
    ld a, [hl]
    srl a
    ld [wC1StateCount], a
    cp $00
    ret z

    ld bc, $0000

; Read the next room-state bit and add its weight to the scene variant when set.
C1SceneStateLoop:

jr_001_65ff:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    ld a, [hl]
    and $7f
    push bc
    call ReadStateBit
    pop bc
    ld a, [wStateResult]
    and $01
    jr z, C1SceneNextState

    ld a, [wSceneVariant]
    ld d, a
    ld hl, BitMasks
    add hl, bc
    ld a, [hl]
    or d
    ld [wSceneVariant], a

; Advance the three-byte room record and continue until all scene-state bits are tested.
C1SceneNextState:

jr_001_6624:
    call NextC1State
    inc c
    ld a, [wC1StateCount]
    ld l, a
    ld a, c
    cp l
    jr c, C1SceneStateLoop

    ret
; END MODULE c1_scene.asm
INCLUDE "c1_views.asm"
INCLUDE "text_set.asm"
; BEGIN MODULE save.asm

; Validate/recover the selected save, then copy $17a bytes from copy 0 to wObjPresent.
LoadSave:

Call_001_686b:
    push hl
    push bc
    push de
    call EnableRam
    call CheckSaveCopies
    xor a
    ld [wSaveCopy], a
    call GetSaveAddr
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld bc, wObjPresent
    ld de, SaveDataLen

; Copy one copy-zero payload byte after the validation/recovery attempt.
LoadSavePayloadByte:
jr_001_6889:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec de
    ld a, d
    or e
    cp $00
    jr nz, LoadSavePayloadByte

    call DisableRam
    pop de
    pop bc
    pop hl
    ret

; Enable RAM, write all four copies, then disable RAM; preserve HL/BC/DE.
StoreSave:


    push hl
    push bc
    push de
    call EnableRam
    call WriteSaveCopies
    call DisableRam
    pop de
    pop bc
    pop hl
    ret

; Write $17a payload bytes, sum, and tag to each of four copies.
WriteSaveCopies:


Call_001_68aa:
    push hl
    push bc
    push de
    xor a
    ld [wSaveCopy], a

; Select and initialize the next save copy for writing.
WriteSaveCopy:
jr_001_68b1:
    call GetSaveAddr
    call ClearSaveSum
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld bc, wObjPresent
    ld de, SaveDataLen

; Write one payload byte to SRAM and add it to the running sum.
WriteSavePayloadByte:
jr_001_68c5:
    ld a, [bc]
    inc bc
    ld [hl+], a
    call AddSaveByte
    dec de
    ld a, d
    or e
    cp $00
    jr nz, WriteSavePayloadByte

    call WriteSaveSum
    call WriteSaveTag
    ld a, [wSaveCopy]
    inc a
    ld [wSaveCopy], a
    cp SaveCopies
    jr nz, WriteSaveCopy

    pop de
    pop bc
    pop hl
    ret

; Enable RAM, apply the original partial clear to all copies, then disable RAM.
ClearSave:


    call EnableRam
    call ClearSaveCopies
    call DisableRam
    ret

; Check indices 0, 1, and 2, rebuild the availability mask, then restore the selected index.
ScanSaves:


    ldh a, [hSaveIndex]
    push af
    call EnableRam
    xor a
    ldh [hSaveIndex], a
    ld [wSaveMask], a
    call CheckSaveCopies
    ldh a, [hSaveIndex]
    inc a
    ldh [hSaveIndex], a
    call CheckSaveCopies
    ldh a, [hSaveIndex]
    inc a
    ldh [hSaveIndex], a
    call CheckSaveCopies
    call DisableRam
    pop af
    ldh [hSaveIndex], a
    ret

; Accept the first copy matching tag and original sum check; otherwise partially clear all copies.
CheckSaveCopies:


Call_001_6917:
    xor a
    ld [wSaveCopy], a

; Initialize the sum and address for the next candidate copy.
CheckNextSaveCopy:
jr_001_691b:
    call ClearSaveSum
    call GetSaveAddr
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld de, SaveDataLen

; Add one candidate payload byte to the validation sum.
SumSavePayloadByte:
jr_001_692c:
    ld a, [hl+]
    call AddSaveByte
    dec de
    ld a, d
    or e
    cp $00
    jr nz, SumSavePayloadByte

    call CheckSaveTag
    jr nz, RejectSaveCopy

    call CheckSaveSum
    jr z, AcceptSaveCopy

; Advance to the next copy after a tag or sum mismatch.
RejectSaveCopy:
jr_001_6941:
    ld a, [wSaveCopy]
    inc a
    ld [wSaveCopy], a
    cp SaveCopies
    jr nz, CheckNextSaveCopy

    call ClearSaveCopies
    ret


; Repair copies if needed and mark the selected slot available.
AcceptSaveCopy:
jr_001_6950:
    call RepairSaveCopies
    ld hl, SaveMasks
    ldh a, [hSaveIndex]
    ld c, a
    ld b, $00
    add hl, bc
    ld a, [hl]
    ld b, a
    ld a, [wSaveMask]
    or b
    ld [wSaveMask], a
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld bc, SaveCaseOff
    add hl, bc
    ld a, [hl]
    push af
    ldh a, [hSaveIndex]
    ld l, a
    ld h, $00
    ld bc, wSavedCase
    add hl, bc
    pop af
    ld [hl], a
    ret

SaveMasks:
    db $01, $02, $04

; If the accepted copy is nonzero, stage its full record in sStateSnap.
; This overwrites the snapshot buffer before replicating all four copies.
RepairSaveCopies:

Call_001_6982:
    push hl
    push de
    ld a, [wSaveCopy]
    cp $00
    jr z, RepairSaveCopiesDone

    call GetSaveAddr
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld bc, sStateSnap
    ld de, SaveRecLen

; Copy one byte of the accepted nonzero save copy into the snapshot buffer.
StageRecoveredSaveByte:
jr_001_699c:
    ld a, [hl+]
    ld [bc], a
    inc bc
    dec de
    ld a, d
    or e
    cp $00
    jr nz, StageRecoveredSaveByte

    xor a
    ld [wSaveCopy], a

; Select the next destination for the recovered save record.
WriteRecoveredSaveCopy:
jr_001_69aa:
    call GetSaveAddr
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    ld bc, sStateSnap
    ld de, SaveRecLen

; Copy one snapshot byte into the destination save copy.
WriteRecoveredSaveByte:
jr_001_69bb:
    ld a, [bc]
    inc bc
    ld [hl+], a
    dec de
    ld a, d
    or e
    cp $00
    jr nz, WriteRecoveredSaveByte

    ld a, [wSaveCopy]
    inc a
    ld [wSaveCopy], a
    cp SaveCopies
    jr nz, WriteRecoveredSaveCopy

; Restore registers and return after repair or when copy zero was valid.
RepairSaveCopiesDone:
jr_001_69d0:
    pop de
    pop hl
    ret
; END MODULE save.asm
; BEGIN MODULE save_codec.asm
; --- save_addr.asm ---

; Compute $a010 + index*$800 + copy*$200 and save payload/tag/sum pointers.
GetSaveAddr:


Call_001_69d3:
    push bc
    ldh a, [hSaveIndex]
    add a
    add a
    add a
    add $a0
    ld b, a
    ld a, $10
    ld c, a
    ld a, [wSaveCopy]
    add a
    ld h, a
    ld l, $00
    add hl, bc
    ld a, l
    ld [wSavePtr], a
    ld a, h
    ld [wSavePtr+1], a
    ld bc, SaveDataLen
    add hl, bc
    ld a, l
    ld [wSaveTagPtr], a
    ld a, h
    ld [wSaveTagPtr+1], a
    ld bc, SaveTagLen
    add hl, bc
    ld a, l
    ld [wSaveSumPtr], a
    ld a, h
    ld [wSaveSumPtr+1], a
    pop bc
    ret

; Clear the first 256 bytes of each of the four copies, retaining the original remaining bytes.
ClearSaveCopies:


Call_001_6a09:
    xor a
    ld [wSaveCopy], a

; Partially clear the next of four save copies.
ClearNextSaveCopy:
jr_001_6a0d:
    call ClearSaveCopy
    ld a, [wSaveCopy]
    inc a
    ld [wSaveCopy], a
    cp SaveCopies
    jr nz, ClearNextSaveCopy

    ret

; Clear exactly 256 bytes at the selected copy payload; preserve HL/DE.
ClearSaveCopy:


Call_001_6a1c:
    push hl
    push de
    call GetSaveAddr
    ld a, [wSavePtr]
    ld l, a
    ld a, [wSavePtr+1]
    ld h, a
    xor a
    ld d, a

; Clear one of the first 256 bytes in the selected save copy.
ClearSaveCopyByte:
jr_001_6a2b:
    ld [hl+], a
    inc d
    jr nz, ClearSaveCopyByte

    pop de
    pop hl
    ret

; --- save_sum.asm ---

; Clear both bytes of the saved-payload sum scratch.
ClearSaveSum:


Call_001_6a32:
    xor a
    ld [wSaveSum], a
    ld [wSaveSum+1], a
    ret

; Add A to the 16-bit payload sum; preserve BC.
AddSaveByte:


Call_001_6a3a:
    push bc
    ld b, a
    ld a, [wSaveSum]
    add b
    ld [wSaveSum], a
    ld a, [wSaveSum+1]
    adc $00
    ld [wSaveSum+1], a
    pop bc
    ret

; Store both sum bytes at the saved checksum pointer; preserve HL.
WriteSaveSum:


Call_001_6a4d:
    push hl
    ld a, [wSaveSumPtr]
    ld l, a
    ld a, [wSaveSumPtr+1]
    ld h, a
    ld a, [wSaveSum]
    ld [hl+], a
    ld a, [wSaveSum+1]
    ld [hl+], a
    pop hl
    ret

; Compare only the saved low sum byte; read the high byte without comparing it, as in the original.
CheckSaveSum:


Call_001_6a60:
    push hl
    push bc
    ld a, [wSaveSumPtr]
    ld l, a
    ld a, [wSaveSumPtr+1]
    ld h, a
    ld a, [hl+]
    ld b, a
    ld a, [wSaveSum]
    cp b
    jr nz, RejectSaveSum

    ld a, [hl+]
    ld b, a
    ld a, [wSaveSum+1]
    jr nz, RejectSaveSum

    xor a
    jr CheckSaveSumDone

; Force a nonzero result after the low checksum byte differs.
RejectSaveSum:
jr_001_6a7c:
    or $ff

; Restore registers and return the checksum result.
CheckSaveSumDone:
jr_001_6a7e:
    pop bc
    pop hl
    ret

; --- save_tag.asm ---

; Compare exactly four saved tag bytes with SaveTag; return Z on match and NZ otherwise.
CheckSaveTag:


Call_001_6a81:
    push hl
    push bc
    push de
    ld a, [wSaveTagPtr]
    ld l, a
    ld a, [wSaveTagPtr+1]
    ld h, a
    ld bc, SaveTag
    ld d, SaveTagLen

; Compare one SRAM tag byte with the expected tag.
CheckSaveTagByte:
jr_001_6a91:
    ld a, [hl+]
    ld e, a
    ld a, [bc]
    inc bc
    cp e
    jr nz, RejectSaveTag

    dec d
    jr nz, CheckSaveTagByte

    xor a
    jr CheckSaveTagDone

; Force a nonzero result after a tag mismatch.
RejectSaveTag:
jr_001_6a9e:
    or $ff

; Restore registers and return the tag comparison result.
CheckSaveTagDone:
jr_001_6aa0:
    pop de
    pop bc
    pop hl
    ret

; Write exactly the first four bytes of SaveTag; preserve HL/BC/DE.
WriteSaveTag:


Call_001_6aa4:
    push hl
    push bc
    push de
    ld a, [wSaveTagPtr]
    ld l, a
    ld a, [wSaveTagPtr+1]
    ld h, a
    ld bc, SaveTag
    ld d, SaveTagLen

; Copy one expected tag byte into SRAM.
WriteSaveTagByte:
jr_001_6ab4:
    ld a, [bc]
    inc bc
    ld [hl+], a
    dec d
    jr nz, WriteSaveTagByte

    pop de
    pop bc
    pop hl
    ret
; END MODULE save_codec.asm
; BEGIN MODULE state_snap.asm

; Run the original count-derived fill over $17a state bytes, then initialize Case I data.
ResetC1State:


    push hl
    push de
    ld hl, wObjPresent
    ld de, SaveDataLen
    xor a
    call FillCountData
    call InitC1Data
    pop de
    pop hl
    ret

; Write initial A, then D OR E from each remaining count; this is not a constant-byte fill.
FillCountData:


Call_001_6ad0:
jr_001_6ad0:
    ld [hl+], a
    dec de
    ld a, d
    or e
    cp $00
    jr nz, FillCountData

    ret

; Copy the current $17a state bytes and both sum bytes to SRAM unless the original case guard skips it.
SaveSnapshot:


    push hl
    push bc
    push de
    ld a, [wCaseId]
    cp $00
    jr nz, SnapshotCheckC2Room

    ld a, C1SkipNextSnapshot
    call ReadObjFlag
    jr z, SnapshotWriteState

    ld a, C1SkipNextSnapshot
    call ClearObjFlag
    jr SnapshotWriteReturn

; In Case II, skip snapshot writing for room IDs at least $62.
; Read the current room here, rather than a pending movement destination.
SnapshotCheckC2Room:

jr_001_6af1:
    ld a, [wRoomId]
    cp $62
    jr nc, SnapshotWriteReturn

; Enable cartridge RAM and prepare the state-snapshot copy and checksum.
SnapshotWriteState:

jr_001_6af8:
    call EnableRam
    call ClearSaveSum
    ld de, SaveDataLen
    ld hl, wObjPresent
    ld bc, sStateSnap

; Copy the next state byte to SRAM, update the checksum, and continue for SaveDataLen bytes.
SnapshotWriteLoop:

jr_001_6b07:
    ld a, [hl+]
    ld [bc], a
    inc bc
    call AddSaveByte
    dec de
    ld a, d
    or e
    cp $00
    jr nz, SnapshotWriteLoop

    ld a, [wSaveSum]
    ld [sStateSum], a
    ld a, [wSaveSum+1]
    ld [sStateSum+1], a
    call DisableRam

; Restore the caller's DE, BC, and HL registers after writing or skipping the snapshot.
SnapshotWriteReturn:

jr_001_6b23:
    pop de
    pop bc
    pop hl
    ret

; Restore the SRAM snapshot, compare both sum bytes, and fall back to LoadSave on mismatch.
; A direct match leaves RAM enabled; the LoadSave fallback disables it.
LoadSnapshot:


    push hl
    push bc
    push de
    call EnableRam
    call ClearSaveSum
    ld de, SaveDataLen
    ld hl, wObjPresent
    ld bc, sStateSnap

; Copy the next SRAM snapshot byte to state memory and update the checksum.
SnapshotReadLoop:

jr_001_6b39:
    ld a, [bc]
    inc bc
    ld [hl+], a
    call AddSaveByte
    dec de
    ld a, d
    or e
    cp $00
    jr nz, SnapshotReadLoop

    ld a, [sStateSum]
    ld b, a
    ld a, [wSaveSum]
    cp b
    jr nz, SnapshotReadFallback

    ld a, [sStateSum+1]
    ld b, a
    ld a, [wSaveSum+1]
    cp b
    jr nz, SnapshotReadFallback

    pop de
    pop bc
    pop hl
    ret

; Load the regular save when either snapshot checksum byte differs, then restore the caller's registers.
SnapshotReadFallback:


jr_001_6b5e:
    call LoadSave
    pop de
    pop bc
    pop hl
    ret
; END MODULE state_snap.asm

; Original "dejavu" bytes; saved-copy tag readers use only the first four.
SaveTag:
    db $64, $65, $6a, $61, $76, $75
; BEGIN MODULE c1_start.asm

; Reload the HUD and current Case I view; run the original opening path when required.
; Resumed setup also invalidates graphics caches and re-applies initial state bits.
InitC1View:
    ld a, $ff
    ldh [hBgLoaded], a
    ldh [hObjLoaded], a
    xor a
    ld [wSpriteScrollY], a
    ld [wScrollY], a
    ld a, $10
    ld [wCursorX], a
    ld a, $80
    ld [wCursorY], a
    call FadeToWhite
    call RequestTimer
    call DisableLcd
    ld a, UiMapIdGameHud
    call ReadUiMap
    call LoadBaseGfx
    call StopTimer
    call RestoreLcd
    call BlankOam
    call DrawC1Marks
    call DrawListUI
    call InitC1Bits
    ld a, [wCaseResume]
    cp CaseStartNewMarker
    jr nz, C1ResumeViewLoad

    call BlankOam
    ld a, C1SceneHitman
    ld [wSceneId], a
    jr C1InitViewDraw

; Load the resumed scene palette and submit cursor objects before drawing the view.
C1ResumeViewLoad:

jr_001_6bb6:
    call LoadC1Pal
    call DrawCursorObjs
    call SubmitOam
    call BuildObjList

; Redraw and fade in the selected view, then reset room-object and list selection fields.
C1InitViewDraw:

jr_001_6bc2:
    call RedrawScene
    call FadeFromWhite
    ld hl, wRoomObjPtr
    ld a, $ff
    ld d, $18
    call FillC1Bytes
    ld a, $ff
    ld hl, wListSel
    ld [hl+], a
    ld [hl], a
    xor a
    ld [wInputSel], a
    ld a, C1OpeningShown
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    ret nz

    ld a, $5a
    call WaitTicks
    xor a
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    ld a, C1OpeningShown
    call SetObjFlag
    ld a, CaseViewReadyMarker
    ld [wCaseResume], a
    call BuildObjList
    call SaveState
    xor a
    call ShowMsg0 ; Message Text0CMessage00: ふと めが さめた。 / ここは・・・・・・?[PAGE] / ・・・どうも トイレの なからしい。どうして こんなところに / いるのだろう?[PAGE] / かんがえ...
    ret

; Initialize Case I room, object, selection, and original case-specific state fields.
InitC1Data:


Call_001_6c0e:
    ld a, $ff
    ld d, $20
    ld hl, wScriptPtr
    call FillC1Bytes
    xor a
    ld [wInputSel], a
    xor a
    ld [wRoomId], a
    ld a, $03
    ld [wGun1Ammo], a
    ld a, $06
    ld [wGun2Ammo], a
    xor a
    ld [wGun3Ammo], a
    ld [wBullet1Count], a
    ld [wBullet2Count], a
    ld a, C1CoinPickupAmount
    ld [wC1CoinQty], a
    ld a, C1AmmoCaseRounds
    ld [wC1AmmoQty], a
    ld a, $02
    ld [wChangeMode], a
    ld [wListMax], a
    ld a, $ff
    ld [wOpClass], a
    ld [wSelAction], a
    ld [wActionCode], a
    ld hl, wItemType
    ld d, $20
    call FillC1Bytes
    ld hl, wObjPresent
    ld d, $18
    call FillC1Bytes
    ld hl, wObjVisible
    ld d, $18
    call FillC1Bytes
    ld hl, wListBase
    ld d, $59
    call FillC1Bytes
    ld hl, wPending
    ld d, $0c
    call FillC1Bytes
    ld hl, wGroupData
    ld d, $20
    call FillC1Bytes
    ; Case I starts with the medicine tool in payload offset zero.
    ld a, C1ItemMedicineTool
    ld [wGroupData], a
    xor a
    ld [wC1HeldItem], a
    call InitC1Absent
    ret

; Fill D bytes at HL with A, preserving the original zero-count wrap.
FillC1Bytes:


Call_001_6c8e:
jr_001_6c8e:
    ld [hl+], a
    dec d
    jr nz, FillC1Bytes

    ret
; END MODULE c1_start.asm
; BEGIN MODULE c1_filter.asm

; Store the masked item type and dispatch to its Case I list filter.
BuildC1Item:


    ld a, [wRoomType]
    and $7f
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemType
    add hl, bc
    ld [hl], a
    rst RST_00

; Types $00..$05 select these filters; $01 and $02 share the copy routine.
C1ItemCalls:
    dw CheckC1RoomItem
    dw CopyC1Item
    dw CopyC1Item
    dw CheckC1BitItem
    dw CheckC1ObjItem
    dw CheckC1MarkItem

; Set the result for an unrestricted entry or a visible object.
CheckListVisible:
    call ClearResult
    ld a, [wRoomVisId]
    cp $ff
    jr z, C1ListVisibleResult

    call ReadObjVisible
    ld a, [wStateResult]
    and $01
    jr z, C1ListVisibleReturn

; Set the result for an unrestricted or visible room-list entry.
C1ListVisibleResult:

jr_001_6cc6:
    call SetResult

; Return the room-list visibility result.
C1ListVisibleReturn:

jr_001_6cc9:
    ret

; Apply the original room-item exceptions before storing the item ID.
CheckC1RoomItem:


    ld a, [wRoomItem]
    cp C1TargetAceOfficeDoorShadow
    jr nz, C1FilterButlerItem

    ld a, [wSceneId]
    cp C1SceneAceOfficeDoorClosed
    jr z, C1FilterButlerItem

    jp SkipRoomItem

; Keep the butler target only in scene $7a, otherwise continue to the next exception.
C1FilterButlerItem:


jr_001_6cdb:
    ld a, [wRoomItem]
    cp C1TargetMansionButler
    jr nz, C1FilterRackItem

    ld a, [wSceneId]
    cp C1SceneMansionButlerKitchenClosed
    jr z, C1StoreRoomItem

    jp SkipRoomItem

; Skip the rack bottle target when its passage state is set.
C1FilterRackItem:


jr_001_6cec:
    ld a, [wRoomItem]
    cp C1TargetRackBottle
    jr nz, C1StoreRoomItem

    ld a, C1StateRackPassageOpen
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jr z, C1StoreRoomItem

    jp SkipRoomItem

; Copy the accepted room-item ID into the selected operation slot.
C1StoreRoomItem:


jr_001_6d02:
    ld a, [wRoomItem]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ret

; Copy the item ID into the current room-list slot.
CopyC1Item:


    ld a, [wRoomItem]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ret

; Skip entries whose first item-bitmap bit is set; store the remaining item ID.
CheckC1BitItem:


    ld a, [wRoomItem]
    push af
    srl a
    srl a
    srl a
    ldh [hRoomIndex], a
    pop af
    and $07
    ld [wRoomBit], a
    ld bc, wItemFlags
    ldh a, [hRoomIndex]
    ld l, a
    ldh a, [hRoomIndex+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a
    ld a, [wRoomBit]
    ldh [hRoomIndex], a
    xor a
    ldh [hRoomIndex+1], a
    ld a, d
    push af
    ld bc, BitMasks
    ldh a, [hRoomIndex]
    ld l, a
    ldh a, [hRoomIndex+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld b, a
    pop af
    and b
    jr z, C1StoreBitItem

    jp SkipRoomItem

; Store the item ID after its item-bitmap bit was found clear.
C1StoreBitItem:


jr_001_6d5f:
    ld a, [wRoomItem]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ret

; Apply scene exceptions and property-four bit zero before storing the item ID.
CheckC1ObjItem:


    ld a, [wRoomItem]
    cp C1PortableCoat
    jr z, C1ObjItemScene00

    cp C1PortableGun1
    jr nz, C1ObjItemPropertyCheck

; Keep the coat and gun one only in scene $00.
C1ObjItemScene00:

jr_001_6d7b:
    ld a, [wSceneId]
    cp C1SceneStartStallDoorClosed
    jr z, C1ObjItemPropertyCheck

    jp SkipRoomItem

; Test property-four bit zero for the candidate object-backed item.
C1ObjItemPropertyCheck:


jr_001_6d85:
    ld a, [wRoomItem]
    ldh [hRoomIndex], a
    ld bc, wProp4
    ldh a, [hRoomIndex]
    ld l, a
    ldh a, [hRoomIndex+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    and $01
    jr z, C1StoreObjItem

    jp SkipRoomItem

; Store the accepted object-backed item and preserve the original returned A value.
C1StoreObjItem:


jr_001_6d9c:
    ld d, a
    ldh a, [hRoomIndex]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ld a, d
    ret

; Apply the mark check and allow the car trunk only in scene $43.
CheckC1MarkItem:


    ld a, [wRoomItem]
    cp C1DoorIdCarTrunk
    jr z, C1TrunkMarkSceneCheck

    cp C1DoorIdBlueCabStanford
    jr z, C1FilterCabEntry

    cp C1DoorIdBlueCabBungalow
    jr z, C1FilterCabEntry

    cp C1DoorIdBlueCabOfficeBuilding
    jr z, C1FilterCabEntry

    cp C1DoorIdBlueCabEstate
    jr z, C1FilterCabEntry

    cp C1DoorIdYellowCabStanford
    jr z, C1FilterCabEntry

    cp C1DoorIdYellowCabBungalow
    jr z, C1FilterCabEntry

    cp C1DoorIdYellowCabOfficeBuilding
    jr z, C1FilterCabEntry

    cp C1DoorIdYellowCabEstate
    jr nz, C1StoreMarkItem

; Apply cab-color visibility before keeping the selected cab-entry item.
C1FilterCabEntry:
C1FilterSpecialMark:

jr_001_6dd5:
    call CheckC1CabColorHidden
    ld a, [wStateResult]
    and $01
    jr z, C1StoreMarkItem

    jp SkipRoomItem

; Store the accepted passage item ID in the selected operation slot.
C1StoreMarkItem:


jr_001_6de2:
    ld a, [wRoomItem]
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wItemId
    add hl, bc
    ld [hl], a
    ret

; Keep the car trunk target only in scene $43.
C1TrunkMarkSceneCheck:


jr_001_6df3:
    ld a, [wSceneId]
    cp C1SceneCarTrunkClosed
    jr z, C1StoreMarkItem

    jp SkipRoomItem
; END MODULE c1_filter.asm
; BEGIN MODULE c1_after_fx.asm

; Fade to the effect UI, mark the case-one exit, show the regional text sequence with its original waits, and fade to white.
ShowC1AfterFx:


    call FadeToWhite
    xor a
    call PlayAudio
    call LoadC1FxUi
    call FadeFromWhite
    ld a, $ff
    ld [wC1Exit], a
    ld a, $3c
    call WaitTicks
    ld a, $00
    ld [wTextCol], a
    ld a, $02
    ld [wTextRow], a
    xor a
    ld [wTextFast], a
    ld [wTextStartX], a
    ld a, $06
    call ShowUiText
    ld a, $f0
    call WaitTicks
    call ClearUiText
    ld a, $00
    ld [wTextCol], a
    ld a, $02
    ld [wTextRow], a
    ld a, $07
    call ShowUiText
    ld a, $f0
    call WaitTicks
    call ClearUiText
    ld a, $00
    ld [wTextCol], a
    ld a, $02
    ld [wTextRow], a
    ld a, $0b
    call ShowUiText
    ld a, $f0
    call WaitTicks
    call ClearUiText
    ld a, $00
    ld [wTextCol], a
    ld a, $02
    ld [wTextRow], a
    ld a, $0c
    call ShowUiText
    ld a, $f0
    call WaitTicks
    call ClearUiText
    ld a, $00
    ld [wTextCol], a
    ld a, $02
    ld [wTextRow], a
    ld a, $0d
    call ShowUiText
    ld a, $f0
    call WaitTicks
    ld a, $f0
    call WaitTicks
    call FadeToWhite
    ret

; Load the blank text map and closing OBJ palette with the LCD paused, then restore it and blank OAM.
LoadC1FxUi:


Call_001_6e94:
    call RequestTimer
    call DisableLcd
    ld a, UiMapIdBlankTextPanel
    call ReadUiMap
    ld a, UiPalIdCase1ClosingObjects
    call StageUiObjPal
    call StopTimer
    call RestoreLcd
    call BlankOam
    ret
; END MODULE c1_after_fx.asm
; BEGIN MODULE text_ui.asm

; Select a case-one UI text pointer by A, set the text origin and height, and run the normal text loop.
ShowUiText:


Call_001_6eae:
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C1ListTexts
    add hl, bc
    ld a, [hl+]
    ld [wTextPtr], a
    ld a, [hl]
    ld [wTextPtr+1], a
    xor a
    ld [wTextOriginX], a
    ld [wTextOriginY], a
    ld a, $10
    ld [wTextHeight], a
    call SetTextMode1
    call DrawRoomObjs
    call SubmitOam
    call ReadTextLoop
    ret
; END MODULE text_ui.asm
; BEGIN MODULE text_ui_clear.asm

; Clear UI text cell by cell, retaining the initial column offset and regional row step.
ClearUiText:


Call_001_6ed7:
    ld a, $01
    ld [wClearCellX], a
    ld [wClearCellY], a

; Queue the next regional blank glyph at the current text-cell coordinates.
ClearUiTextNextCell:
jr_001_6edf:
    ld a, [wClearCellY]
    ld l, a
    ld h, $00
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    add hl, hl
    ld de, _SCRN0
    add hl, de
    ld a, [wClearCellX]
    ld e, a
    ld d, $00
    add hl, de
    ld c, l
    ld b, h
    ld hl, UiBlankGlyph
    call QueueTileRect
    call SubmitMapQueue
    ld a, [wClearCellX]
    inc a
    cp $13
    jr nz, ClearUiTextStoreColumn

    ld a, [wClearCellY]
    inc a
    inc a
    cp $11
    ret z

    ld [wClearCellY], a
    xor a

; Store the advanced or reset column before clearing the next UI cell.
ClearUiTextStoreColumn:
jr_001_6f14:
    ld [wClearCellX], a
    jr ClearUiTextNextCell

; Width, height, blank tile(s).
UiBlankGlyph:
    db $01, $02, $7f, $7f
; END MODULE text_ui_clear.asm
INCLUDE "list_labels.asm"
; BEGIN MODULE list_text_tbl.asm

; Case-one labels: sixteen pointers. Case-two labels: thirty-four pointers.
C1ListTexts:
    dw C1Lbl00
    dw C1Lbl01
    dw C1Lbl02
    dw C1Lbl03
    dw C1Lbl04
    dw C1Lbl05
    dw C1Lbl06
    dw C1Lbl07
    dw C1Lbl08
    dw C1Lbl09
    dw C1Lbl0a
    dw C1Lbl0b
    dw C1Lbl0c
    dw C1Lbl0d
    dw C1Lbl0e
    dw C1Lbl0f
; All Case II labels use END; their mode-two reader returns in mode one.
C2ListTexts:
    dw C2Lbl00
    dw C2Lbl01
    dw C2ListCashLabel
    dw C2ListQuartersLabel
    dw C2ListBulletsLabel
    dw C2ListCellsLabel
    dw C2ListChipsLabel
    dw C2Lbl07
    dw C2Lbl08
    dw C2Lbl09
    dw C2Lbl0a
    dw C2Lbl0b
    dw C2Lbl0c
    dw C2Lbl0d
    dw C2Lbl0e
    dw C2Lbl0f
    dw C2Lbl10
    dw C2Lbl11
    dw C2Lbl12
    dw C2Lbl13
    dw C2Lbl14
    dw C2Lbl15
    dw C2Lbl16
    dw C2Lbl17
    dw C2Lbl18
    dw C2Lbl19
    dw C2Lbl1a
    dw C2Lbl1b
    dw C2Lbl1c
    dw C2Lbl1d
    dw C2Lbl1e
    dw C2Lbl1f
    dw C2Lbl20
    dw C2Lbl21
; END MODULE list_text_tbl.asm

; Original zero-filled bank tail.
Bank1Pad:
    ds $0df2, $00

; End of the original bank.
