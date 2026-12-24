; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (USA).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $003", ROMX[$4000], BANK[$3]

; BEGIN MODULE c2_start.asm

; Reload the HUD and current Case II view; show opening messages only for resume marker zero.
; Resumed setup also invalidates graphics caches and re-applies initial state bits.
InitC2View:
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
    call FadeOut
    call RequestTimer
    call DisableLcd
    ld a, UiMapIdGameHud
    call ReadUiMap
    call LoadBaseGfx
    call StopTimer
    call RestoreLcd
    call BlankOam
    call DrawC2Marks
    call RefreshLists
    call InitC2Bits
    call PickC2Scene
    call LoadC2Pal
    call DrawCursorObjs
    call SubmitOam
    call BuildObjList
    call RedrawScene
    call FadeIn
    ld hl, wRoomObjPtr
    ld d, $18
    ld a, $ff
    call FillC2Bytes
    ld a, $ff
    ld hl, wListSel
    ld [hl+], a
    ld [hl], a
    ld a, [wCaseResume]
    cp CaseStartNewMarker
    jr nz, C2ViewFinishInit

    xor a
    call ShowMsg0 ; Message Text12Message00: YOU AWAKE FROM A / GROGGY STUPOR...[PAGE] / THE THROBBING PAINFROM THE BACK OF / YOUR...
    ld a, $0d
    ld [wFxId], a
    call SaveC2Effect
    ld a, $0a
    call PlayAudio
    ld a, $78
    call WaitTicks
    ld a, $01
    call ShowMsg0 ; Message Text12Message01: YOU WERE ABDUCTED / IN CHICAGO BY TWO / THUGS WHO BROUGHT / YOU TO THE / NOTORIOUS LA...
    ld a, $3c
    call WaitTicks
    xor a
    ld [wFxId], a
    call ShowC2Effect
    ld a, $78
    call WaitTicks
    ld a, $02
    call ShowMsg0 ; Message Text12Message02: SINCE YOU WERE THELAST ONE TO DEAL / WITH SIEGEL, / MALONE FIGURED YOUWERE THE ONE WH...
    ld a, $3c
    call WaitTicks
    call RestoreC2Effect
    call RoomCueCall
    ld a, $03
    call ShowMsg0 ; Message Text12Message03: YOU STAND UP / SHAKILY, AND / WONDER WHERE THAT / MONEY COULD BE![END]

; Finish view setup after either the opening sequence or a resumed view.
C2ViewFinishInit:
jr_003_40a8:
    ld a, CaseViewReadyMarker
    ld [wCaseResume], a
    xor a
    ld [wInputSel], a
    ld a, $a0
    call SetStateBit
    ld a, $a3
    call SetStateBit
    ret

; Counter bytes, item flags and list-end row rely on the earlier StartC2Game clear.
; Initialize Case II scene, room, object, selection, and original case-specific state fields.
InitC2Data:


    ld a, $ff
    ld d, $20
    ld hl, wScriptPtr
    call FillC2Bytes
    xor a
    ld [wInputSel], a
    xor a
    ld [wSceneId], a
    ld [wRoomId], a
    ld a, $02
    ld [wChangeMode], a
    ld [wListMax], a
    ld a, $ff
    ld [wOpClass], a
    ld [wSelAction], a
    ld [wActionCode], a
    ld hl, wItemType
    ld d, $20
    call FillC2Bytes
    ld hl, wObjPresent
    ld d, $18
    call FillC2Bytes
    ld hl, wListBase
    ld d, $59
    call FillC2Bytes
    ld hl, wPending
    ld d, $0c
    call FillC2Bytes
    ld hl, wGroupData
    ld d, $20
    call FillC2Bytes
    xor a
    ld [wC2Washer], a
    ld [wC2Trash1], a
    ld [wC2Trash2], a
    ld [wC2Desk], a
    ld hl, wObjVisible
    ld d, $18
    call FillC2Bytes
    call InitC2Visible
    ret

; Fill D bytes at HL with A, preserving the original zero-count wrap.
FillC2Bytes:


Call_003_4125:
jr_003_4125:
    ld [hl+], a
    dec d
    jr nz, FillC2Bytes

    ret
; END MODULE c2_start.asm
INCLUDE "c2_flags.asm"
; BEGIN MODULE c2_scene.asm

Call_003_41ee:
; Update room state and select its visual scene; special scenes retain their current ID.
PickC2Scene:
    call BuildC2Scene
    ld a, [wCaseResume]
    cp CaseStartLoadedMarker
    jr nz, C2SceneSelectVariant

    ld a, [wSceneId]
    cp SceneConductor1
    jr z, C2SceneCheckTrainPass

    cp SceneConductor2
    jr nz, C2SceneSelectVariant

; Retain on ReadTrainPass Z, including its unmatched-room return; then show the conductor.
C2SceneCheckTrainPass:
jr_003_4203:
    call ReadTrainPass
    jr nz, C2SceneSelectVariant

    ld a, C2VisIdTrainConductor
    call SetObjVisible
    jr C2SceneReturn

; Read the visual scene selected by the room and variant index.
C2SceneSelectVariant:
jr_003_420f:
    ld a, [wRoomId]
    ld l, a
    ld h, $00
    add hl, hl
    ld de, C2SceneRefs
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

; Return after choosing or retaining the scene.
C2SceneReturn:
jr_003_4235:
    ret


; Build the scene-list offset and map patch list from room state records.
BuildC2Scene:
Call_003_4236:
    call ReadC2Room
    ld b, $09
    ld a, C2PatchListEnd
    ld hl, wPatchList

; Fill the next patch-list slot with the terminator.
C2SceneClearNextPatch:
jr_003_4240:
    ld [hl+], a
    dec b
    jr nz, C2SceneClearNextPatch

    xor a
    ld [wSceneVariant], a
    ld bc, $0000

; Continue building scene variants and patch entries from the current room record.
ScanC2Patch:

Jump_003_424b:
jr_003_424b:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl]
    cp C2RoomRecordEnd
    ret z

    call GroupC2Patch
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    inc hl
    inc hl
    ld a, [hl]
    ld [wPatchId], a
    cp C2PatchListEnd
    ret z

    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    ld a, [hl]
    push bc
    call ReadStateBit
    pop bc
    ld a, [wStateResult]
    and $01
    jr z, C2SceneStorePatch

    ld a, [wPatchId]
    inc a
    ld [wPatchId], a
    ld a, [wSceneVariant]
    ld hl, BitMasks
    add hl, bc
    add [hl]
    ld [wSceneVariant], a

; Store the selected patch ID for this room record.
C2SceneStorePatch:
jr_003_4294:
    ld a, [wPatchId]
    ld hl, wPatchList
    add hl, bc
    ld [hl], a
    call NextC2State
    inc c
    jr ScanC2Patch

    ret


; Combine adjacent records sharing a patch base; grouped records bypass the single-bit path.
GroupC2Patch:
Call_003_42a3:
    push hl
    push de
    push bc
    xor a
    ld [wPatchBits], a
    ld de, $0000

; Accumulate state bits from adjacent grouped patch records.
C2SceneGroupNext:
jr_003_42ad:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    ld a, [hl]
    call ReadStateBit
    ld a, [wStateResult]
    and $01
    jr z, C2SceneCheckGroupEnd

    ld a, [wPatchBits]
    ld hl, BitMasks
    add hl, de
    add [hl]
    ld [wPatchBits], a

; Check whether the next record continues the patch group.
C2SceneCheckGroupEnd:
jr_003_42cc:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    inc hl
    inc hl
    inc hl
    ld a, [hl-]
    cp C2RoomRecordEnd
    jr z, C2SceneFinishGroup

    ld a, [hl+]
    cp C2PatchListEnd
    jr z, C2SceneFinishGroup

    ld [wPatchBase], a
    inc hl
    inc hl
    inc hl
    cp [hl]
    jr nz, C2SceneFinishGroup

    inc e
    call NextC2State
    jr C2SceneGroupNext

; Return for a single record or prepare the grouped patch ID.
C2SceneFinishGroup:
jr_003_42f1:
    ld a, e
    cp $00
    jr nz, C2SceneStoreGroupedPatch

    ld [wPatchBits], a
    pop bc
    pop de
    pop hl
    ret


; Store the grouped patch ID and resume outer record scanning.
C2SceneStoreGroupedPatch:
jr_003_42fd:
    call NextC2State
    ld a, [wPatchBase]
    ld c, a
    ld a, [wPatchBits]
    add c
    ld hl, wPatchList
    pop bc
    add hl, bc
    ld [hl], a
    inc c
    pop de
    pop hl
    ; Discard this call's return address and resume the outer record loop.
    pop af
    jp ScanC2Patch
; END MODULE c2_scene.asm
; BEGIN MODULE c2_views.asm

; IDs $00..$a0 select 52 shared scene-list starts.
C2SceneRefs:
    dw C2View00
    dw C2View01
    dw C2View02
    dw C2View03
    dw C2View04
    dw C2View05
    dw C2View06
    dw C2View07
    dw C2View07
    dw C2View07
    dw C2View07
    dw C2View0B
    dw C2View0C
    dw C2View0D
    dw C2View0E
    dw C2View0F
    dw C2View10
    dw C2View11
    dw C2View06
    dw C2View13
    dw C2View14
    dw C2View15
    dw C2View16
    dw C2View17
    dw C2View17
    dw C2View17
    dw C2View17
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    dw C2View1B
    dw C2View1C
    db LOW(C2View1B)
jr_003_4368:
    db HIGH(C2View1B)
    dw C2View1C
    dw C2View2B
    dw C2View2C
    dw C2View2C
    dw C2View2C
    dw C2View2C
    dw C2View30
    dw C2View31
    dw C2View32
    dw C2View33
    dw C2View34
    db LOW(C2View35)
jr_003_4380:
    db HIGH(C2View35)
    dw C2View36
    dw C2View37
    dw C2View38
    dw C2View39
    dw C2View3A
    dw C2View3B
    dw C2View3C
    dw C2View3D
    dw C2View3E
    dw C2View3F
    dw C2View40
    dw C2View41
    dw C2View42
    dw C2View43
    dw C2View44
    dw C2View45
    dw C2View0D
    dw C2View47
    dw C2View48
    dw C2View49
    dw C2View4A
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View06
    dw C2View31
    dw C2View31
    dw C2View31
    dw C2View31
    dw C2View06
    dw C2View63
    dw C2View63
    dw C2View65
    dw C2View06
    dw C2View63
    dw C2View65
    dw C2View06
    dw C2View63
    dw C2View65
    dw C2View06
    dw C2View63
    db LOW(C2View65)
jr_003_43f2:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_43f6:
    db HIGH(C2View63)
    db LOW(C2View65)
jr_003_43f8:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_43fc:
    db HIGH(C2View63)
    db LOW(C2View65)
jr_003_43fe:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_4402:
    db HIGH(C2View63)
    db LOW(C2View63)
jr_003_4404:
    db HIGH(C2View63)
    db LOW(C2View65)
jr_003_4406:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_440a:
    db HIGH(C2View63)
    db LOW(C2View65)
jr_003_440c:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_4410:
    db HIGH(C2View63)
    db LOW(C2View65)
jr_003_4412:
    db HIGH(C2View65)
    dw C2View06
    db LOW(C2View63)
jr_003_4416:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    dw C2View63
    dw C2View65
    dw C2View06
    dw C2View63
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_4428:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_442e:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_4434:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_443a:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_4440:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    db LOW(C2View63)
jr_003_4446:
    db HIGH(C2View63)
    dw C2View65
    dw C2View06
    dw C2View63
    db LOW(C2View65)
jr_003_444e:
    db HIGH(C2View65)
    dw C2View06
    dw C2View63
    db LOW(C2View65)
jr_003_4454:
    db HIGH(C2View65)
    dw C2View06

C2View00:
    db C2SceneVegasBath, C2SceneVegasBath

C2View01:
    db C2SceneVegasBedroom, C2SceneVegasBedroom

C2View02:
    db C2SceneVegasCasinoHall, C2SceneVegasCasinoHall, C2SceneVegasCasinoHall, C2SceneVegasCasinoHall

C2View03:
    db C2SceneVegasLobby
jr_003_4460:
    db C2SceneVegasLobby

C2View04:
    db C2SceneVegasCashier

C2View05:
    db C2SceneVegasBlackjack, C2SceneVegasBlackjack

C2View07:
    db C2SceneVegasElevator, C2SceneVegasElevator

C2View0B:
jr_003_4466:
    db C2SceneVegasSecondFloorHall

C2View0C:
    db C2SceneVegasThirdFloorHall, C2SceneVegasThirdFloorHall

C2View0D:
    db C2SceneLaundryHamper, C2SceneLaundryHamper

C2View0E:
    db C2SceneVegasFourthFloorHall
jr_003_446c:
    db C2SceneVegasFourthFloorHall, C2SceneVegasFourthFloorHall, C2SceneVegasFourthFloorHall

C2View0F:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice
jr_003_4472:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice
jr_003_4478:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice
jr_003_447e:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice
jr_003_4484:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice
jr_003_448a:
    db C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice, C2SceneVentiniOffice

C2View10:
    db C2SceneMaloneOffice
jr_003_4490:
    db C2SceneMaloneOffice, C2SceneMaloneOffice, C2SceneMaloneOffice, C2SceneMaloneOffice, C2SceneMaloneOffice, C2SceneMaloneOffice
jr_003_4496:
    db C2SceneMaloneOffice

C2View11:
    db SceneLuckyDoor, SceneLuckyDoor, SceneLuckyDoor, SceneLuckyDoor

C2View13:
    db SceneCleaners
jr_003_449c:
    db SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners, SceneCleaners

C2View14:
    db C2SceneVegasStationFront, C2SceneVegasStationFront, C2SceneVegasStationFront, C2SceneVegasStationFront

C2View15:
    db C2SceneVegasWaitingHall

C2View16:
    db C2SceneVegasLuggageClaim

C2View17:
    db C2SceneVegasPlatformNoTrain, C2SceneVegasPlatformNoTrain, C2SceneVegasPlatformTrain, C2SceneVegasPlatformTrain

C2View1C:
    db C2SceneTrainPassengerCarB, C2SceneTrainPassengerCarB, SceneConductor2, SceneConductor2

C2View1B:
    db C2SceneTrainPassengerCarA, SceneConductor1

C2View2B:
    db C2SceneChicagoWaitingHall, C2SceneChicagoWaitingHall

C2View2C:
    db C2SceneChicagoPlatformNoTrain, C2SceneChicagoPlatformNoTrain, C2SceneChicagoPlatformTrain, C2SceneChicagoPlatformTrain

C2View30:
    db C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront, C2SceneChicagoStationFront

C2View31:
    db C2SceneCabInterior, C2SceneCabInterior

C2View32:
    db C2SceneAdisonApartmentFront, C2SceneAdisonApartmentFront, C2SceneAdisonApartmentFront, C2SceneAdisonApartmentFront

C2View33:
jr_003_44cf:
    db C2SceneAdisonHallway, C2SceneAdisonHallway

C2View34:
    db C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment, C2SceneAdisonApartment

C2View35:
    db C2SceneJoeFront, C2SceneJoeFront, C2SceneJoeFront, C2SceneJoeFront

C2View36:
    db C2SceneJoeAlley

C2View37:
    db C2SceneJoeFireEscape

C2View38:
    db C2SceneJoeOffice, C2SceneJoeOffice

C2View39:
    db C2SceneJoeRearAlley, C2SceneJoeRearAlley

C2View3A:
    db C2SceneJoeRearHallway, C2SceneJoeRearHallway

C2View3B:
    db C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar, C2SceneJoeBar

C2View3C:
    db C2SceneJoeCellar, C2SceneJoeCellar

C2View3D:
    db C2SceneJoeChamber, C2SceneJoeChamber
jr_003_44f1:
    db C2SceneJoeChamber, C2SceneJoeChamber

C2View3E:
    db C2SceneJoeCasino, C2SceneJoeCasino

C2View3F:
    db C2SceneJoeUpstairsHallway

C2View40:
    db C2ScenePoliceStationFront, C2ScenePoliceStationFront

C2View41:
    db C2SceneSugarApartmentFront

C2View42:
    db C2SceneSugarApartment, C2SceneSugarApartment, C2SceneSugarApartment, C2SceneSugarApartment

C2View43:
    db C2SceneMorgueFront, C2SceneMorgueFront, C2SceneMorgueFront, C2SceneMorgueFront

C2View44:
    db C2SceneMorgueReception, C2SceneMorgueReception, C2SceneMorgueReception, C2SceneMorgueReception

C2View45:
    db C2SceneMorgueColdRoom, C2SceneMorgueColdRoom, C2SceneMorgueColdRoom, C2SceneMorgueColdRoom

C2View47:
    db C2SceneLaundry, C2SceneLaundry

C2View48:
    db C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway
    db C2SceneCleanersHallway, C2SceneCleanersHallway
jr_003_451d:
    db C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway, C2SceneCleanersHallway
    db C2SceneCleanersHallway, C2SceneCleanersHallway

C2View49:
jr_003_452f:
    db C2SceneOuterOffice, C2SceneOuterOffice
jr_003_4531:
    db C2SceneOuterOffice, C2SceneOuterOffice, C2SceneOuterOffice, C2SceneOuterOffice, C2SceneOuterOffice, C2SceneOuterOffice

C2View4A:
    db C2SceneSecretOffice

C2View06:
    db C2SceneDesertPalms

C2View63:
    db C2SceneDesertShrubs

C2View65:
    db C2SceneDesertTree
; END MODULE c2_views.asm
; BEGIN MODULE c2_marks.asm

; Save the HRAM work index, draw Case II room marks, then restore the index.
DrawC2Marks:

Call_003_453b:
    push af
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    pop af
    push hl
    call DoC2Marks

; Restore the saved mark-work index after drawing.
C2MarksRestoreIndex:
jr_003_4547:
    pop hl
    push af
    ld a, l
    ldh [hChangePos], a
    ld a, h
    ldh [hChangePos+1], a
    pop af
    ret

; Read four-byte room records; skip markless cells and queue eligible marks until $ff.
DoC2Marks:


Call_003_4551:
    call ReadC2Room

; Read the next four-byte room mark record.
C2MarksNextRecord:
jr_003_4554:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl+]
    cp C2RoomRecordEnd
    ret z

    cp C2RoomCellNoMark
    jr z, C2MarksAdvanceRecord

    call HideC2Mark
    ld a, [wStateResult]
    and $01
    jr nz, C2MarksAdvanceRecord

    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl]
    and $7f
    call C2MarkPos
    ld hl, C2MarkTile
    call QueueTileRect

; Advance four bytes to the next room mark record.
C2MarksAdvanceRecord:
jr_003_4582:
    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    inc bc
    inc bc
    inc bc
    inc bc
    ld a, c
    ld [wRoomDataPtr], a
    ld a, b
    ld [wRoomDataPtr+1], a
    jr C2MarksNextRecord

; For conditional records, map the second byte to an object flag; result bit 0 means hidden.
HideC2Mark:

Call_003_4598:
    call ClearResult
    xor a
    ldh [hChangePos], a
    ldh [hChangePos+1], a
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl]
    bit 7, a
    ret z

; Read the ID after the indexed room cell and test its mapped object flag.
C2MarkCond:

Call_003_45ac:
    ldh a, [hChangePos]
    inc a
    ldh [hChangePos], a
    ld l, a
    ld h, $00
    ld a, [wRoomDataPtr]
    ld c, a
    ld a, [wRoomDataPtr+1]
    ld b, a
    add hl, bc
    ld a, [hl]
    ld [wC2MarkId], a
    ld e, a
    ld d, a
    ld a, $00
    ldh [hChangePos], a
    ld a, $00
    ldh [hChangePos+1], a
    ld a, d

; Search the mark-condition table for the current ID.
C2MarkFindCondition:
jr_003_45cc:
    ld bc, C2MarkTests
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wC2MarkTest], a
    cp e
    jr nz, C2MarkNextCondition

    ld bc, C2MarkTests+1
    ldh a, [hChangePos]
    ld l, a
    ldh a, [hChangePos+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jp z, SetResult

    jp ClearResult


; Advance to the next mark-condition pair.
C2MarkNextCondition:
jr_003_45f6:
    ldh a, [hChangePos]
    inc a
    inc a
    ldh [hChangePos], a
    jr C2MarkFindCondition

C2MarkTests:
    db C2TargetVegasHamperLid, C2VegasHamperMarkRevealed
    db C2StateTrain6BoardingDoorOpen, C2Train6AccessEnabled
    db C2StateTrain6DestinationDoorOpen, C2Train6AccessEnabled
    db C2StateTrain7BoardingDoorOpen, C2Train7AccessEnabled
    db C2StateTrain7DestinationDoorOpen, C2Train7AccessEnabled
    db C2StateTrain8BoardingDoorOpen, C2Train8AccessEnabled
    db C2StateTrain8DestinationDoorOpen, C2Train8AccessEnabled
    db C2StateTrain9BoardingDoorOpen, C2Train9AccessEnabled
    db C2StateTrain9DestinationDoorOpen, C2Train9AccessEnabled
    db C2StateTrain2BoardingDoorOpen, C2Train2AccessEnabled
    db C2StateTrain2DestinationDoorOpen, C2Train2AccessEnabled
    db C2StateTrain3BoardingDoorOpen, C2Train3AccessEnabled
    db C2StateTrain3DestinationDoorOpen, C2Train3AccessEnabled
    db C2StateTrain4BoardingDoorOpen, C2Train4AccessEnabled
    db C2StateTrain4DestinationDoorOpen, C2Train4AccessEnabled
    db C2StateTrain5BoardingDoorOpen, C2Train5AccessEnabled
    db C2StateTrain5DestinationDoorOpen, C2Train5AccessEnabled
    db C2StateJoeShelvesOpen, C2ShelvesOpen
    db C2StateOuterOfficeSecretDoorOpen, C2Bullseye

; Return BC=$98cf plus row*32 and column decoded from A; preserve HL.
C2MarkPos:

Call_003_4624:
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

; Combine the decoded row and column into a map address.
C2MarkFinishPosition:
jr_003_4633:
    or l
    ld l, a
    ld bc, $98cf
    add hl, bc
    ld c, l
    ld b, h
    pop hl
    ret
; END MODULE c2_marks.asm
INCLUDE "c2_room.asm"
; BEGIN MODULE c2_room_fx.asm
; Match previous-room records for the scene effect; use $06 if none match.
PickC2Fx:
    call ReadC2Prev
    ld bc, wItemId
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld d, a

; Scan previous-room four-byte records for the selected object, ignoring its high marker bit.
ScanC2FxRows:

jr_003_4c7b:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    ld a, [hl+]
    cp C2RoomRecordEnd
    jr z, DefaultC2RoomFx

    ld a, [hl+]
    and $7f
    cp d
    jr z, SetC2RoomFx

    call NextC2State
    jr ScanC2FxRows

; Store the matching room record effect byte in scene effect state.
SetC2RoomFx:

jr_003_4c93:
    ld a, [hl]
    ld [wSceneFx], a
    ret

; Select scene effect six when the previous room has no matching object record.
DefaultC2RoomFx:


jr_003_4c98:
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    ret


; Advance the room record pointer by four bytes.
NextC2State:
Call_003_4c9e:
    push hl
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
    inc hl
    inc hl
    inc hl
    ld a, l
    ld [wRoomDataPtr], a
    ld a, h
    ld [wRoomDataPtr+1], a
    pop hl
    ret
; END MODULE c2_room_fx.asm
; BEGIN MODULE c2_cab.asm

; Match a packed cab menu code to one of the five destination rooms.
PickCabStop:
PickC2Room:


    ld bc, $0000
    ld a, [hl]
    ld hl, CabPickKeys
    ld d, CabStops

; Compare the selected menu code with the next cab key.
FindCabKey:

jr_003_4cbe:
    cp [hl]
    jr z, CheckCabStop

    inc hl
    inc c
    dec d
    jr nz, FindCabKey

    ld a, [wListPick]
    sub InputSelListFirst
    ld [wListMarkRow], a
    call ClearListMarkCall
    call WaitFrame
    ret

; Read the matching destination and compare it with the current room.
CheckCabStop:


jr_003_4cd5:
    ld hl, CabPickRooms
    add hl, bc
    ld a, [hl]
    ld hl, wRoomId
    cp [hl]
    jr z, CabAlreadyHere

    push af
    ld a, [wRoomId]
    cp CabAtChicago
    jr nz, SetCabRoom

    ld a, C2NewsBoth
    call ReadObjFlag
    jr z, SetCabRoom

    ld a, C2NewsLeft
    call SetObjFlag

; Restore the selected destination, set the room, and finish the ride.
SetCabRoom:

jr_003_4cf4:
    pop af
    ld [wRoomId], a
    call FinishCabRide
    ret

; Let Gabby point out that the selected destination is the current stop, then restore the text lists.
CabAlreadyHere:


jr_003_4cfc:
    ld a, $46
    call ShowMsg1 ; Message Text14Message46: GABBY LAUGHS AND / SAYS, "WELL TAKE ALOOK AROUND, ACE! / DAT'S WHERE WE ARENOW!"[END]
    call RestoreTextLists
    ret

; Play Gabby's departure and arrival messages around the original cab effect, then restore the lists.
FinishCabRide:
FinishC2Pick:


Call_003_4d05:
    call ResetObjScroll
    call MapPulse10Call
    ld a, $48
    call ShowMsg1 ; Message Text14Message48: "LEAVE IT TO ME, / ACE!" WITH THAT / GABBY DRIVES OFF.[END]
    call PlayCabRide
    ld a, $49
    call ShowMsg1 ; Message Text14Message49: A PEEL OF RUBBER, / SOME WICKED TURNS / AND A SCREECH OF / THE TIRES LATER...[END]
    ld a, $4a
    call ShowMsg1 ; Message Text14Message4A: GABBY STOPS THE / CAB WITH A JERK. / HE SMILES AS HE / SAYS, "HERE WE / ARE, ACE!"[END]
    call MapPulse10Call
    call RestoreTextLists
    ret

CabPickKeys:
C2PickKeys:
    db CabChicago
    db CabAdison
    db CabPeoria
    db CabCottage
    db CabMorgue

CabPickRooms:
C2PickRooms:
    db CabAtChicago
    db CabAtAdison
    db CabAtPeoria
    db CabAtCottage
    db CabAtMorgue

; Play the cab animation eight times; cue audio when the remaining counter reaches two.
PlayCabRide:
PlayC2PickFx:

Call_003_4d2e:
    ld c, CabRideLoops

; Reset the sprite position and play one cab animation.
CabRideLoop:

jr_003_4d30:
    ld a, $48
    ldh [hSpriteX], a
    ld a, $00
    ldh [hSpriteY], a
    push bc
    ld a, AnimCabRide
    call PlayBankAnim
    pop bc
    ld a, $02
    cp c
    jr nz, NextCabLoop

    ld a, $33
    call PlayAudio

; Count down the remaining cab animations.
NextCabLoop:

jr_003_4d49:
    dec c
    jr nz, CabRideLoop

    ret
; END MODULE c2_cab.asm
; BEGIN MODULE c2_train_ids.asm

; Return BC as the byte-sized current room minus TrainRoomBase, with B zero; no range check.
TrainRoomIndex:
C2RoomIndex:


Call_003_4d4d:
    ld a, [wRoomId]
    sub TrainRoomBase
    ld c, a
    ld b, $00
    ret

; Read the current train-room state ID used by the fare-view commands.
TrainRoomState:
C2RoomState:


    call TrainRoomIndex
    ld hl, TrainRoomStates
    add hl, bc
    ld a, [hl]
    ret

; Read effect $0b or $0c for the current passenger room.
TrainRoomFx:
C2RoomCode:


    call TrainRoomIndex
    ld hl, TrainRoomFxIds
    add hl, bc
    ld a, [hl]
    ret

; Read the platform room used when leaving the current passenger room.
TrainRoomExit:
C2RoomNext:


    call TrainRoomIndex
    ld hl, TrainExitRooms
    add hl, bc
    ld a, [hl]
    ret


; Read the current passenger room's boarding-door state ID through the original unchecked index.
ReadTrainBoardingDoorState:
TrainRoomStateA:
C2RoomStateA:


    call TrainRoomIndex
    ld hl, TrainBoardingDoorStateByRoom
    add hl, bc
    ld a, [hl]
    ret


; Read the current passenger room's destination-door state ID through the original unchecked index.
ReadTrainDestinationDoorState:
TrainRoomStateB:
C2RoomStateB:


    call TrainRoomIndex
    ld hl, TrainDestinationDoorStateByRoom
    add hl, bc
    ld a, [hl]
    ret

; Read the clearance flag shared by the two passenger rooms of the current train.
TrainPassFlag:
C2RoomFlag:


    call TrainRoomIndex
    ld hl, TrainRoomFlags
    add hl, bc
    ld a, [hl]
    ret
; END MODULE c2_train_ids.asm
; BEGIN MODULE chip_exchange.asm
; Start at zero and cap the purchase at the space left in the chip balance.
BuyChips:
    ld a, ChipBalanceMax
    ld hl, wChips
    sub [hl]
    cp ChipExchangeLimit
    jr c, ChipBuySetLimit

    ld a, ChipExchangeLimit

ChipBuySetLimit:
jr_003_4d98:
    ld [wChipLimit], a
    call ScriptHoldText
    ld a, $85
    call ShowMsg0 ; Message Text13Message05: THE WOMAN MUMBLES / SOMETHING.[END]
    xor a
    ld [wChipCount], a
    ld a, $35
    call ShowMsg3 ; Message Text18Message35: "A CHIP IS $5. / HOW MANY CHIPS / WOULD YOU LIKE, / SIR?" /    CHIPS:[NUM8_WRAM:C3C5]...
    call ChooseChipCount
    ld a, [wStateResult]
    and $01
    jr z, ChipBuyAttemptPurchase

    call ResumeTextUI
    ret

; Debit cash before crediting chips. Even a zero purchase checks the inventory flag.
ChipBuyAttemptPurchase:
jr_003_4dba:
    call CalcChipCost
    call SpendC2Cash
    ld a, [wStateResult]
    and $01
    jr z, ChipBuyInsufficientCash

    ld a, $37
    call ShowMsg3 ; Message Text18Message37: "THAT WILL BE A / TOTAL OF [NUM8_WRAM:A7C8] / DOLLARS.[PAGE] / THANK YOU VERY / MUCH ...
    call ResumeTextUI
    ld a, [wChipCount]
    ld hl, wChips
    add [hl]
    ld [hl], a
    call RefreshLists
    ld a, C2ListItemChips
    call ReadItemFlag
    ret nz

    ld a, C2ListItemChips
    ld [wArg0], a
    call AddItemList
    ret

ChipBuyInsufficientCash:
jr_003_4de9:
    ld a, $99
    call ShowMsg0 ; Message Text13Message19: "THAT'S NOT / ENOUGH, PAL."[END]
    call ResumeTextUI
    ret

; A confirms the current count, including zero. B sets the result to cancel.
ChooseChipCount:
Call_003_4df2:
    call WaitFrame

ChipCountPollInput:
jr_003_4df5:
    call ClearResult
    call PollJoy
    ld a, [wJoyPress]
    and PADF_A
    jr z, ChipCountCheckCancel

    ld a, $19
    call PlayAudio
    ret

ChipCountCheckCancel:
jr_003_4e08:
    ld a, [wJoyPress]
    and PADF_B
    jr z, ChipCountCheckDirection

    ld a, $2f
    call PlayAudio
    call SetResult
    ret

; Holding a direction repeats. Down or right takes priority over up or left.
ChipCountCheckDirection:
jr_003_4e18:
    ld a, [wJoyHeld]
    and PADF_DOWN | PADF_RIGHT
    jr nz, ChipCountIncrease

    ld a, [wJoyHeld]
    and PADF_UP | PADF_LEFT
    jr nz, ChipCountDecrease

    jr ChipCountPollInput

ChipCountIncrease:
jr_003_4e28:
    ld a, [wChipCount]
    ld hl, wChipLimit
    cp [hl]
    jr z, ChipCountPollInput

    inc a
    ld [wChipCount], a

; Only changes to the displayed count incur the repeat delay.
ShowChipCount:
jr_003_4e35:
    ld a, C2ListMarkChipCount
    ld [wListMark], a
    call ShowListText
    call SubmitMapQueue
    ld a, ChipRepeatTicks
    call WaitTicks
    jr ChipCountPollInput

ChipCountDecrease:
jr_003_4e47:
    ld a, [wChipCount]
    cp $01
    jr c, ChipCountPollInput

    dec a
    ld [wChipCount], a
    jr ShowChipCount

; Start at the maximum sale, limited by the chips Ace owns.
SellChips:
    ld a, ChipExchangeLimit
    ld [wChipCount], a
    ld a, [wChips]
    cp ChipExchangeLimit
    jr nc, ChipSellChooseCount

    ld [wChipCount], a

ChipSellChooseCount:
jr_003_4e63:
    ld a, [wChipCount]
    ld [wChipLimit], a
    ld a, $36
    call ShowMsg3 ; Message Text18Message36: "HOW MANY DO YOU / WANT TO CASH IN, / SIR?" /  /    CHIPS:[NUM8_WRAM:C3C5] /  / USE L...
    call ChooseChipCount
    ld a, [wStateResult]
    and $01
    ret nz

    call CalcChipCost
    ld a, $37
    call ShowMsg3 ; Message Text18Message37: "THAT WILL BE A / TOTAL OF [NUM8_WRAM:A7C8] / DOLLARS.[PAGE] / THANK YOU VERY / MUCH ...
    ld a, [wChips]
    ld hl, wChipCount
    sub [hl]
    ld [wChips], a
    ld a, [wArg0]
    call AddC2Cash
    call RefreshLists
    ret

; Both directions use the same price. wArg0 = 4 * count + count.
CalcChipCost:
Call_003_4e93:
    ld a, [wChipCount]
    add a
    add a
    ld hl, wChipCount
    add [hl]
    ld [wArg0], a
    ret
; END MODULE chip_exchange.asm
; BEGIN MODULE c2_item_map.asm

; Update the mapped category counter, derive its item flag ID, and retain the existing-item list branch.
MapC2ListItem:


    call ClearResult
    ld bc, wListPacked
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld e, a
    ld bc, $0000

; Compare the packed item with the next counted category.
C2ListMapNextKind:
jr_003_4eb2:
    ld hl, C2ListItemKinds
    add hl, bc
    ld a, [hl]
    cp $ff
    ret z

    cp e
    jr z, C2ListMapCountKind

    inc bc
    inc bc
    jr C2ListMapNextKind

; Update the matched category count and derive its item flag.
C2ListMapCountKind:
jr_003_4ec1:
    ld hl, C2ListItemKinds+1
    add hl, bc
    ld a, [hl]
    push bc
    call CountC2Item
    pop bc
    ld hl, C2ListItemKinds+1
    add hl, bc
    ld a, [hl]
    cp C2ItemKindTenDollars
    jr z, C2ListMapCheckExisting

    dec a

; Check whether the aggregate item is already registered.
; New-item slot update: replace packed byte; decoded value and operation ID stay loose here.
C2ListMapCheckExisting:
jr_003_4ed5:
    push af
    call ReadItemFlag
    jr nz, C2ListMapRefreshExisting

    pop af
    ld b, a
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    ld a, b
    ld bc, wListPacked
    add hl, bc
    ld [hl], a
    call SetItemFlag
    ret


; Refresh using the retained search group; set success after return even if the search missed.
C2ListMapRefreshExisting:
jr_003_4eed:
    pop af
    ld [wFindListValue], a
    call FindListValue
    ld a, [wFoundGroup]
    ld [wOpByte], a
    call RefreshListMode
    call SetResult
    ret

; Dispatch category zero to four to the original counter update.
CountC2Item:


Call_003_4f01:
    rst RST_00

C2ItemCounters:
    dw AddC2Ten
    dw AddC2Dollar
    dw AddC2Quarter
    dw AddC2Bullet
    dw AddC2Cell

; Add ten dollars to Case II cash.
AddC2Ten:
AddC2Word10:
    ld a, $0a

; Add A to Case II cash with carry into the high byte.
AddC2Cash:
AddC2Word:

Call_003_4f0e:
jr_003_4f0e:
    ld hl, wC2Cash
    add [hl]
    ld [hl+], a
    ld a, [hl]
    adc $00
    ld [hl], a
    ret

; Add one dollar to Case II cash.
AddC2Dollar:
AddC2Word1:


    ld a, $01
    jr AddC2Cash

; Add one Case II quarter with byte wrap.
AddC2Quarter:
IncC2Count0:

    ld a, [wC2Quarters]
    inc a
    ld [wC2Quarters], a
    ret

; Add one Case II bullet to the inventory count with byte wrap.
AddC2Bullet:
IncC2Count1:


    ld a, [wC2Bullets]
    inc a
    ld [wC2Bullets], a
    ret

; Add one Case II battery with byte wrap.
AddC2Cell:
IncC2Count2:


    ld a, [wC2Cells]
    inc a
    ld [wC2Cells], a
    ret
; END MODULE c2_item_map.asm
; BEGIN MODULE c2_bullets.asm

; Load one inventory round into the first empty chamber: clear its flag and decrement the inventory count.
; Refresh the selected list mode and retain both failure messages.
UseC2Bullet:


    ld a, [wC2Bullets]
    cp $00
    jr nz, C2BulletUseReady

    ld a, $2d
    call ShowMsg0 ; Message Text12Message2D: WHAT ARE YOU / DOING...?[END]
    call ClearResult
    ret


; With inventory available, scan for a set chamber flag (empty chamber).
; On loading success, inventory is reread after the message; no result setter follows the final refresh.
C2BulletUseReady:
jr_003_4f44:
    ld hl, C2BulletIds

; Scan the six chamber flags for the first set bit, then clear it to load that chamber.
C2BulletFindLoaded:
jr_003_4f47:
    ld a, [hl+]
    cp $ff
    jr z, C2BulletNoLoaded

    call ReadItemFlag
    jr z, C2BulletFindLoaded

    dec hl
    ld a, [hl]
    call ClearItemFlag
    ld a, $8e
    call ShowMsg1 ; Message Text15Message0E: YOU LOAD THE GUN.[END]
    call SetResult
    ld a, [wC2Bullets]
    dec a
    ld [wC2Bullets], a
    ld bc, wSelMode
    ldh a, [hItemSlot]
    ld l, a
    ldh a, [hItemSlot+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ld [wOpByte], a
    call RefreshListMode
    ret


; All six chamber flags are clear: the gun is already fully loaded.
C2BulletNoLoaded:
jr_003_4f77:
    ld a, $8f
    call ShowMsg1 ; Message Text15Message0F: THERE ARE ONLY 6 / CHAMBERS IN A .38![END]
    call ClearResult
    ret

; Fire the first loaded chamber: set its clear flag and play cue $10; inventory count is unchanged.
; If all six chamber flags are set (empty), show message $90 and clear the result.
TakeC2Bullet:


    ld hl, C2BulletIds

; Scan for the first clear chamber flag (loaded round).
C2BulletFindEmpty:
jr_003_4f83:
    ld a, [hl+]
    cp $ff
    jr z, C2BulletAllLoaded

    call ReadItemFlag
    jr nz, C2BulletFindEmpty

    dec hl
    ld a, [hl]
    call SetItemFlag
    call SetResult
    ld a, $10
    call PlayAudio
    ret


; All six chamber flags are set: no loaded rounds remain.
C2BulletAllLoaded:
jr_003_4f9b:
    ld a, $90
    call ShowMsg1 ; Message Text15Message10: YOU TAKE AIM, PULL / THE TRIGGER...[PAGE] / AND... CLICK?![PAGE] / HMM, NO BULLETS![END]
    call ClearResult
    ret

; Six item-bitmap chamber flag IDs; set means empty, clear means loaded; $ff ends the scan.
C2BulletIds:
    db C2ChamberRound1, C2ChamberRound2, C2ChamberRound3, C2ChamberRound4, C2ChamberRound5, C2ChamberRound6, $ff
; END MODULE c2_bullets.asm
; BEGIN MODULE c2_counter_step.asm

; Read index and threshold, increment the indexed byte with wrap, and reset it with a set result when the new byte is less than or equal to the threshold.
StepC2Counter:
    call ReadArgs2
    call ClearResult
    ld a, [wArg0]
    ld c, a
    ld b, $00
    ld hl, wC2Counters
    add hl, bc
    ld a, [hl]
    inc a
    ld [hl], a
    ld c, a
    ld a, [wArg1]
    cp c
    ret c

    xor a
    ld [hl], a
    call SetResult
    ret
; END MODULE c2_counter_step.asm
; BEGIN MODULE c2_cash.asm

; Subtract the byte in wArg0 from 16-bit Case II cash; commit only without borrow.
SpendC2Cash:
SpendC2Word:


Call_003_4fca:
    ld a, [wC2Cash]
    ld hl, wArg0
    sub [hl]
    ld a, [wC2Cash+1]
    sbc $00
    jr c, C2CashInsufficient

    ld a, [wC2Cash]
    ld hl, wArg0
    sub [hl]
    ld [wC2Cash], a
    ld a, [wC2Cash+1]
    sbc $00
    ld [wC2Cash+1], a
    call SetResult
    ret


; Clear the result when cash is below the requested amount.
C2CashInsufficient:
jr_003_4fee:
    call ClearResult
    ret

; Compare 16-bit Case II cash with the byte in wTrainFare and set result bit 0 on sufficient cash.
TestC2Cash:
TestC2Word:


    ld a, [wC2Cash]
    ld hl, wTrainFare
    sub [hl]
    ld a, [wC2Cash+1]
    sbc $00
    jr c, C2CashInsufficient

    call SetResult
    ret
; END MODULE c2_cash.asm
; BEGIN MODULE change_ops.asm
; HL = type/value record; apply its property handler, saving the value pointer on the stack.
ApplyChange:

    ld a, [hl+]
    push hl
    rst RST_00

ChangeOps:
    dw ChangeNone, ChangeProp1, ChangeGroup, ChangeNone, ChangeProp4, ChangeNone

; Restore the value pointer; the group apply helper stores its header unchanged.
ChangeGroup:
    pop hl
    ld a, [hl]
    call TouchGroup
    ret

; Discard the saved value pointer and return for types 0, 3 and 5.
ChangeNone:

    pop hl
    ret

; Restore the value pointer and set its property type 1 bit.
ChangeProp1:

    pop hl
    ld a, [hl]
    call SetProp1
    ret

; Restore the value pointer and set its property type 4 bit.
ChangeProp4:

    pop hl
    ld a, [hl]
    call SetProp4
    ret

; HL = type/value record; return immediately for Case I, otherwise dispatch its undo handler.
UndoC2Change:

    ld a, [wCaseId]
    cp $00
    ret z

    ld a, [hl+]
    push hl
    rst RST_00

C2UndoOps:
    dw ChangeNone, UndoProp1, UndoGroup, ChangeNone, UndoProp4, ChangeNone

; Restore the value pointer and mask its group header with $11.
UndoGroup:
    pop hl
    ld a, [hl]
    call MaskGroup
    ret

; Restore the value pointer and clear its property type 1 bit.
UndoProp1:

    pop hl
    ld a, [hl]
    call ClearProp1
    ret

; Restore the value pointer and clear its property type 4 bit.
UndoProp4:

    pop hl
    ld a, [hl]
    call ClearProp4
    ret

; Append arg 0/1, apply the record, then copy non-$ff values from six scratch slots to the working list.
AppendChange:

    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a
    ld [wPendingLast], a
    ld l, a
    ld h, $00
    add hl, hl
    ld a, [wArg0]
    push af
    ld bc, wPendingOps
    add hl, bc
    ld [hl+], a
    ld a, [wArg1]
    push af
    ld [hl-], a
    call ApplyChangeBank
    pop af
    ld [wChangeValue], a
    pop af
    ld [wChangeType], a
    call PrepChangeList
    ld bc, wWorkList
    ld hl, wListScratch
    ld e, $00

; Copy the next non-$ff scratch value into the regional working-list base.
AppendChangeCopyNext:
jr_003_5080:
    ld a, [hl+]
    cp $ff
    jr z, AppendChangeAdvance

    ld [bc], a
    inc bc

; Advance the source count until all six scratch slots are checked.
AppendChangeAdvance:
jr_003_5087:
    inc e
    ld a, WorkListInputBytes
    cp e
    jr nz, AppendChangeCopyNext

    call SelectListMode1
    ret
; END MODULE change_ops.asm
; BEGIN MODULE c2_text_anim.asm

; Preserve wArg0; in Case II, advance the mob-war text animation when C2TextAnim is set.
StepC2WarText:
StepC2TextObj:


    ld a, [wArg0]
    push af
    ld a, [wCaseId]
    cp $00
    jr z, C2WarTextRestoreArg

    ld a, C2TextAnim
    call ReadObjFlag
    jr z, C2WarTextRestoreArg

    call DrawWarText
    pop af
    ld [wArg0], a
    ret


; Restore wArg0 when the animation is skipped.
C2WarTextRestoreArg:
jr_003_50ab:
    pop af
    ld [wArg0], a
    ret
; END MODULE c2_text_anim.asm
; BEGIN MODULE c2_put_group.asm

; Save the active list and packed selection, set the first group pointer, and dispatch the put mode.
BeginC2Put:


    ld a, [wChangeMode]
    ld [wPutList], a
    ld a, [wListPacked]
    ld [wPutValue], a
    ld a, $3b
    ld [wPutPtr], a
    ld a, $c5
    ld [wPutPtr+1], a
    ld a, [wPutMode]
    rst RST_00

C2PutCalls:
    dw PutC2Washer, PutC2Trash1, PutC2Trash2, PutC2Desk, CheckC2Put

; Advance the little-endian group pointer by eight with carry.
NextPutGroup:

Call_003_50d4:
    ld a, $08
    ld hl, wPutPtr
    add [hl]
    ld [hl+], a
    ld a, [hl]
    adc $00
    ld [hl], a
    ret

; Advance three times to the desk record, then use the shared placement scan.
PutC2Desk:
PutC2Group3:
    call NextPutGroup

; Advance twice to the second trash-can record, then use the shared placement scan.
PutC2Trash2:
PutC2Group2:
    call NextPutGroup

; Advance to the first trash-can record, then use the shared six-slot placement scan.
PutC2Trash1:
PutC2Group1:
    call NextPutGroup

; Use the washer record, scan its six item slots, confirm placement, and refresh the pending list.
; Capacity is checked before the allowlist; the group header is not tested here.
PutC2Washer:
PutC2Group0:
    ld de, $0001

; Scan the selected group item slots.
C2PutFindOpenSlot:
jr_003_50ec:
    ld a, [wPutPtr]
    ld l, a
    ld a, [wPutPtr+1]
    ld h, a
    add hl, de
    ld a, [hl]
    cp $ff
    jr z, C2PutStoreInGroup

    inc e
    ld a, $07
    cp e
    jr nz, C2PutFindOpenSlot

    ld a, $f2
    call ShowMsg1 ; Message Text15Message72: YOU CAN'T TAKE ANYMORE.[END]
    ret


; Confirm placement and write the packed item to the open slot.
; Position, pointer and value are reloaded after confirmation and its UI/list helpers.
C2PutStoreInGroup:
jr_003_5106:
    ld a, e
    ld [wPutPos], a
    call CheckC2Put
    cp $00
    ret z

    ld a, [wPutPos]
    ld e, a
    ld d, $00
    ld a, [wPutPtr]
    ld l, a
    ld a, [wPutPtr+1]
    ld h, a
    add hl, de
    ld a, [wPutValue]
    ld [hl], a
    ld a, [wPendingLast]
    cp $ff
    call nz, RefreshC2Put
    ret
; END MODULE c2_put_group.asm
; BEGIN MODULE c2_put_confirm.asm

; Accept desk placement or an allowed packed item, show its confirmation, and update attributes and lists.
; Select slot one and return $ff on success; rejection returns zero.
CheckC2Put:


Call_003_512c:
    ld a, [wArg0]
    cp GrpDesk
    jr z, C2PutAccepted

    call CanC2Put
    cp $00
    jr z, C2PutRejected

; Prepare confirmation text for an accepted placement.
C2PutAccepted:
jr_003_513a:
    ld a, [wSelName]
    ld [wTextName0], a
    ld a, [wArg0]
    cp GrpDesk
    jr z, C2PutDeskMessage

    ld a, $2c ; Message Text18Message2C: YOU THROW OUT THE / [OBJECT_WRAM:37C5].[END]
    jr C2PutConfirmMessage

; Select the desk-specific placement message.
C2PutDeskMessage:
jr_003_514b:
    ld a, $0f ; Message Text18Message0F: YOU PLACE THE / [OBJECT_WRAM:37C5] IN / THE DESK DRAWER.[END]

; Show the selected confirmation and update list attributes.
C2PutConfirmMessage:
jr_003_514d:
    call ShowMsg3
    call SelectSlot0
    call SetAttr1
    call ClearAttr0
    call DropSelList
    call TestAttr2
    ld a, [wStateResult]
    and $01
    jr z, C2PutCheckRefresh

    call RemoveChange
    call ClearAttr2
    ld a, [wPendingLast]
    cp $ff
    jr z, C2PutSuccess

; Refresh the direct-placement list when required.
C2PutCheckRefresh:
jr_003_5173:
    ld a, [wPutMode]
    cp PutDirect
    call z, RefreshC2Put

; Restore slot one and return success.
C2PutSuccess:
jr_003_517b:
    call SelectSlot1
    ld a, $ff
    ret


; Show the rejected-placement message and return zero.
C2PutRejected:
jr_003_5181:
    ld a, $f3
    call ShowMsg1 ; Message Text15Message73: YOU'D BETTER GIVE / UP.[END]
    xor a
    ret

; Refresh saved list mode zero or one; mode one first calls the original bank-zero helper, while other modes return.
RefreshC2Put:


Call_003_5188:
    ld a, [wPutList]
    cp $01
    jr z, C2PutRefreshPending

    jr c, C2PutRefreshBase

    ret


; Prepare and refresh the pending-change list.
C2PutRefreshPending:
jr_003_5192:
    call PrepItemBank
    ld a, $01
    ld [wChangeMode], a
    call RefreshLists
    ret


; Refresh the base list after placement.
C2PutRefreshBase:
jr_003_519e:
    xor a
    ld [wChangeMode], a
    call RefreshLists
    ret

; Return $ff when the packed selection is in the terminated allowlist, otherwise return zero.
CanC2Put:


Call_003_51a6:
    ld de, $0000

; Compare the packed selection with the next allowed value.
C2PutScanAllowed:
jr_003_51a9:
    ld hl, C2PutAllowed
    add hl, de
    ld a, [hl]
    cp $ff
    jr z, C2PutNotAllowed

    ld hl, wListPacked
    cp [hl]
    jr z, C2PutAllowMatch

    inc e
    jr C2PutScanAllowed

; Return zero when the allowlist terminator is reached.
C2PutNotAllowed:
jr_003_51bb:
    xor a
    ret


; Return $ff for an allowed packed selection.
C2PutAllowMatch:
jr_003_51bd:
    ld a, $ff
    ret
; END MODULE c2_put_confirm.asm
; BEGIN MODULE c2_put_allowed.asm

; Packed list values accepted outside mode three; $ff ends the list.
C2PutAllowed:
    db C2ItemTowel, C2ItemBoxingClipping, C2ItemEmptyPack, C2ItemPillow, C2Paper1
    db C2ItemVegasHallPlant, C2ItemVegasLobbyPot, C2ItemVegasLobbyAshtray, C2ItemVegasHall2Plant
    db C2ItemVegasHall3Plant, C2ItemStationNewspaper3, C2ItemVinnyLetter, C2Bottle
    db C2ItemCrackedLamp, C2Key2, C2ItemJuiceCan, C2Key3, C2ItemPekingDuck, C2ItemPencil
    db C2ItemSugarTissue, C2ItemSugarPillow, C2ItemSugarPerfume, C2ItemSugarNewspaper, C2ItemDress
    db C2ItemSugarLaundry, C2Key5, C2ItemBondwellLicense, C2ItemDetergent, C2ItemVentiniHatRack
    db C2DartBase, C2Opener, C2ItemSandwich, C2DeskMat, C2ItemCompanyList, C2MorgueTag1, C2Peel
    db C2ListItemEnvelope2, C2ListItemLunchBox, C2ListItemMoldyBox, C2ListItemBox0F
    db C2ListItemSoapBox, C2ListItemPaperBag, $ff
; END MODULE c2_put_allowed.asm
; BEGIN MODULE c2_item_tbl.asm

; Packed list ID, category; $ff ends the table.
C2ListItemKinds:
    db C2ItemTenDollars1, C2ItemKindTenDollars
    db C2ItemOneDollar1, C2ItemKindOneDollar
    db C2ItemOneDollar2, C2ItemKindOneDollar
    db C2ItemTenDollars2, C2ItemKindTenDollars
jr_003_51f3:
    db C2ItemTenDollars3, C2ItemKindTenDollars
    db C2ItemCoin, C2ItemKindTenDollars
    db C2ItemQuarter1, C2ItemKindQuarter
    db C2ItemQuarter2, C2ItemKindQuarter
    db C2ItemQuarter3, C2ItemKindQuarter
    db C2ItemBullet1, C2ItemKindBullet
    db C2ItemBullet2, C2ItemKindBullet
    db C2ItemBullet3, C2ItemKindBullet
    db C2ItemBullet4, C2ItemKindBullet
    db C2ItemBullet5
jr_003_5206:
    db C2ItemKindBullet
    db C2ItemBullet6, C2ItemKindBullet
    db C2ItemBattery, C2ItemKindCell
    db $ff
; END MODULE c2_item_tbl.asm
; BEGIN MODULE c2_train_id_tbl.asm
; Six sixteen-byte tables, indexed by passenger room $1b..$2a.

TrainRoomStates:
C2StateIds:
    db C2StateTrain6AFareView, C2StateTrain6BFareView, C2StateTrain7AFareView, C2StateTrain7BFareView
    db C2StateTrain8AFareView, C2StateTrain8BFareView, C2StateTrain9AFareView, C2StateTrain9BFareView
    db C2StateTrain2AFareView, C2StateTrain2BFareView
jr_003_5216:
    db C2StateTrain3AFareView, C2StateTrain3BFareView, C2StateTrain4AFareView, C2StateTrain4BFareView
    db C2StateTrain5AFareView, C2StateTrain5BFareView

TrainRoomFxIds:
C2RoomCodes:
    db $0b, $0c, $0b, $0c, $0b, $0c, $0b, $0c, $0b, $0c, $0b, $0c, $0b, $0c, $0b, $0c

TrainExitRooms:
C2NextRooms:
    db RoomVegasPlatform6, RoomVegasPlatform6, RoomVegasPlatform7, RoomVegasPlatform7, RoomVegasPlatform8, RoomVegasPlatform8, RoomVegasPlatform9, RoomVegasPlatform9, RoomChicagoPlatform2, RoomChicagoPlatform2, RoomChicagoPlatform3, RoomChicagoPlatform3, RoomChicagoPlatform4, RoomChicagoPlatform4, RoomChicagoPlatform5, RoomChicagoPlatform5


; Boarding-door state IDs indexed by passenger room; both sides share their train state.
TrainBoardingDoorStateByRoom:
TrainRoomStatesA:
C2StateIdsA:
    db C2StateTrain6BoardingDoorOpen, C2StateTrain6BoardingDoorOpen, C2StateTrain7BoardingDoorOpen, C2StateTrain7BoardingDoorOpen
    db C2StateTrain8BoardingDoorOpen, C2StateTrain8BoardingDoorOpen, C2StateTrain9BoardingDoorOpen, C2StateTrain9BoardingDoorOpen
    db C2StateTrain2BoardingDoorOpen, C2StateTrain2BoardingDoorOpen, C2StateTrain3BoardingDoorOpen, C2StateTrain3BoardingDoorOpen
jr_003_5248:
    db C2StateTrain4BoardingDoorOpen, C2StateTrain4BoardingDoorOpen, C2StateTrain5BoardingDoorOpen, C2StateTrain5BoardingDoorOpen


; Destination-door state IDs indexed by passenger room; both sides share their train state.
TrainDestinationDoorStateByRoom:
TrainRoomStatesB:
C2StateIdsB:
    db C2StateTrain6DestinationDoorOpen, C2StateTrain6DestinationDoorOpen, C2StateTrain7DestinationDoorOpen, C2StateTrain7DestinationDoorOpen
    db C2StateTrain8DestinationDoorOpen, C2StateTrain8DestinationDoorOpen, C2StateTrain9DestinationDoorOpen, C2StateTrain9DestinationDoorOpen
    db C2StateTrain2DestinationDoorOpen, C2StateTrain2DestinationDoorOpen, C2StateTrain3DestinationDoorOpen, C2StateTrain3DestinationDoorOpen
    db C2StateTrain4DestinationDoorOpen, C2StateTrain4DestinationDoorOpen, C2StateTrain5DestinationDoorOpen, C2StateTrain5DestinationDoorOpen

TrainRoomFlags:
C2FlagIds:
    db C2Train6PassGranted, C2Train6PassGranted, C2Train7PassGranted, C2Train7PassGranted
    db C2Train8PassGranted, C2Train8PassGranted, C2Train9PassGranted, C2Train9PassGranted
    db C2Train2PassGranted, C2Train2PassGranted, C2Train3PassGranted, C2Train3PassGranted
    db C2Train4PassGranted, C2Train4PassGranted, C2Train5PassGranted, C2Train5PassGranted
; END MODULE c2_train_id_tbl.asm
; BEGIN MODULE c2_effect.asm

; Save the current audio byte and scene ID, hide the text window, and enter the case-two scene effect.
SaveC2Effect:

Call_003_526c:
Jump_003_526c:
    ld a, [wAudioState]
    ld [wFxCue], a
    call HideTextWindow
    ld a, [wSceneId]
    ld [wFxScene], a

; Save both scratch index low bytes, select the effect scene and optional object, then restore those low bytes.
ShowC2Effect:

Call_003_527b:
Jump_003_527b:
    ldh a, [hItemSlot]
    push af
    ldh a, [hChangePos]
    push af
    ld a, $ff
    ld [wRoomCueHold], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    ld a, [wFxId]
    ld l, a
    ld h, $00
    ld bc, C2EffectScenes
    add hl, bc
    ld a, [hl]
    ld [wSceneId], a
    call ShowScene

; Play cue $1a only for the policeman effect before selecting the effect object.
C2FxCheckPoliceCue:
jr_003_529c:
    ld a, [wFxId]
    cp FxPoliceman
    jr nz, C2FxSelectObject

    ld a, $1a
    call PlayAudio

; Select the effect object and draw it unless the table returns $ff.
C2FxSelectObject:
jr_003_52a8:
    xor a
    ld [wRoomCueHold], a
    ld a, [wFxId]
    ld l, a
    ld h, $00
    ld bc, C2EffectObjs
    add hl, bc
    ld a, [hl]
    ld [wObjList], a
    ld [wDrawObj], a
    cp $ff
    jr z, C2FxRestoreScratch

    call DrawEffectObj
    call SubmitOam

; Restore the saved change and item-slot low bytes before returning.
C2FxRestoreScratch:
jr_003_52c7:
    pop af
    ldh [hChangePos], a
    pop af
    ldh [hItemSlot], a
    ret

; Run case-two scene selection, restore the saved scene and audio cue, and refresh room objects.
; Submit wFxCue unchanged; a saved base state can still contain bit seven.
RestoreC2Effect:


Call_003_52ce:
    call PickC2Scene
    ld a, [wFxScene]
    ld [wSceneId], a
    ld a, SceneFxDiagonalStripes
    ld [wSceneFx], a
    call ShowScene
    call RefreshObjs
    ld a, [wFxCue]
    call PlayAudio
    ret
; END MODULE c2_effect.asm
; BEGIN MODULE c2_effect_tbl.asm

C2EffectScenes:
    db C2SceneHitman ; Effect $00.
    db C2SceneHitman ; Effect $01.
    db C2SceneHitman ; Effect $02.
    db C2SceneHitman ; Effect $03.
    db C2SceneHitman ; Effect $04.
    db C2SceneHitman ; Effect $05.
    db SceneGoons ; Effect $06.
    db SceneDog ; Effect $07.
    db ScenePoliceman ; Effect $08.
    db SceneHandcuffs ; Effect $09.
    db SceneAceGrave ; Effect $0a.
    db SceneConductor1 ; Effect $0b.
    db SceneConductor2 ; Effect $0c.
    db C2SceneHitman ; Effect $0d.
    db SceneBouncer ; Effect $0e.
    db SceneMirage ; Effect $0f.
    db SceneStogie ; Effect $10.
    db SceneVegasNews2 ; Effect $11.
    db SceneLuckyDoor ; Effect $12.
    db SceneCleaners ; Effect $13.
    db SceneVegasNews1 ; Effect $14.

C2EffectObjs:
    db $55, $56, $57, $58, $59, $5a, $ff, $ff, $ff, $ff, $ff, $ff, $ff, $30, $ff, $ff
    db $ff, $ff, $ff, $ff, $ff
; END MODULE c2_effect_tbl.asm
INCLUDE "c2_desert.asm"
INCLUDE "c2_shop.asm"
; BEGIN MODULE c2_menu.asm

; Poll confirmation, cancellation, and held direction buttons; keep the selection between zero and its stored maximum.
ChooseC2Menu:

Call_003_549d:
jr_003_549d:
    call ClearResult
    call PollJoy
    ld a, [wJoyPress]
    and $01
    jr z, C2MenuCancelKey

    ld a, $19
    call PlayAudio
    ret

; Check the cancel button and return with result bit zero set.
C2MenuCancelKey:


jr_003_54b0:
    ld a, [wJoyPress]
    and $02
    jr z, C2MenuDir

    ld a, $2f
    call PlayAudio
    call SetResult
    ret

; Read held direction buttons and select the next or previous menu row.
C2MenuDir:


jr_003_54c0:
    ld a, [wJoyHeld]
    sla a
    jr c, C2MenuNext

    sla a
    jr c, C2MenuPrev

    jr ChooseC2Menu

; Advance one row unless the selection is already at the stored maximum.
C2MenuNext:

jr_003_54cd:
    ld a, [wC2MenuPick]
    ld hl, wC2MenuMax
    cp [hl]
    jr nc, ChooseC2Menu

    inc a
    ld [wC2MenuPick], a
    ld a, $19
    call PlayAudio

; Redraw the menu cursor, wait eight ticks, and resume input polling.
C2MenuRedraw:

jr_003_54df:
    call DrawC2Menu
    ld a, $08
    call WaitTicks
    jr ChooseC2Menu

; Move back one row unless the selection is already zero.
C2MenuPrev:

jr_003_54e9:
    ld a, [wC2MenuPick]
    cp $00
    jr z, ChooseC2Menu

    dec a
    ld [wC2MenuPick], a
    ld a, $19
    call PlayAudio
    jr C2MenuRedraw

; Select cursor coordinates from the menu mode, draw its sprite and room objects, then submit OAM.
DrawC2Menu:

Call_003_54fb:
    ld a, [wC2MenuMode]
    call SetC2MenuPos
    call DrawC2MenuMark
    call DrawRoomObjs
    call SubmitOam
    ret
; END MODULE c2_menu.asm
; BEGIN MODULE c2_menu_pos.asm

; Dispatch the menu mode through its two original coordinate handlers.
SetC2MenuPos:


Call_003_550b:
    rst RST_00

C2MenuPosCalls:
    dw C2MenuPos3
    dw C2MenuPos2

; Select one of three regional Y positions and set the regional cursor X.
C2MenuPos3:
    ld a, [wC2MenuPick]
    ld l, a
    ld h, $00
    ld bc, C2MenuYs3
    add hl, bc
    ld a, [hl]
    ldh [hSpriteY], a
    ld a, $28
    ldh [hSpriteX], a
    ret

C2MenuYs3:
    db $60, $68, $70

; Select one of two regional Y positions and set the regional cursor X.
C2MenuPos2:
    ld a, [wC2MenuPick]
    ld l, a
    ld h, $00
    ld bc, C2MenuYs2
    add hl, bc
    ld a, [hl]
    ldh [hSpriteY], a
    ld a, $28
    ldh [hSpriteX], a
    ret

C2MenuYs2:
    db $67, $6f
; END MODULE c2_menu_pos.asm
; BEGIN MODULE c2_choice.asm

; Ask whether Ace knows blackjack rules and branch on the selected answer.
Ask21Rules:

RunC2Choice:
    ld a, $48
    call ShowMsg3 ; Message Text18Message48: [OBJECT_WRAM:37C5] ASKS,[PAGE] / "DO YOU KNOW THE /  RULES OF /  BLACKJACK?" /       ...
    ld a, $01
    ld [wC2MenuMode], a
    ld [wC2MenuMax], a
    xor a
    ld [wC2MenuPick], a
    call DrawC2Menu
    call ChooseC2Menu
    ld a, [wC2MenuPick]
    cp $00
    jr nz, Explain21Rules

; Explain that blackjack requires chips obtained at the cashier.
ShowChipHint:

ShowC2Choice46:

Call_003_5557:
    ld a, $46
    jp ShowMsg3 ; Message Text18Message46: "WHEN YOU WANT TO / TRY YOUR LUCK, / YOU GOTTA USE / CHIPS![PAGE] / YOU CAN BUY CHIPS...

; Show blackjack rules and the chip hint, then resume the text UI.
Explain21Rules:


jr_003_555c:
    call ScriptHoldText
    ld a, $91
    call ShowMsg0 ; Message Text13Message11: "THE OBJECT IS FORYOUR CARDS TO ADD / UP TO 21, WITHOUT / GOING OVER.[PAGE] / FIRST, ...
    call ShowChipHint
    jp ResumeTextUI
; END MODULE c2_choice.asm
; BEGIN MODULE c2_menu_mark.asm

; Draw sprite $86 at the menu coordinates.
DrawC2MenuMark:


Call_003_556a:
    ld a, $86
    jp DrawSprite
; END MODULE c2_menu_mark.asm
; BEGIN MODULE c2_pal.asm

; Choose the Case II palette from scene and gameplay state, then stage both sets.
LoadC2Pal:
Call_003_556f:
    ld a, [wRoomCueHold]
    cp $00
    jr nz, C2PalUseScene

    ld a, [wStateResult]
    and $40
    jr nz, C2PalUseScene

    call FindC2TimedPal
    ld a, [wStateResult]
    and $01
    jr nz, C2PalUseScene

    ld a, C2LampFlag
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr nz, C2PalCheckLampAge

    ld a, [wRoomId]
    cp RoomJoeOffice
    jr z, C2PalUseTimed

    cp RoomJoeRearHallway
    jr z, C2PalUseTimed

    ld a, $49
    jr C2PalStageSelected

; Check whether the active lamp has reached its dimming step.
C2PalCheckLampAge:
jr_003_55a2:
    ld a, [wC2LampTick]
    cp $1d
    jr c, C2PalUseScene

; Use the room-specific timed palette.
C2PalUseTimed:
jr_003_55a9:
    ld a, [wC2TimedPal]
    jr C2PalStageSelected

; Use the current scene palette.
C2PalUseScene:
jr_003_55ae:
    ld a, [wSceneId]

; Stage the selected background and object palettes.
C2PalStageSelected:
jr_003_55b1:
    ld [wScenePalId], a
    call StagePals
    ret
; END MODULE c2_pal.asm
; BEGIN MODULE c2_pal_noop.asm

; Return without changing registers; retain the following unused return.
C2PalNoop:


Call_003_55b8:
    ret


    ret
; END MODULE c2_pal_noop.asm
; BEGIN MODULE c2_events.asm

; Run the original event checks in order; return when state bit six is set, except between the final two checks.
StepC2Events:


    call TestC2Exit
    ret nz

    call StepC2Time
    call TestC2Exit
    ret nz

    call CheckC2Watch
    call TestC2Exit
    ret nz

    call StepC2End
    call TestC2Exit
    ret nz

    call StepC2Lamp
    call TestC2Exit
    ret nz

    call StepC2Heat
    call TestC2Exit
    ret nz

    call StepC2Goons
    call TestC2Exit
    ret nz

    call StepC2Hunt
    call TestC2Exit
    ret nz

    call StepC2Hamper
    call TestC2Exit
    ret nz

    call StepC2Guard
    call TestC2Exit
    ret nz

    call StepC2Doors
    call StepC2BedDoor
    ret

; Return A = state bit six and leave Z set only when the bit is clear.
TestC2Exit:


Call_003_5604:
    ld a, [wStateResult]
    and $40
    ret
; END MODULE c2_events.asm
; BEGIN MODULE c2_evidence.asm

; Set the result when Bondwell's letter, Siegel's diary, and McMurphy's note are all among the seven scanned desk bytes.
TestDeskProof:
TestC2Required:


Call_003_560a:
    ld bc, C2ProofIds

; Check the next required item against the desk contents.
DeskProofNextRequired:
jr_003_560d:
    ld a, [bc]
    ld hl, wDeskItems

; Compare the required item with the next desk slot.
DeskProofScanNext:
jr_003_5611:
    cp [hl]
    jr z, DeskProofFound

    inc hl
    ld e, a
    ld a, DeskEndLo
    cp l
    ld a, e
    jr nz, DeskProofScanNext

    jp ClearResult


; Advance to the next required evidence item.
DeskProofFound:
jr_003_561f:
    inc bc
    ld a, ProofEndLo
    cp c
    jr nz, DeskProofNextRequired

    jp SetResult

C2ProofIds:
C2Required:
    db C2BondLetter, C2SiegelDiary, C2McMNote

; Set the result when neither the payment demand nor the ledger occurs among the seven scanned desk bytes.
TestDeskClean:
TestC2Absent:

Call_003_562b:
    ld bc, C2BadProof

; Check the next forbidden item against the desk contents.
DeskCleanNextForbidden:
jr_003_562e:
    ld a, [bc]
    ld hl, wDeskItems

; Compare the forbidden item with the next desk slot.
DeskCleanScanNext:
jr_003_5632:
    cp [hl]
    jp z, ClearResult

    inc hl
    ld e, a
    ld a, DeskEndLo
    cp l
    ld a, e
    jr nz, DeskCleanScanNext

    inc bc
    ld a, BadProofEndLo
    cp c
    jr nz, DeskCleanNextForbidden

    jp SetResult

C2BadProof:
C2Forbidden:
    db C2PayNote, C2Ledger
; END MODULE c2_evidence.asm
; BEGIN MODULE c2_end_timer.asm

; With flag $34 or $3e set, advance the ending timer and dispatch the evidence-dependent sequence only on step 52.
StepC2End:
StepC2TimedFx:

Call_003_5649:
    ld a, C2EndFlag
    call ReadObjFlag
    jr nz, C2EndAdvanceTimer

    ld a, C2RingFlag
    call ReadObjFlag
    ret z

; Advance the ending timer when either ending condition flag is set.
C2EndAdvanceTimer:
jr_003_5656:
    ld a, [wC2EndTick]
    inc a
    ld [wC2EndTick], a
    cp C2EndDelay
    ret nz

    ld a, C2RingFlag
    call ReadObjFlag
    jr nz, CheckEndDesk

; Without the cigar ring planted, show the goons catching the player and the failure to cover tracks.
EndNoRing:

    call BlockByGoons
    ld a, $78
    call WaitTicks
    ld a, $ae
    call ShowMsg1 ; Message Text15Message2E: ONE OF THE THUGS / GRABS YOU ROUGHLY / BY THE COLLAR AND / SAYS, "DERE YOU / ARE![PAG...
    ld a, $3c
    call WaitTicks
    call C2NewsCue10
    ld a, $b9
    call ShowMsg1 ; Message Text15Message39: YOU ALMOST ESCAPE.[PAGE] / SOMEHOW YOU SHOULDHAVE COVERED YOUR / TRACKS BETTER...[END]

; Resume text, mark the saved ending event, and run the exit effect.
FailC2Deadline:
EndC2TimedFx:

Jump_003_5681:
jr_003_5681:
    call ResumeTextUI
    call MarkC2End
    jp PlayExitEffect

; Play audio $10, then show the second Vegas Times scene through effect $11.
C2NewsCue10:
C2Fx11Cue10:


Call_003_568a:
    ld a, $10
    call PlayAudio
    ld a, FxVegasNews2
    jp SwitchC2Fx

; Announce two men blocking the way, begin their effect six, and play audio nine.
BlockByGoons:
C2Fx6Msg94:


Call_003_5694:
    call ResetObjScroll
    ld a, $94
    call ShowMsg1 ; Message Text15Message14: SUDDENLY TWO MEN / BLOCK YOUR WAY.[END]
    ld a, FxGoons
    call BeginC2Fx
    ld a, $09
    jp PlayAudio

; With the cigar ring planted, test the first desk item; an empty desk leads to framing for Malone's murder.
CheckEndDesk:


jr_003_56a6:
    ld a, [wDeskItems]
    cp $ff
    jr nz, CheckEndClean

    call BlockByGoons
    ld a, $78
    call WaitTicks
    ld a, $33
    call ShowMsg3 ; Message Text18Message33: "I FINALLY FOUND / YOU![PAGE] / SOMEONE LEFT A / CIGAR WRAPPER IN / DA SECRET OFFICE ...
    ld a, $3c
    call WaitTicks
    call C2NewsCue10
    ld a, $42
    call ShowMsg3 ; Message Text18Message42: MAYBE YOU / SHOULD'VE DONE / SOMETHING ELSE![END]
    jr FailC2Deadline

; Check for conflicting desk items; failed cleanliness leads to Stogie's blackmail accusation.
CheckEndClean:

jr_003_56c9:
    call TestDeskClean
    ld a, [wStateResult]
    and $01
    jr nz, CheckEndProof

    call ResetObjScroll
    ld a, $c4
    call ShowMsg1 ; Message Text15Message44: SUDDENLY STOGIE / APPEARS IN FRONT / OF YOU AND GROWLS,[END]
    call StartStogieFx
    ld a, $78
    call WaitTicks
    ld a, $c7
    call ShowMsg1 ; Message Text15Message47: "IT WAS YOU THAT / SNUCK INTO DA / BOSS' OFFICE, / RIGHT!?[PAGE] / YUP, THAT'S WHAT /...
    ld a, $3c
    call WaitTicks
    call C2NewsCue10
    ld a, $ca
    call ShowMsg1 ; Message Text15Message4A: YOU SHOULD'VE BEENMORE CAREFUL...[END]
    jr FailC2Deadline

; Begin Stogie effect $10 and play audio nine after his appearance message.
StartStogieFx:
C2Fx10Cue9:

Call_003_56f7:
    ld a, FxStogie
    call BeginC2Fx
    ld a, $09
    jp PlayAudio

; Check the three required desk items; missing proof leads to Stogie's insufficient-evidence response.
CheckEndProof:


jr_003_5701:
    call TestDeskProof
    ld a, [wStateResult]
    and $01
    jr nz, EndNearVegas

    call ResetObjScroll
    ld a, $c4
    call ShowMsg1 ; Message Text15Message44: SUDDENLY STOGIE / APPEARS IN FRONT / OF YOU AND GROWLS,[END]
    call StartStogieFx
    ld a, $78
    call WaitTicks
    ld a, $ce
    call ShowMsg1 ; Message Text15Message4E: "HEY ACE, DA BOSS / SENT ME...[PAGE] / NICE TRICK, TRYINGTO TURN DA BOSS / AGAINST VE...
    ld a, $3c
    call WaitTicks
    call C2NewsCue10
    ld a, $f0
    call ShowMsg1 ; Message Text15Message70: IT APPEARS THE / EVIDENCE WASN'T / STRONG ENOUGH.[END]
    jp FailC2Deadline

; With both desk checks passed, retain the $52 comparison and show failure to get far enough from the mob war.
; Entry from StepC2End requires the counter to equal $34, so its early return cannot be taken on that path.
EndNearVegas:


jr_003_5730:
    ld a, [wC2EndTick]
    cp C2EndLate
    ret nc

    call ResetObjScroll
    call RepeatCue10
    ld a, $09
    call PlayAudio
    ld a, $d1
    call ShowMsg1 ; Message Text15Message51: THE STACCATO / BURSTS OF MACHINE / GUNS AND THE / THUNDER OF / EXPLOSIONS FILL / THE ...
    ld a, FxVegasNews2
    call BeginC2Fx
    ld a, $3c
    call WaitTicks
    ld a, $43
    call ShowMsg3 ; Message Text18Message43: UNFORTUNATELY, YOUDIDN'T RUN FAR / ENOUGH AWAY.[END]
    jp FailC2Deadline
; END MODULE c2_end_timer.asm
; BEGIN MODULE c2_escape_gate.asm

; Require the cigar-ring flag and both desk tests before the ending; the train caller separately checks the ending flag.
GateTrainEnd:
GateC2Final:


Jump_003_5758:
    ld a, C2RingFlag
    call ReadObjFlag
    ret z

    call TestDeskClean
    ld a, [wStateResult]
    and $01
    ret z

    call TestDeskProof
    ld a, [wStateResult]
    and $01
    ret z

    jr WinCase2

; Set the saved Case II ending event mask.
MarkC2End:
SetC2Event5:

Call_003_5772:
    ld a, [wC2EventBits]
    or EvtEnd
    ld [wC2EventBits], a
    ret
; END MODULE c2_escape_gate.asm
; BEGIN MODULE c2_ending.asm

; After escape, show the planted-evidence mob war and Chicago epilogue, play the credits, then remain in the ending loop.
WinCase2:
PlayC2Final:


Jump_003_577b:
jr_003_577b:
    xor a
    call PlayAudio
    ld a, $d3
    call ShowMsg1 ; Message Text15Message53: YOU ARE NOT / FOLLOWED AS YOU / LEAVE THE CITY.[PAGE] / YOUR PLAN MIGHT / HAVE ACTUAL...
    ld a, FxVegasNews2
    call SwitchC2Fx
    ld a, $d5
    call ShowMsg1 ; Message Text15Message55: MEANWHILE, BACK / IN THE CITY OF / LAS VEGAS...[END]
    ld a, $09
    call PlayAudio
    ld a, FxLuckyDoor
    call SwitchC2Fx
    ld a, $d8
    call ShowMsg1 ; Message Text15Message58: GANG KINGPIN / ANTHONY MALONE / NOTICES SOMETHING / DIFFERENT ABOUT / HIS DESK IN HIS...
    ld a, FxCleaners
    call SwitchC2Fx
    ld a, $28
    call PlayAudio
    call PlayMobWar
    ld a, $09
    call PlayAudio
    xor a
    ld [wC2AnimFrame], a
    ld [wC2AnimTick], a
    ld a, C2TextAnim
    call SetObjFlag
    ; Mode-one END clears clipping only when result bit 3 is clear.
    ld a, $e7
    call ShowMsg1 ; Message Text15Message67: AT THE SAME TIME, / MOBSTER DANIEL / VENTINI DISCOVERS / A TELLTALE CIGAR / RING IN H...
    ld a, C2TextAnim
    call ClearObjFlag
    ld a, FxLuckyDoor
    call SwitchC2Fx
    ld a, $ab
    call SetObjFlag
    call AnimateWarMarks
    ; Starting this message enables text clipping again.
    ld a, $e8
    call ShowMsg1 ; Message Text15Message68: THE GANG WAR / EXPLODES ACROSS / THE QUIET OF THE / DESERT CITY.[END]
    ld a, $ab
    call ClearObjFlag
    ld a, $02
    call PlayAudio
    ld a, FxVegasNews1
    call SwitchC2Fx
    ld a, $78
    call WaitTicks
    ld a, $eb
    call ShowMsg1 ; Message Text15Message6B: THE NEWSPAPERS / TRUMPET THE BIG / NEWS OF THE LAST / FEW DAYS...[PAGE] / "-GREAT LAS...
    call ResumeTextUI
    ld a, $78
    call WaitTicks
    call PlayEndCredits

; Remain in the final ending loop.
C2EndingHold:
jr_003_57fb:
    jr C2EndingHold
; END MODULE c2_ending.asm
; BEGIN MODULE c2_escape_test.asm

; Clear readiness; set it only when the ending and cigar-ring flags are set, the desk has all three proof items, and neither conflicting item.
TestEscapePlan:
TestC2Final:

Call_003_57fd:
    xor a
    ld [wC2EscapeReady], a
    ld a, C2EndFlag
    call ReadObjFlag
    cp $00
    ret z

    ld a, C2RingFlag
    call ReadObjFlag
    ret z

    call TestDeskClean
    ld a, [wStateResult]
    and $01
    ret z

    call TestDeskProof
    ld a, [wStateResult]
    and $01
    ret z

    ld a, $01
    ld [wC2EscapeReady], a
    ret

; In Case II, after at least four consecutive entries into room IDs $62 or higher, test readiness and play the ending when ready.
CheckDesertEnd:
CheckC2Final:


    ld a, [wCaseId]
    cp $00
    ret z

    ld a, [wC2EscapeSteps]
    cp EscapeMinSteps
    ret c

    call TestEscapePlan
    ld a, [wC2EscapeReady]
    cp $01
    ret nz

    jp WinCase2
; END MODULE c2_escape_test.asm
; BEGIN MODULE c2_war_marks.asm

; Write all seven ending marks without rendering between records.
BuildWarMarks:
BuildC2FxObjs:


    xor a
    ld [wWarMarkIndex], a

; Append the next ending mark until all seven are written.
C2WarMarkBuildNext:
jr_003_5843:
    call WriteWarMark
    ld a, [wWarMarkIndex]
    inc a
    ld [wWarMarkIndex], a
    cp WarMarkCount
    jr c, C2WarMarkBuildNext

    ret

; Append seven ending marks; render each addition with the original two six-tick waits and audio cues.
AnimateWarMarks:
AnimateC2FxObjs:


Call_003_5852:
    xor a
    ld [wWarMarkIndex], a

; Render the next ending mark with its waits and audio cues.
C2WarMarkAnimateNext:
jr_003_5856:
    call WriteWarMark
    call RenderObjsCall
    call SubmitOam
    ld a, $06
    call WaitTicks
    ld a, $10
    call PlayAudio
    ld a, $06
    call WaitTicks
    ld a, $10
    call PlayAudio
    ld a, [wWarMarkIndex]
    inc a
    ld [wWarMarkIndex], a
    cp WarMarkCount
    jr c, C2WarMarkAnimateNext

    ret

; Write one coordinate pair and object WarMarkId at wObjList plus three times the index, followed by $ff.
; The seven-record builders leave their final terminator at $c615.
WriteWarMark:
WriteC2FxObj:


Call_003_587f:
    ld a, [wWarMarkIndex]
    ld l, a
    add a
    add l
    ld e, $00
    ld d, ObjListPage
    add e
    ld e, a
    ld a, $00
    adc d
    ld d, a
    ld a, [wWarMarkIndex]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, WarMarkPos
    add hl, bc
    ld a, [hl+]
    ld [de], a
    inc de
    ld a, [hl]
    ld [de], a
    inc de
    ld a, WarMarkId
    ld [de], a
    inc de
    ld a, $ff
    ld [de], a
    ret

; Seven X/Y coordinate pairs.
; At zero scroll, text clipping rejects the last mark's bottom two parts.
WarMarkPos:
C2FxObjPos:
    db $48, $20
    db $38, $24
    db $28, $28
    db $18, $2c
    db $40, $34
    db $30, $38
    db $20, $3c
; END MODULE c2_war_marks.asm
; BEGIN MODULE c2_mob_war.asm

; At sprite position $31, zero, play mob-war animation $67 once and $68 eight times.
PlayMobWar:
PlayC2FinalAnim:

Call_003_58b6:
    ld a, $31
    ldh [hSpriteX], a
    ld a, $00
    ldh [hSpriteY], a
    ld a, AnimWarStart
    call PlayBankAnim
    ld c, $08

; Play the next repeated mob-war animation frame.
MobWarNextFrame:
jr_003_58c5:
    ld a, $31
    ldh [hSpriteX], a
    ld a, $00
    ldh [hSpriteY], a
    push bc
    ld a, AnimWarLoop
    call PlayBankAnim
    pop bc
    dec c
    jr nz, MobWarNextFrame

    ret
; END MODULE c2_mob_war.asm
; BEGIN MODULE c2_war_text.asm

; At sprite position $31, zero, step AnimWarLoop and draw room objects.
DrawWarText:
DrawTextWaitObj:


Call_003_58d8:
    ld a, $31
    ldh [hSpriteX], a

jr_003_58dc:
    ld a, $00
    ldh [hSpriteY], a
    ld a, AnimWarLoop
    call StepBankAnim
    call DrawRoomObjs
    ret
; END MODULE c2_war_text.asm
; BEGIN MODULE c2_timed_pal.asm

; For one of seven rooms, store its timed palette and clear the result; for other rooms, set the result.
FindC2TimedPal:


Call_003_58e9:
    ld bc, C2TimedRooms

; Start searching the seven timed-palette rooms.
C2TimedPalStartSearch:
jr_003_58ec:
    ld a, [wRoomId]
    ld e, a
    ld hl, $0000

; Compare the current room with the next timed-palette entry.
C2TimedPalNextRoom:
jr_003_58f3:
    ld a, [bc]
    cp e
    jr z, C2TimedPalFound

    inc bc
    inc l
    ld a, $07
    cp l
    jr nz, C2TimedPalNextRoom

    jp SetResult


; Store the palette for the matching timed room.
C2TimedPalFound:
jr_003_5901:
    call ClearResult
    ld bc, C2TimedPals
    add hl, bc
    ld a, [hl]
    ld [wC2TimedPal], a
    ret

C2TimedRooms:
    db RoomJoeOffice, RoomJoeRearHallway, RoomJoeBar, RoomJoeCellar, RoomJoeChamber, RoomJoeCasino, RoomJoeUpstairsHallway

C2TimedPals:
    db $47, $4a, $43, $44, $45, $46, $48
; END MODULE c2_timed_pal.asm
; BEGIN MODULE c2_lamp.asm

; With flashlight flag $4d set, dim the light at timer step 29; from 59 run the existing room-dependent expiry branch.
StepC2Lamp:
StepC2PalTimer:

Call_003_591b:
    ld a, C2LampFlag
    call ReadObjFlag
    ret z

    ld a, [wC2LampTick]
    inc a
    cp LampDimStep
    jr z, DimC2Lamp

    cp LampEndStep
    jr nc, ExpireC2Lamp

    ld [wC2LampTick], a
    ret

; At the original dimming step, update the timer and use the room palette lookup.
DimC2Lamp:


jr_003_5931:
    ld [wC2LampTick], a
    call FindC2TimedPal
    ld a, [wStateResult]
    and $01
    jr nz, ShowLampWeak

    call ResetObjScroll
    ld a, [wC2TimedPal]
    ld [wScenePalId], a
    call C2PalNoop
    call LoadC2Pal
    call PickC2Scene
    call ReloadScene

; Show the weak-light text and set the original weak-cell flag.
ShowLampWeak:

jr_003_5953:
    ld a, $86
    call ShowMsg1 ; Message Text15Message06: THE FLASHLIGHT'S / LIGHT DIMS.[END]
    ld a, C2LampWeak
    jp SetObjFlag

; Retain the original room-dependent lamp expiry and death branch.
ExpireC2Lamp:


jr_003_595d:
    call FindC2TimedPal
    ld a, [wStateResult]
    and $01
    jr nz, LampExpiryText

    ld a, [wRoomId]
    cp RoomJoeOffice
    jr z, LampExpiryText

    cp RoomJoeRearHallway
    jr z, LampExpiryText

    call ResetObjScroll
    ld a, C2LampFlag
    call ClearObjFlag
    ld a, $49
    ld [wScenePalId], a
    call C2PalNoop
    call LoadC2Pal
    call PickC2Scene
    call ReloadScene
    call ScriptHoldText
    ld a, $88
    call ShowMsg1 ; Message Text15Message08: SUDDENLY, THE / FLASHLIGHT GOES / OUT.[END]
    ld a, $09
    call PlayAudio
    ld a, $e9
    call ShowMsg1 ; Message Text15Message69: YOU GROPE ABOUT / BLINDLY THROUGH / THE DARKNESS.[PAGE] / YOU WERE NEVER / MUCH GOOD ...
    ld a, $17
    call PlayAudio
    call ScriptNoop
    ld a, $3b
    call ShowMsg3 ; Message Text18Message3B: WHUMP![PAGE] / YOU FALL HARD AND / HIT YOUR HEAD / AGAINST THE FLOOR.[PAGE] / THE MEA...
    call ResumeTextUI
    call ClearLampFlags
    ld a, [wC2EventBits]
    or EvtLamp
    ld [wC2EventBits], a
    jp PlayExitEffect

; Show the original lamp expiry text and fall through to flag cleanup.
LampExpiryText:


jr_003_59bb:
    ld a, $88
    call ShowMsg1 ; Message Text15Message08: SUDDENLY, THE / FLASHLIGHT GOES / OUT.[END]

; Clear the original flags 76, lamp-on and cell-installed in order.
ClearLampFlags:

; Clear object flags $76, $4d and $4e in order.
ClearC2PalFlags:

Call_003_59c0:
    ld a, C2LampReady
    call ClearObjFlag
    ld a, C2LampFlag
    call ClearObjFlag
    ld a, C2LampHasCell
    jp ClearObjFlag
; END MODULE c2_lamp.asm
; BEGIN MODULE c2_debt.asm

; Skip excluded rooms and scenes, then check the Stogie visit timer and the police-uniform arrest event.
CheckC2Watch:
CheckC2RoomFx:


Call_003_59cf:
    ld hl, C2FxSkipRooms
    ld a, [wRoomId]
    ld e, a
    cp RoomSugarApartment
    ret nc

; Scan rooms excluded from the Stogie visit and uniform check.
C2WatchScanRoom:
jr_003_59d9:
    ld a, [hl+]
    cp e
    ret z

    cp $ff
    jr nz, C2WatchScanRoom

    ld a, [wSceneId]
    cp SceneConductor1
    ret z

    cp SceneConductor2
    ret z

    call StepC2Debt
    call CheckC2Uniform
    ret

; With flags $34/$3e clear, advance the debt timer; at 133 reset it and dispatch the next Stogie visit through the original six-entry table.
StepC2Debt:
StepC2RoomTimer:


Call_003_59f0:
    ld a, C2EndFlag
    call ReadObjFlag
    ret nz

    ld a, C2RingFlag
    call ReadObjFlag
    ret nz

    ld a, [wC2DebtTick]
    inc a
    ld [wC2DebtTick], a
    cp $85
    ret nz

    call ResetObjScroll
    call ScriptHoldText
    xor a
    ld [wC2DebtTick], a
    ld a, [wC2DebtStep]
    inc a
    ld [wC2DebtStep], a
    dec a
    rst RST_00

C2DebtCalls:
C2RoomFxCalls:
    dw C2DebtWarn1
    dw C2DebtWarn2
    dw C2DebtWarn3
    dw C2DebtWarn4
    dw C2DebtWarn5
    dw C2DebtDeath

; Show Stogie Martin arriving, begin effect $10, and play cue nine.
C2DebtIntro:
C2Fx10Msg0C:

Call_003_5a25:
    ld a, $0c
    call ShowMsg1 ; Message Text14Message0C: A FAMILIAR FACE / LOOMS IN FRONT OF / YOU...[PAGE] / STOGIE MARTIN / STANDS THERE / B...
    ld a, FxStogie
    call BeginC2Fx
    ld a, $09
    call PlayAudio
    ret

; Run the first Stogie warning: the debt deadline is approaching.
C2DebtWarn1:
C2TimedMsg0D:


    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $0d
    call ShowMsg1 ; Message Text14Message0D: "YOU STILL HANGIN'AROUND HERE?[PAGE] / YA BETTER HUSTLE / PAL, OR YOU'LL / MISS DA DE...
    jr EndC2DebtVisit

; Run the second Stogie warning: the boss expects the money.
C2DebtWarn2:
C2TimedMsg0E:

    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $0e
    call ShowMsg1 ; Message Text14Message0E: "STILL AIN'T COME / UP WITH THE DOUGH,EH HARDING?[PAGE] / WELL, YA GOT SOME / TIME YE...
    jr EndC2DebtVisit

; Run the third Stogie warning: roughly half the time has passed.
C2DebtWarn3:
C2TimedMsg0F:

    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $0f
    call ShowMsg1 ; Message Text14Message0F: "YA LOOK LIKE / YOU'RE GETTING' NOWHERE FAST, ACE![PAGE] / YER TIME'S ABOUT / HALF UP...
    jr EndC2DebtVisit

; Run the fourth Stogie warning: the boss will not forgive the theft.
C2DebtWarn4:
C2TimedMsg10:

    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $10
    call ShowMsg1 ; Message Text14Message10: "DA BOSS DON'T / LIKE NOBODY TAKIN'FROM HIM... AND I / MEAN NOBODY! SO / YOU'D BETTER...
    jr EndC2DebtVisit

; Run the fifth Stogie warning: the next visit will be the last.
C2DebtWarn5:
C2TimedMsg11:

    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $11
    call ShowMsg1 ; Message Text14Message11: "DIS IS YOUR LAST / WARNING, HARDING![PAGE] / NEXT TIME WE MEET,IT'LL BE DA LAST. / A...

; Show Stogie leaving, resume text, wait sixty ticks, and restore the room effect and audio.
EndC2DebtVisit:
FinishC2RoomFx:

jr_003_5a7e:
    ld a, $12
    call ShowMsg1 ; Message Text14Message12: HAVING SAID THAT, / STOGIE WALKS AWAY,LEAVING A STINKINGCLOUD OF SMOKE TO / MARK HIS ...
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    call RestoreC2Effect
    call RoomCueCall
    ret

; Run the final Stogie visit, set EvtDebt, and enter the death effect.
C2DebtDeath:
C2TimedMsg13:


    call C2DebtIntro
    ld a, $78
    call WaitTicks
    ld a, $13
    call ShowMsg1 ; Message Text14Message13: "SORRY ACE, YOUR / TIME'S UP! COUGH / UP THE MONEY![PAGE] / YA SAY YA AIN'T / GOT DA ...
    ld a, $10
    call PlayAudio
    ld a, $d7
    call ShowMsg0 ; Message Text13Message57: STOGIE AIMS HIS / GUN AT YOU. HE / NEEDS ONLY ONE / SHOT TO END YOUR / LIFE.[PAGE] / ...
    call ResumeTextUI
    ld a, [wC2EventBits]
    or EvtDebt
    ld [wC2EventBits], a
    jp PlayExitEffect
; END MODULE c2_debt.asm
; BEGIN MODULE c2_police.asm

; With the police uniform worn outside Sugar's apartment front, a random value of seven triggers arrest, bail, and Stogie killing Ace.
CheckC2Uniform:
RandomC2RoomFx:


Call_003_5ab7:
    ld a, C2Uniform
    call ReadObjFlag
    ret z

    ld a, [wRoomId]
    cp RoomSugarApartmentFront
    ret z

    call NextRandom
    ldh a, [hRandByte]
    and $07
    xor $07
    ret nz

    call ResetObjScroll
    ld a, FxPoliceman
    call BeginC2Fx
    ld a, $78
    call WaitTicks
    ld a, $6d
    call ShowMsg2 ; Message Text16Message6D: THE COP, THINKING / YOU ARE A COMRADE,COMES OVER AND / STARTS TO ASK IF / YOU GOT YOU...
    ld a, $3c
    call WaitTicks
    ld a, $09
    call PlayAudio
    ld a, FxHandcuffs
    call BeginC2Fx
    ld a, $78
    call WaitTicks
    ld a, $fd
    call ShowMsg0 ; Message Text13Message7D: THEY KEEP YOU IN / JAIL, AT THE END / OF THE WEEK, / STOGIE SHOWS UP / AND POSTS BAIL...
    ld a, $3c
    call WaitTicks
    ld a, FxStogie
    call BeginC2Fx
    ld a, $78
    call WaitTicks
    ld a, $fe
    call ShowMsg0 ; Message Text13Message7E: "I'M GONNA TAKE / YOU SOMEPLACE NICEAND QUIET, ACE," / HE SAYS WITH A / SNICKER. YOU ...
    jp PlayExitEffect

C2FxSkipRooms:
    db RoomVegasCashier, RoomVegasBlackjack, $06, RoomVegasLift1, RoomVegasLift2, RoomVegasLift3, RoomVegasLift4, RoomVegasHamper, RoomVegasVentiniOffice, RoomVegasMaloneOffice, CabAtChicago, RoomVegasHall4, RoomJoeFireEscape, RoomJoeOffice, RoomJoeRearHallway, RoomJoeBar, RoomJoeCellar, RoomJoeChamber, RoomJoeCasino, RoomJoeUpstairsHallway, RoomAdisonApartment, $ff
; END MODULE c2_police.asm
; BEGIN MODULE c2_capture.asm

; In rooms $0a/$0e/$0f/$10, advance the guard timer; on step 40 the casino guard attacks Ace.
StepC2Guard:
StepC2FourRooms:

Call_003_5b25:
    ld a, [wRoomId]
    cp RoomVegasLift4
    jr z, TickGuardAttack

    cp RoomVegasHall4
    jr z, TickGuardAttack

    cp RoomVegasVentiniOffice
    jr z, TickGuardAttack

    cp RoomVegasMaloneOffice
    ret nz

; Advance the guard timer and attack only on the original fortieth step.
TickGuardAttack:

jr_003_5b37:
    ld a, [wC2GuardTick]
    inc a
    ld [wC2GuardTick], a
    cp GuardAttackStep
    ret nz

    call ResetObjScroll
    ld a, $6b
    call ShowMsg0 ; Message Text12Message6B: UH OH! THE GUARD / SPOTS YOU![END]
    ld a, $09
    call PlayAudio
    ld a, FxBouncer
    call BeginC2Fx
    ld a, $78
    call WaitTicks

; Show the remaining guard attack text, mark its event and play the exit effect.
EndGuardAttack:

jr_003_5b58:
    ld a, $6c
    call ShowMsg0 ; Message Text12Message6C: "YOU ARE STUPID / AREN'T YOU? TRYIN'TA SNEAK AROUND / HERE?"[PAGE] / HE EYES YOU UP A...
    call RepeatCue10
    ld a, $3c
    call WaitTicks
    ld a, $6d
    call ShowMsg0 ; Message Text12Message6D: THE NOISE AND / SMOKE OF THE TOMMYGUN FILLS YOUR / WORLD AS YOU FALL / TO THE GROUND ...
    ld a, [wC2EventBits]
    or EvtGuard
    ld [wC2EventBits], a
    jp PlayExitEffect

; In the Vegas hamper, start transport on timer step five and retain the original frisking outcomes.
StepC2Hamper:

; In room $0d, start dumpster transport on timer step five; retain the item-dependent capture and room transition.
StepC2Dump:
StepC2Room0D:


Call_003_5b75:
    ld a, [wRoomId]
    cp RoomVegasHamper
    ret nz

    ld a, [wC2HamperTick]
    inc a
    ld [wC2HamperTick], a
    cp HamperRideWait
    ret nz

    call ResetObjScroll
    call ScriptHoldText
    ld a, C2StateVegasHamperOpen
    call ReadStateBit
    jr z, StartHamperRide

    ld a, $a8
    call ShowMsg2 ; Message Text17Message28: SUDDENLY, THE / HEAVY LID SLAMS / SHUT![END]
    ld a, $12
    call PlayAudio
    ld a, C2StateVegasHamperOpen
    call ClearStateView

; Play the original transport and arrival sequence, then search the carried items.
StartHamperRide:

jr_003_5ba1:
    xor a
    call PlayAudio
    ld a, $a9
    call ShowMsg2 ; Message Text17Message29: YOU CAN FEEL / SOMEONE PUSHING / THE DUMPSTER! THE / DUMPSTER STOPS / WITH A JOLT AND...
    ld a, $12
    call PlayAudio
    ld a, C2StateVegasHamperOpen
    call SetStateDraw
    ld a, $aa
    call ShowMsg2 ; Message Text17Message2A: YOU BLINK AS THE / BRIGHT LIGHT POURSIN...[PAGE] / YOUR EYES BEGIN TOADJUST AS YOU / ...
    call BeginGoonsFx
    ld a, $78
    call WaitTicks
    ld a, $a6
    call ShowMsg2 ; Message Text17Message26: TWO MEN FRISK YOU.[END]
    ld a, C2FriskLetter
    ld [wFindListValue], a
    call FindListValue
    ld a, [wStateResult]
    and $01
    jr nz, FriskLooseLetter

    ld a, C2Envelope1
    ld [wFindListValue], a
    call FindListValue
    ld a, [wStateResult]
    and $01
    jr z, CheckFriskPhoto

    ld a, C2FriskLetter
    call ReadItemFlag
    jr z, FriskPackedLetter

; Check for the original photo after no qualifying letter was found.
; Stored-list letter $19 takes priority over envelope $86 plus clear first bit, then photo $18.
CheckFriskPhoto:

jr_003_5beb:
    ld a, C2Photo
    ld [wFindListValue], a
    call FindListValue
    ld a, [wStateResult]
    and $01
    jr nz, DieFriskPhoto

; Show the original fatal frisking reply when neither the qualifying letter nor photo was found.
DieFriskEmpty:

    ld a, $ab
    call ShowMsg2 ; Message Text17Message2B: AFTER THE TWO / GOONS FRISK YOU, / THEY CAN'T FIND / ANYTHING OF / INTEREST TO MAKE /...
    call ResumeTextUI
    ld a, $05
    call WaitTicks
    ld a, $10
    call PlayAudio
    ld a, $3c
    call WaitTicks
    jp PlayExitEffect

; Play the original fatal frisking outcome when only the photo is found.
DieFriskPhoto:


jr_003_5c14:
    ld a, $ac
    call ShowMsg2 ; Message Text17Message2C: AS THE TWO GOONS / FRISK YOU, THEY / FIND THE PICTURE / OF SIEGEL SHAKING / HANDS WIT...
    call ResumeTextUI
    ld a, $05
    call WaitTicks
    ld a, $10
    call PlayAudio
    ld a, $3c
    call WaitTicks
    jp PlayExitEffect

; Handle the original letter found through the packed list path.
; After flush/AddChange, DropHeadValue compares only the first head byte; mismatch deletes row one.
FriskPackedLetter:


jr_003_5c2e:
    ld a, $ad
    call ShowMsg2 ; Message Text17Message2D: AS THE TWO GOONS / FRISK YOU, THEY / FIND THE LETTER TOMALONE.[PAGE] / "WOW, LOOK AT ...
    call ResumeTextUI
    call FlushChangesCall
    ld a, $04
    ld [wArg0], a
    ld a, $06
    ld [wArg1], a
    call AddChange
    ld a, $01
    ld a, C2FriskLetter
    ld [wArg0], a
    call DropHeadValue
    ld a, $01
    jr TakeFriskLetter

; Remove the original letter found directly in the list.
; DropFoundList uses saved search coordinates after the message/UI calls; it does not search again.
FriskLooseLetter:

jr_003_5c54:
    ld a, $ad
    call ShowMsg2 ; Message Text17Message2D: AS THE TWO GOONS / FRISK YOU, THEY / FIND THE LETTER TOMALONE.[PAGE] / "WOW, LOOK AT ...
    call ResumeTextUI
    call DropFoundList
    ld a, $01
    call WaitTicks

; Set the original letter state and remove a carried photo if present.
TakeFriskLetter:

jr_003_5c64:
    ld a, C2FriskLetter
    call SetItemState
    ld a, C2Photo
    ld [wFindListValue], a
    call FindListValue
    ld a, [wStateResult]
    and $01
    jr z, TakeFriskGun

    call DropFoundList
    ld a, $01
    call WaitTicks
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a

; Remove the original packed gun item if present before entering the laundry.
TakeFriskGun:

; Remove original packed value 89 if present before entering the laundry.
TakeFriskGroup:

jr_003_5c87:
    ld a, C2Gun
    ld [wFindListValue], a
    call FindListValue
    ld a, [wStateResult]
    and $01
    jr z, FinishFrisk

    call DropFoundList
    ld a, $01
    call WaitTicks
    ld a, [wPendingLast]
    inc a
    ld [wPendingCur], a

; Enter the laundry room and set the original capture flag.
FinishFrisk:

jr_003_5ca5:
    ld a, RoomLaundry
    call EnterRoom
    ld a, C2Frisked
    call SetObjFlag
    call RoomCueCall
    ret
; END MODULE c2_capture.asm
; BEGIN MODULE c2_hunt.asm

; After the goons are fooled, in rooms $46..$4a, advance the hunt timer; from step 49 the goons recapture and kill Ace.
StepC2Hunt:
StepC2Flag84Timer:


Call_003_5cb3:
    ld a, C2GoonsFooled
    call ReadObjFlag
    ret z

    ld a, [wRoomId]
    cp RoomHamper
    ret c

    cp RoomSecretOffice + 1
    ret nc

    ld a, [wC2HuntTick]
    inc a
    ld [wC2HuntTick], a
    cp HuntWait
    ret c

; After the hunt threshold, show the goons recapturing Ace and set the saved hunt event.
CaughtC2Hunt:

    call ResetObjScroll
    call BeginGoonsFx
    ld a, $78
    call WaitTicks
    ld a, $9f
    call ShowMsg2 ; Message Text17Message1F: UH-OH! YOU HEAR / FOOTSTEPS![PAGE] / ONE OF THE THUGS / GRABS HOLD OF YOURCOLLAR AND ...
    call ResumeTextUI
    ld a, $05
    call WaitTicks
    ld a, $10
    call PlayAudio
    ld a, $3c
    call WaitTicks
    ld a, [wC2EventBits]
    or EvtHunt
    ld [wC2EventBits], a
    jp PlayExitEffect
; END MODULE c2_hunt.asm
; BEGIN MODULE c2_cue16.asm

; Call the cue-$16 helper, then enter it again by fallthrough.
PlayCue16Twice:


Call_003_5cf9:
    call PlayCue16Wait48

; Play audio $16 and wait forty-eight ticks.
PlayCue16Wait48:

Call_003_5cfc:
    ld a, $16
    call PlayAudio
    ld a, $30
    call WaitTicks
    ret
; END MODULE c2_cue16.asm
; BEGIN MODULE c2_goons.asm

; Before the goons are fooled, in rooms $46/$47/$48, advance the goons timer; from step nine use the existing capture/escape branches.
StepC2Goons:
StepC2ThreeRooms:


Call_003_5d07:
    ld a, C2GoonsFooled
    call ReadObjFlag
    ret nz

    ld a, [wRoomId]
    cp RoomHamper
    jr z, TickC2Goons

    cp RoomLaundry
    jr z, TickC2Goons

    cp RoomCleanersHallway
    ret nz

; Advance the goons timer and choose capture or escape once it reaches nine.
TickC2Goons:

jr_003_5d1b:
    ld a, [wC2GoonsTick]
    inc a
    ld [wC2GoonsTick], a
    cp GoonsWait
    ret c

    ld a, C2HandsFree
    call ReadObjFlag
    jr nz, CheckGoonsEscape

; With hands still tied, show the original goons capture and death sequence.
DieC2Bound:

    call ResetObjScroll
    call PlayCue16Twice
    ld a, $c1
    call ShowMsg2 ; Message Text17Message41: UH-OH! YOU HEAR / FOOTSTEPS![PAGE] / THE TWO GOONS ARE / COMING BACK.[END]
    call BeginGoonsFx
    ld a, $78
    call WaitTicks
    call ScriptHoldText
    ld a, $c2
    call ShowMsg2 ; Message Text17Message42: ONE OF THE GOONS / GRABS YOU AND / SAYS, "DA BOSS / SAYS HE DON'T KNOWYA!"[PAGE] / "Y...
    ld a, $10
    call PlayAudio
    ld a, $c3
    call ShowMsg2 ; Message Text17Message43: BEFORE YOU CAN / UTTER THOSE LAST / WORDS, THE GOONS / FILL YOU FULL OF / LEAD![END]
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    ld a, FxVegasNews2
    call SwitchC2Fx
    ld a, $c4
    call ShowMsg2 ; Message Text17Message44: IT'S AT TIMES LIKETHESE THAT YOU / WISH YOU WERE A / MAGICIAN![END]
    call MarkGoonsEvent
    jp PlayExitEffect

; With hands free, room $46 uses the door diversion; the other tracked rooms retain the capture sequence.
CheckGoonsEscape:


jr_003_5d69:
    ld a, [wRoomId]
    cp RoomHamper
    jr z, CheckGoonsDoor

; With hands free outside room $46, show the original capture while searching for escape.
DieC2Flee:

    call ResetObjScroll
    call PlayCue16Twice
    call ScriptHoldText
    ld a, $c1
    call ShowMsg2 ; Message Text17Message41: UH-OH! YOU HEAR / FOOTSTEPS![PAGE] / THE TWO GOONS ARE / COMING BACK.[END]
    ld a, $c5
    call ShowMsg2 ; Message Text17Message45: THE GOONS FIND YOUWANDERING / AIMLESSLY![END]
    call ResumeTextUI
    call BeginGoonsFx
    ld a, $78
    call WaitTicks
    call ScriptHoldText
    ld a, $cb
    call ShowMsg2 ; Message Text17Message4B: ONE OF THE GOONS / SMACKS YOU HARD ASHE SAYS, "ARE YA / TRYING TO ESCAPE?[PAGE] / I G...
    ld a, $cc
    call ShowMsg2 ; Message Text17Message4C: "DA BOSS DON'T / KNOW YA AND HE / DON'T LIKE IT THATYA GOT DAT LETTER / TO MALONE, EI...
    ld a, $10
    call PlayAudio
    ld a, $c3
    call ShowMsg2 ; Message Text17Message43: BEFORE YOU CAN / UTTER THOSE LAST / WORDS, THE GOONS / FILL YOU FULL OF / LEAD![END]
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    ld a, FxVegasNews2
    call SwitchC2Fx
    ld a, $b0
    call ShowMsg2 ; Message Text17Message30: YOU SHOULD'VE MADESURE YOU LOST / THOSE GOONS BEFOREYOU BEGAN ROAMING / AROUND.[END]
    call ResumeTextUI
    call MarkGoonsEvent
    jp PlayExitEffect

; Choose the goons search or walk-away branch from the original front-door state bit.
CheckGoonsDoor:


jr_003_5dc0:
    ld a, C2FrontDoor
    call ReadStateBit
    jr nz, FoolC2Goons

; With hands free in room $46 and the front door closed, let the goons search and find Ace.
DieC2Search:

    call ResetObjScroll
    call PlayCue16Twice
    call ScriptHoldText
    ld a, $c1
    call ShowMsg2 ; Message Text17Message41: UH-OH! YOU HEAR / FOOTSTEPS![PAGE] / THE TWO GOONS ARE / COMING BACK.[END]
    ld a, $b6
    call ShowMsg2 ; Message Text17Message36: YOU HEAR A VOICE / SAY, "HEY SPIKE, / HE'S GONE!"[END]
    ld a, $b7
    call ShowMsg2 ; Message Text17Message37: A GRUFF VOICE / REPLIES, "THERE'S / NO SIGN DAT HE / LEFT, SO HE MUST / BE HIDIN' HER...
    call ResumeTextUI
    call BeginGoonsFx
    ld a, $78
    call WaitTicks
    call ScriptHoldText
    ld a, $f2
    call ShowMsg2 ; Message Text17Message72: SUDDENLY YOU ARE / PULLED ROUGHLY OUTOF THE HAMPER.[PAGE] / "AH, THERE YA / ARE!"[END]
    ld a, $cc
    call ShowMsg2 ; Message Text17Message4C: "DA BOSS DON'T / KNOW YA AND HE / DON'T LIKE IT THATYA GOT DAT LETTER / TO MALONE, EI...
    ld a, $10
    call PlayAudio
    ld a, $c3
    call ShowMsg2 ; Message Text17Message43: BEFORE YOU CAN / UTTER THOSE LAST / WORDS, THE GOONS / FILL YOU FULL OF / LEAD![END]
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    jp PlayExitEffect

; Show the open-front-door diversion, mark the goons fooled, and resume the room cue.
FoolC2Goons:


jr_003_5e0c:
    call ResetObjScroll
    call PlayCue16Twice
    call ScriptHoldText
    ld a, $c1
    call ShowMsg2 ; Message Text17Message41: UH-OH! YOU HEAR / FOOTSTEPS![PAGE] / THE TWO GOONS ARE / COMING BACK.[END]
    ld a, $09
    call PlayAudio
    ld a, $b6
    call ShowMsg2 ; Message Text17Message36: YOU HEAR A VOICE / SAY, "HEY SPIKE, / HE'S GONE!"[END]
    ld a, $a1
    call ShowMsg2 ; Message Text17Message21: YOU HEAR A WORRIEDVOICE SAY, "UH-OH / MOOSE! HE AIN'T / HERE!"[PAGE] / A SECOND VOICE...
    call ResumeTextUI
    ld a, C2GoonsFooled
    call SetObjFlag
    jp RoomCueCall

; Set the saved goons-event bit after the original capture branches.
MarkGoonsEvent:
SetC2Event1:


Call_003_5e34:
    ld a, [wC2EventBits]
    or EvtGoons
    ld [wC2EventBits], a
    ret
; END MODULE c2_goons.asm
; BEGIN MODULE c2_heat.asm

; In desert rooms $62/$63 or $66..$a0, advance exposure: warnings at 8/16, mirage at 32, death at 40.
StepC2Heat:
StepC2RangeTimer:


Call_003_5e3d:
    ld a, [wRoomId]
    cp RoomTracksA
    jr z, C2HeatAdvance

    cp RoomTracksB
    jr z, C2HeatAdvance

    cp DesertRoomMin
    ret c

    cp DesertRoomEnd
    ret nc

; Advance desert exposure in the tracked rooms.
C2HeatAdvance:
jr_003_5e4e:
    ld a, [wC2HeatTick]
    inc a
    ld [wC2HeatTick], a
    cp HeatSun
    jr z, WarnDesertSun

    cp HeatDry
    jr z, WarnDesertDry

    cp HeatMirage
    jr z, ShowMirage

    cp HeatLimit
    jr z, DieInDesert

    ret

; Warn that the desert sun beats down mercilessly.
WarnDesertSun:


jr_003_5e66:
    ld a, $d8
    jp ShowMsg0 ; Message Text13Message58: THE SUN BEATS DOWNMERCILESSLY ON / YOU.[END]

; Warn about the lack of shade and water.
WarnDesertDry:


jr_003_5e6b:
    ld a, $d9
    jp ShowMsg0 ; Message Text13Message59: NO SHADE, NO / WATER...[PAGE] / YOU SWEAT / PROFUSELY, HOPING / FOR AN END TO THISDES...

; Show the lemonade-stand mirage, restore the scene effect, and resume the room cue.
ShowMirage:


jr_003_5e70:
    call ResetObjScroll
    xor a
    call PlayAudio
    ld a, $db
    call ShowMsg0 ; Message Text13Message5B: "WATER," YOU / CROAK.[PAGE] / IT'S ONLY A MATTEROF TIME BEFORE YOUBECOME BUZZARD / BA...
    ld a, FxMirage
    call BeginC2Fx
    call LoadC2Pal
    call C2PalNoop
    ld a, $78
    call WaitTicks
    call ScriptHoldText
    ld a, $dc
    call ShowMsg0 ; Message Text13Message5C: COULD IT BE? WHY / YES, IT IS! / ...A LEMONADE / STAND![PAGE] / YOU STAGGER OVER / TO...
    call ResumeTextUI
    ld a, $3c
    call WaitTicks
    call RestoreC2Effect
    ld a, $de
    call ShowMsg0 ; Message Text13Message5E: JUST A MIRAGE! / YOU SHOULD HAVE / KNOWN![PAGE] / YOU MUST BE NEAR / THE END OF YOUR ...
    jp RoomCueCall

; Show collapse in the sand, mark the saved heat event, and run the exit effect.
DieInDesert:


jr_003_5ea7:
    ld a, $09
    call PlayAudio
    ld a, $df
    call ShowMsg0 ; Message Text13Message5F: YOU FALL FACE DOWNIN THE SAND. YOU / CAN'T MANAGE / ANOTHER STEP...[PAGE] / YOU LIE F...
    ld a, [wC2EventBits]
    or EvtHeat
    ld [wC2EventBits], a
    jp PlayExitEffect
; END MODULE c2_heat.asm
; BEGIN MODULE c2_doors.asm

; Match one of twelve room/state pairs; if its state is set, advance the door timer and clear that state on step three.
StepC2Doors:
StepC2StateTimer:


Call_003_5ebc:
    ld hl, C2TimerRooms
    ld a, [wRoomId]
    ld e, a
    ld c, $0c

; Compare the next masked room ID in the twelve-entry timer table.
C2DoorFindRoom:
jr_003_5ec5:
    ld a, [hl+]
    and $7f
    cp e
    jr z, C2DoorMatchedRoom

    dec c
    jr nz, C2DoorFindRoom

    ret


; Read the matching state bit and advance the door timer when it is set.
C2DoorMatchedRoom:
jr_003_5ecf:
    ld bc, $000b
    add hl, bc
    ld a, [hl]
    call ReadStateBit
    ret z

    ld a, [wC2DoorTick]
    inc a
    ld [wC2DoorTick], a
    cp $03
    ret nz

    ld bc, $fff4
    add hl, bc
    bit 7, [hl]
    jr nz, C2DoorClearBit

    ld bc, $000c
    add hl, bc
    ld a, [hl]
    call ClearStateView
    ld a, $66
    call ShowMsg1 ; Message Text14Message66: THE ELEVATOR DOOR / IS CLOSED.[END]
    ret


; Clear the matched state bit for a room entry marked with bit seven.
C2DoorClearBit:
jr_003_5ef8:
    ld bc, $000c
    add hl, bc
    ld a, [hl]
    call ClearStateBit
    ret

; Room low seven bits select the paired state ID; bit seven selects ClearStateBit.
C2TimerRooms:
    db RoomVegasHall1, RoomVegasLift1, RoomVegasLobby + $80, RoomVegasHall2, RoomVegasLift2, RoomVegasHall3, RoomVegasLift3, RoomVegasHamper + $80, RoomVegasHall4, RoomVegasLift4, RoomVegasVentiniOffice + $80, RoomVegasMaloneOffice + $80
C2TimerStates:
    db C2StateLift1DoorOpen, C2StateLift1DoorOpen, C2StateLift1DoorOpen, C2StateLift2DoorOpen
    db C2StateLift2DoorOpen, C2StateLift3DoorOpen, C2StateLift3DoorOpen, C2StateLift3DoorOpen
    db C2StateLift4DoorOpen, C2StateLift4DoorOpen, C2StateLift4DoorOpen, C2StateLift4DoorOpen
; END MODULE c2_doors.asm
; BEGIN MODULE c2_bed_door.asm

; In the first-floor hallway, close the bedroom door on timer step two, play cue $12, and clear state bit one.
StepC2BedDoor:
StepC2Room02:

Call_003_5f19:
    ld a, [wRoomId]
    cp RoomVegasHall1
    ret nz

    ld a, [wC2BedTick]
    inc a
    ld [wC2BedTick], a
    cp $02
    ret nz

    ld a, $12
    call PlayAudio
    ld a, $03
    call ShowMsg1 ; Message Text14Message03: A DRAFT FROM / SOMEWHERE SHUTS / THE BEDROOM DOOR / WITH A SLAM.[END]
    ld a, C2StateVegasBedroomDoorOpen
    call ClearStateBit
    ret
; END MODULE c2_bed_door.asm
; BEGIN MODULE c2_fx_begin.asm

; Store the effect ID from A, then enter SaveC2Effect.
BeginC2Fx:


Call_003_5f39:
Jump_003_5f39:
    ld [wFxId], a
    jp SaveC2Effect

; Store the effect ID from A, then enter ShowC2Effect without saving again.
SwitchC2Fx:


Call_003_5f3f:
Jump_003_5f3f:
    ld [wFxId], a
    jp ShowC2Effect

; Play audio nine, then begin the Moose and Spike effect.
BeginGoonsFx:
BeginC2Fx6:


Call_003_5f45:
    ld a, $09
    call PlayAudio
    ld a, FxGoons
    jp BeginC2Fx
; END MODULE c2_fx_begin.asm
; BEGIN MODULE c2_action.asm

; Read the Case II action code for wOpClass and wSelAction.
PickC2Action:


    ld a, [wOpClass]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, C2ActionRows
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
C2ActionRows:
    dw C2Act00
    dw C2Act01
    dw C2Act02
    dw C2Act03
    dw C2Act04
    dw C2Act05
    dw C2Act06

C2Act00:
    db $00, $ff, $01, $ff, $ff, $ff, $02, $03, $ff, $ff, $ff

C2Act01:
    db $00, $01, $02, $ff, $ff, $03, $ff, $ff, $ff, $ff, $ff

C2Act02:
    db $00, $01, $02, $ff, $ff, $03, $ff, $ff, $ff, $ff, $ff

C2Act03:
    db $00, $ff, $01, $02, $03, $ff, $ff, $ff, $ff, $ff, $ff

C2Act04:
    db $00, $01, $02, $03, $04, $05, $ff, $ff, $ff, $ff, $ff

C2Act05:
    db $00, $01, $ff, $ff, $ff, $02, $ff, $ff, $03, $ff, $ff

C2Act06:
    db $00, $01, $02, $03, $04, $05, $06, $07, $08, $09, $ff
; END MODULE c2_action.asm
; BEGIN MODULE c2_fallback.asm

; Select the Case II fallback reply for wOpClass and wSelAction; return when its selector is $ff.
FallbackC2:
    ld a, [wOpClass]
    add a
    ld c, a
    ld b, $00
    ld hl, C2ReplyRows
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
    ret z

    push hl
    rst RST_00

C2ReplyCalls:
    dw C2Reply0
    dw C2Reply1
    dw C2Reply2

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 0.
C2Reply0:
    pop hl
    ld a, [hl]
    call ShowMsg0
    ret

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 1.
C2Reply1:


    pop hl
    ld a, [hl]
    call ShowMsg1
    ret

; Dispatch continuation: pop the saved reply pointer and pass its low byte to message helper 2.
C2Reply2:


    pop hl
    ld a, [hl]
    call ShowMsg2
    ret

C2ReplyRows:
    dw C2Rep00
    dw C2Rep01
    dw C2Rep02
    dw C2Rep03
    dw C2Rep04
    dw C2Rep05
    dw C2Rep06

C2Rep00:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $d3, $00 ; Fallback action SelActionOpen: Text13Message53: HMM... / IT DOESN'T OPEN.[END]
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $e5, $00 ; Fallback action SelActionPut: Text13Message65: IF YOU DON'T HAVE / IT, YOU CAN'T / THROW IT AWAY.[END]
    db $e1, $00 ; Fallback action SelActionTake: Text13Message61: I CAN'T DO THAT.[END]
    db $2d, $00 ; Fallback action SelActionClose: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $ff, $ff ; Fallback action SelActionHit: script; no table reply
    db $ff, $ff ; Fallback action SelActionTalk: script; no table reply
    db $2d, $00 ; Fallback action SelActionMove: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $13, $00 ; Fallback action $09: Text12Message13: IT'S YOUR LUCKY / TRENCH COAT, / COMPLETE WITH A / NEW SET OF / WRINKLES ...
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep01:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $e5, $00 ; Fallback action SelActionPut: Text13Message65: IF YOU DON'T HAVE / IT, YOU CAN'T / THROW IT AWAY.[END]
    db $e1, $00 ; Fallback action SelActionTake: Text13Message61: I CAN'T DO THAT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $2c, $00 ; Fallback action SelActionHit: Text12Message2C: NOTHING HAPPENS.[END]
    db $e3, $00 ; Fallback action SelActionTalk: Text13Message63: ...NO ANSWER.[END]
    db $2d, $00 ; Fallback action SelActionMove: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $13, $00 ; Fallback action $09: Text12Message13: IT'S YOUR LUCKY / TRENCH COAT, / COMPLETE WITH A / NEW SET OF / WRINKLES ...
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep02:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $e5, $00 ; Fallback action SelActionPut: Text13Message65: IF YOU DON'T HAVE / IT, YOU CAN'T / THROW IT AWAY.[END]
    db $e1, $00 ; Fallback action SelActionTake: Text13Message61: I CAN'T DO THAT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $2c, $00 ; Fallback action SelActionHit: Text12Message2C: NOTHING HAPPENS.[END]
    db $e3, $00 ; Fallback action SelActionTalk: Text13Message63: ...NO ANSWER.[END]
    db $2d, $00 ; Fallback action SelActionMove: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $13, $00 ; Fallback action $09: Text12Message13: IT'S YOUR LUCKY / TRENCH COAT, / COMPLETE WITH A / NEW SET OF / WRINKLES ...
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep03:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $d3, $00 ; Fallback action SelActionOpen: Text13Message53: HMM... / IT DOESN'T OPEN.[END]
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $ff, $ff ; Fallback action SelActionPut: script; no table reply
    db $ff, $ff ; Fallback action SelActionTake: script; no table reply
    db $2d, $00 ; Fallback action SelActionClose: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $2c, $00 ; Fallback action SelActionHit: Text12Message2C: NOTHING HAPPENS.[END]
    db $e3, $00 ; Fallback action SelActionTalk: Text13Message63: ...NO ANSWER.[END]
    db $2d, $00 ; Fallback action SelActionMove: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $14, $00 ; Fallback action $09: Text12Message14: IT'S YOUR PAIR OF / GRAY PANTS WHICH / LOOK ABOUT AS BAD / AS YOU FEEL.[END]
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep04:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $ff, $ff ; Fallback action SelActionPut: script; no table reply
    db $ff, $ff ; Fallback action SelActionTake: script; no table reply
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $2c, $00 ; Fallback action SelActionHit: Text12Message2C: NOTHING HAPPENS.[END]
    db $e3, $00 ; Fallback action SelActionTalk: Text13Message63: ...NO ANSWER.[END]
    db $2d, $00 ; Fallback action SelActionMove: Text12Message2D: WHAT ARE YOU / DOING...?[END]
    db $13, $00 ; Fallback action $09: Text12Message13: IT'S YOUR LUCKY / TRENCH COAT, / COMPLETE WITH A / NEW SET OF / WRINKLES ...
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep05:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: silent fallback; no table reply
    db $e5, $00 ; Fallback action SelActionPut: Text13Message65: IF YOU DON'T HAVE / IT, YOU CAN'T / THROW IT AWAY.[END]
    db $e1, $00 ; Fallback action SelActionTake: Text13Message61: I CAN'T DO THAT.[END]
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $2c, $00 ; Fallback action SelActionHit: Text12Message2C: NOTHING HAPPENS.[END]
    db $e3, $00 ; Fallback action SelActionTalk: Text13Message63: ...NO ANSWER.[END]
    db $ff, $ff ; Fallback action SelActionMove: script; no table reply
    db $13, $00 ; Fallback action $09: Text12Message13: IT'S YOUR LUCKY / TRENCH COAT, / COMPLETE WITH A / NEW SET OF / WRINKLES ...
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply

C2Rep06:
    db $ff, $ff ; Fallback action SelActionLook: script; no table reply
    db $ff, $ff ; Fallback action SelActionOpen: script; no table reply
    db $ff, $ff ; Fallback action SelActionUse: script; no table reply
    db $ff, $ff ; Fallback action SelActionPut: script; no table reply
    db $ff, $ff ; Fallback action SelActionTake: script; no table reply
    db $ff, $ff ; Fallback action SelActionClose: script; no table reply
    db $ff, $ff ; Fallback action SelActionHit: script; no table reply
    db $ff, $ff ; Fallback action SelActionTalk: script; no table reply
    db $ff, $ff ; Fallback action SelActionMove: script; no table reply
    db $ff, $ff ; Fallback action $09: script; no table reply
    db $ff, $ff ; Fallback action $0a: silent fallback; no table reply
; END MODULE c2_fallback.asm
; BEGIN MODULE c2_target.asm

; Preserve the room-record index low byte around the Case II cursor hit test.
C2PickTarget:
    ldh a, [hRoomHitPos]
    push af
    call C2FindTarget
    pop af
    ldh [hRoomHitPos], a
    ret

; Read Case II room state and pack the cursor cell from X minus $78 and Y minus $30.
C2FindTarget:


Call_003_60ac:
    call ReadC2Room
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

; Reset the record index, compare the masked room cell, and run the condition test for cells with bit seven set.
C2ScanTarget:

Jump_003_60cf:
    ld d, a
    ld a, $00
    ldh [hRoomHitPos], a
    ld a, $00
    ldh [hRoomHitPos+1], a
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
    cp C2RoomRecordEnd
    ret z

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
    and $7f
    ld c, a
    ld a, [wRoomHitCell]
    ld b, a
    ld a, c
    cp b
    jr nz, C2NextTarget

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
    jr z, C2StoreTarget

    call C2MarkCond
    ld a, [wStateResult]
    and $01
    ret nz

; Read the current room record second byte; store it as a type-five target and initialize its action.
C2StoreTarget:

jr_003_6124:
    ld a, [wRoomDataPtr]
    ld l, a
    ld a, [wRoomDataPtr+1]
    ld h, a
    inc hl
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

; Advance the Case II room-state pointer and resume scanning with the original A value.
C2NextTarget:


jr_003_614e:
    call NextC2State
    jp C2ScanTarget
; END MODULE c2_target.asm
INCLUDE "c2_filter.asm"
; BEGIN MODULE c2_time.asm

; Advance the schedule clock; in rooms $15..$2f rebuild and apply its eight records.
StepC2Time:
StepC2RoomTick:

Call_003_623f:
    ld a, [wC2Time]
    inc a
    ld [wC2Time], a
    ld a, [wRoomId]
    cp RoomVegasStationLobby
    ret c

    cp RoomChicagoStationFront
    ret nc

    call BuildTrains
    call ApplyTrains
    ret
; END MODULE c2_time.asm
INCLUDE "c2_train.asm"
; BEGIN MODULE c2_desert_anim.asm

; In Case II, select the horizontal or sloping sprite path from the original four-room lists.
PlayDesertMotion:
PlayC2RoomAnim:
    ld a, [wCaseId]
    cp $00
    ret z

    ld a, [wRoomId]
    ld e, a
    ld hl, FlatDesertRooms

; Scan for a room using the flat travel animation.
DesertFindFlatRoom:
jr_003_6d6d:
    ld a, [hl+]
    cp $ff
    jr z, DesertStartSlopeSearch

    cp e
    jr nz, DesertFindFlatRoom

    call MoveDesertFlat
    ret


; Start checking rooms with the sloping travel animation.
DesertStartSlopeSearch:
jr_003_6d79:
    ld hl, SlopeDesertRooms

; Scan for a room using the sloping travel animation.
DesertFindSlopeRoom:
jr_003_6d7c:
    ld a, [hl+]
    cp $ff
    ret z

    cp e
    jr nz, DesertFindSlopeRoom

    call MoveDesertSlope
    ret

; Reset frame state; at Y eight, draw 112 positions from X $60 down to $f1, stopping after the update reaches $f0.
MoveDesertFlat:
MoveC2Anim6C:


Call_003_6d87:
    ld a, $60
    ld [wDesertObjX], a
    xor a
    ld [wC2AnimFrame], a
    ld [wC2AnimTick], a

; Draw the next frame of flat travel.
DesertFlatNextFrame:
jr_003_6d93:
    ld a, [wDesertObjX]
    ldh [hSpriteX], a
    ld a, $08
    ldh [hSpriteY], a
    ld a, AnimDesertFlat
    call StepBankAnim
    call DrawRoomObjs
    call SubmitOam
    ld a, [wDesertObjX]
    dec a
    ld [wDesertObjX], a
    cp $f0
    jr nz, DesertFlatNextFrame

    ret

; Reset frame state; draw 80 positions from X $40 down to $f1, lowering Y after every fourth updated X.
MoveDesertSlope:
MoveC2Anim6B:


Call_003_6db3:
    ld a, $40
    ld [wDesertObjX], a
    ld a, $60
    ld [wDesertObjY], a
    xor a
    ld [wC2AnimFrame], a
    ld [wC2AnimTick], a

; Draw the next frame of sloping travel.
DesertSlopeNextFrame:
jr_003_6dc4:
    ld a, [wDesertObjX]
    ldh [hSpriteX], a
    ld a, [wDesertObjY]
    ldh [hSpriteY], a
    ld a, AnimDesertSlope
    call StepBankAnim
    call DrawRoomObjs
    call SubmitOam
    ld a, [wDesertObjX]
    dec a
    ld [wDesertObjX], a
    and $03
    jr nz, DesertSlopeCheckEnd

    ld a, [wDesertObjY]
    dec a
    ld [wDesertObjY], a

; Check whether sloping travel reached its end position.
DesertSlopeCheckEnd:
jr_003_6deb:
    ld a, [wDesertObjX]
    cp $f0
    jr nz, DesertSlopeNextFrame

    ret

FlatDesertRooms:
C2Anim6CRooms:
    db RoomDesertBelowTracksB, $6d, $81, $8d, $ff

SlopeDesertRooms:
C2Anim6BRooms:
    db $84, RoomDesertAboveTracksB, $93, $9f, $ff
; END MODULE c2_desert_anim.asm
; BEGIN MODULE credits.asm

; Display the original ending scene and text sequence with its fades, waits and audio cues.
PlayEndCredits:

Call_003_6dfd:
    call FadeOut
    xor a
    ld [wCreditIndex], a
    call PlayAudio
    call DisableLcd
    call LoadAuxGfx
    call RestoreLcd
    call LoadCreditScene
    call FadeIn
    xor a
    ld [wCaseId], a
    ld a, $0e
    call PlayAudio
    ld a, $ff
    ld [wC1Exit], a
    xor a
    ld [wTextFast], a
    ld [wTextStartX], a
    ld [wTextNoWrap], a
    call CreditWait40
    ld a, $08
    call DrawCreditText
    call CreditWait20
    ld a, $13
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $1d
    call DrawCreditText
    ld a, $1b
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $02
    call DrawCreditText
    call CreditWait20
    ld a, $03
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $00
    call DrawCreditText
    call CreditWait20
    ld a, $01
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $04
    call DrawCreditText
    call CreditWait20
    ld a, $05
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $06
    call DrawCreditText
    call CreditWait20
    ld a, $07
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $06
    call DrawCreditText
    call CreditWait20
    ld a, $09
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $06
    call DrawCreditText
    call CreditWait20
    ld a, $0a
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0d
    call DrawCreditText
    call CreditWait20
    ld a, $0e
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0f
    call DrawCreditText
    call CreditWait20
    ld a, $10
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0b
    call DrawCreditText
    call CreditWait20
    ld a, $12
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0b
    call DrawCreditText
    call CreditWait20
    ld a, $0c
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0b
    call DrawCreditText
    call CreditWait20
    ld a, $11
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0b
    call DrawCreditText
    call CreditWait20
    ld a, $14
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $0b
    call DrawCreditText
    call CreditWait20
    ld a, $15
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $16
    call DrawCreditText
    ld a, $1c
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $17
    call DrawCreditText
    call CreditWait20
    ld a, $18
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $17
    call DrawCreditText
    call CreditWait20
    ld a, $19
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $17
    call DrawCreditText
    call CreditWait20
    ld a, $1a
    call DrawCreditText
    call CreditWait180
    call NextCreditScene
    call CreditWait40
    ld a, $1e
    call DrawCreditText
    call CreditWait180
    ret
; END MODULE credits.asm
; BEGIN MODULE credit_scene.asm

; Read the next case/scene pair, load its background and graphics, then increment the scene index.
LoadCreditScene:


Call_003_6fd6:
    ld a, [wCreditIndex]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, CreditScenes
    add hl, bc
    ld a, [hl+]
    ld [wCaseId], a
    ld a, [hl]
    ld [wSceneId], a
    call LoadCreditBg
    ld a, [wCreditIndex]
    inc a
    ld [wCreditIndex], a
    ret

; Fade out, load the next ending scene, then fade in.
NextCreditScene:


Call_003_6ff4:
    call FadeOut
    call LoadCreditScene
    call FadeIn
    ret
; END MODULE credit_scene.asm
; BEGIN MODULE credit_text.asm

; Wait 180 ticks between ending text and scene changes.
CreditWait180:


Call_003_6ffe:
    ld a, $b4
    call WaitTicks
    ret

; Wait forty ticks before ending text.
CreditWait40:


Call_003_7004:
    ld a, $28
    call WaitTicks
    ret

; Wait twenty ticks between ending text entries.
CreditWait20:


Call_003_700a:
    ld a, $14
    call WaitTicks
    ret

; Select the indexed text pointer, reset text coordinates, render room objects, read the text and clear mode bit seven.
; Credit records select map $9800; map coordinates add one to their stored column and row.
DrawCreditText:


Call_003_7010:
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, CreditTextPtrs
    add hl, bc
    ld a, [hl+]
    ld [wTextPtr], a
    ld a, [hl]
    ld [wTextPtr+1], a
    xor a
    ld [wTextOriginX], a
    ld [wTextOriginY], a
    ld [wTextCol], a
    ld [wTextRow], a
    ld a, $12
    ld [wTextHeight], a
    ld a, $41
    ld [wTextMode], a
    call DrawRoomObjs
    call SubmitOam
    call ReadTextLoop
    ld a, [wTextMode]
    and $7f
    ld [wTextMode], a
    ret
; END MODULE credit_text.asm
; BEGIN MODULE text_cell_clear.asm

; Initialize X and Y to one and enter the original tile-clearing loop; US advances one row, JP advances two.
ClearTextCells:


    ld a, $01
    ld [wClearCellX], a
    ld [wClearCellY], a

; Queue tile $7f at $9800 plus Y times 32 plus X, then advance until column $13 or row $11.
ClearTextCell:

jr_003_7051:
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
    ld hl, ClearCellTile
    call QueueTileRect
    call SubmitMapQueue
    ld a, [wClearCellX]
    inc a
    cp $13
    jr nz, NextClearCell

    ld a, [wClearCellY]
    inc a
    cp $11
    ret z

    ld [wClearCellY], a
    xor a

; Store the next X coordinate and continue clearing cells.
NextClearCell:

jr_003_7085:
    ld [wClearCellX], a
    jr ClearTextCell

ClearCellTile:
    db $01, $01, $7f
; END MODULE text_cell_clear.asm
INCLUDE "credit_data.asm"

; Original zero-filled bank tail.
Bank3Pad:
    ds $0cb2, $00

; End of the original bank.
