; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (USA).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $006", ROMX[$4000], BANK[$6]

; BEGIN MODULE c1_script.asm
C1ScriptTypes:
    dw C1Type0Refs
    dw C1Type1Refs
    dw C1Type2Refs
    dw C1Type3Refs
    dw C1Type4Refs
    dw C1Type5Refs

; Resolve first-slot type, value and action-code pointers, then enter the Case I script loop.
StartC1Script:
    ld a, [wItemType]
    add a
    ld c, a
    ld b, $00
    ld hl, C1ScriptTypes
    add hl, bc
    ld a, [hl+]
    ld c, a
    ld b, [hl]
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

; Read opcodes through wScriptPtr; on $ff run completion and restore one ROM bank.
LoopC1Script:

jr_006_4038:
    call ReadArg
    cp $ff
    jr nz, C1RunOpcode

    call ClearTextUI
    jp PopRomBank

; Dispatch a nonterminal Case I opcode and return to the script loop.
C1RunOpcode:


jr_006_4045:
    call DispatchC1Op
    jr LoopC1Script
; END MODULE c1_script.asm
; BEGIN MODULE c1_ops.asm

; Dispatch one Case I opcode through the inline pointer table.
DispatchC1Op:
Call_006_404a:
    rst RST_00

C1OpCalls:
    dw ScriptMsg0 ; opcode $00
    dw ScriptMsg1 ; opcode $01
    dw ScriptMsg2 ; opcode $02
    dw BranchIfSet ; opcode $03
    dw BranchIfSet ; opcode $04
    dw BranchIfClear ; opcode $05
    dw CheckRoomExit ; opcode $06; 1 destination byte on success
    dw TestAttr0 ; opcode $07
    dw SetAttr0 ; opcode $08
    dw ClearAttr0 ; opcode $09
    dw TestAttr0 ; opcode $0a
    dw SetAttr0 ; opcode $0b
    dw ClearAttr0 ; opcode $0c
    dw TestAttr2 ; opcode $0d
    dw SetAttr2 ; opcode $0e
    dw ClearAttr2 ; opcode $0f
    dw TestAttr2 ; opcode $10
    dw SetAttr2 ; opcode $11
    dw ClearAttr2 ; opcode $12
    dw TestAttr2 ; opcode $13
    dw SetAttr2 ; opcode $14
    dw ClearAttr2 ; opcode $15
    dw ScriptGetFlag ; opcode $16
    dw ScriptSetFlag ; opcode $17
    dw ScriptClrFlag ; opcode $18
    dw ScriptRoomIs ; opcode $19
    dw SetSelStateView ; opcode $1a
    dw ClearSelStateView ; opcode $1b
    dw JumpScript ; opcode $1c; two-byte target
    dw AddSelList ; opcode $1d
    dw ScriptName0 ; opcode $1e
    dw ScriptName1 ; opcode $1f
    dw GetItem2First ; opcode $20
    dw SetItem2First ; opcode $21
    dw ClrItem2First ; opcode $22
    dw TestAttr1 ; opcode $23
    dw SetAttr1 ; opcode $24
    dw ClearAttr1 ; opcode $25
    dw KeepSelChange ; opcode $26
    dw RefreshObjs ; opcode $27
    dw PickAltTarget ; opcode $28
    dw MatchItemScript ; opcode $29
    dw ScriptRet ; opcode $2a
    dw TestProp1Arg ; opcode $2b
    dw ScriptSetProp1 ; opcode $2c
    dw ScriptClrProp1 ; opcode $2d
    dw ScriptGetState ; opcode $2e
    dw ScriptSetState ; opcode $2f
    dw ScriptClrState ; opcode $30
    dw CheckAltRoomObj ; opcode $31
    dw ScriptPutItem ; opcode $32; no operand
    dw ScriptSetStateView ; opcode $33
    dw ScriptClrStateView ; opcode $34
    dw ScriptSetRoom ; opcode $35
    dw ScriptSetStateView ; opcode $36
    dw ClearSelStateView ; opcode $37
    dw ScriptName1 ; opcode $38
    dw AddC1CoinsArg ; opcode $39
    ; PickBullet1: split pointer retains the original interior label.
    db LOW(PickBullet1) ; opcode $3a
jr_006_40c0:
    db HIGH(PickBullet1)
    dw PickBullet2 ; opcode $3b
    dw SpendC1Coins ; opcode $3c
    dw UseBullet1 ; opcode $3d
    ; UseBullet2: split pointer retains the original interior label.
    db LOW(UseBullet2) ; opcode $3e
jr_006_40c8:
    db HIGH(UseBullet2)
    dw ScriptHoldText ; opcode $3f; 1 extra byte
    dw UseC1Coin ; opcode $40
    dw PickListRoom ; opcode $41
    dw AddQuickArg ; opcode $42
    dw SetRoomArg3 ; opcode $43
    dw RestoreTextLists ; opcode $44
    dw ResumeTextUI ; opcode $45
    dw ScriptEffect ; opcode $46
    dw RemoveChange ; opcode $47
    dw ExitActionFlag ; opcode $48; no operand; ends the action
    dw DropSelList ; opcode $49
    dw TestC1Coins ; opcode $4a
    dw TestHeldArg ; opcode $4b
    dw HoldItem ; opcode $4c
    dw ClearHeldItem ; opcode $4d
    dw IncGun1Ammo ; opcode $4e
    dw DecGun1Ammo ; opcode $4f
    dw IncGun3Ammo ; opcode $50
    dw DecGun3Ammo ; opcode $51
    dw ReadItemArg ; opcode $52
    dw SetItem2ArgA ; opcode $53
    ; ScriptProp4Bit1: split pointer retains the original interior label.
    db LOW(ScriptProp4Bit1) ; opcode $54
jr_006_40f4:
    db HIGH(ScriptProp4Bit1)
    dw DropListArg ; opcode $55
    dw AddBullet1Arg ; opcode $56
    dw AddBullet2 ; opcode $57
    dw IncGun2Ammo ; opcode $58
    dw DecGun2Ammo ; opcode $59
    dw FinishEffect ; opcode $5a; 1 effect byte
    dw C1PutFinishCall ; opcode $5b
    dw ScriptFirstItem ; opcode $5c
    dw TestProp4 ; opcode $5d
    dw C1RoomEventCall ; opcode $5e
    dw ScriptPlayAudio ; opcode $5f
    dw SwapOpSlots ; opcode $60
    dw ReturnHeldItem ; opcode $61
    dw AddCoinFindArg ; opcode $62
    dw ClearC1Cash ; opcode $63
    dw CheckListFull ; opcode $64
    dw CallScript ; opcode $65
    dw ReturnScript ; opcode $66
    dw SpendTwoCoins ; opcode $67
    dw ScriptWait60 ; opcode $68
    ; Pointer to ScriptRoomDraw; split bytes retain the original interior label.
    db LOW(ScriptRoomDraw) ; opcode $69
jr_006_411e:
    db HIGH(ScriptRoomDraw)
    dw PlayPickEffect ; opcode $6a
    dw ScriptAltItem ; opcode $6b
    dw ClearItemObj ; opcode $6c
; END MODULE c1_ops.asm
; BEGIN MODULE c1_type0_refs.asm
; Type zero has 120 item rows, each containing four script pointers.
; Item/action indices are the original zero-based ROM values.

C1Type0Refs:
C1Script00:
    dw C1Act0_00
    dw C1Act0_01
    dw C1Act0_02
    dw C1Act0_03
    dw C1Act0_04
    dw C1Act0_05
jr_006_4131:
    dw C1Act0_06
    dw C1Act0_07
    dw C1Act0_08
    dw C1Act0_09
    dw C1Act0_0A
    dw C1Act0_0B
    dw C1Act0_0C
    dw C1Act0_0D
    dw C1Act0_0E
    dw C1Act0_0F
    dw C1Act0_10
    dw C1Act0_11
    dw C1Act0_12
    dw C1Act0_13
    dw C1Act0_14
    dw C1Act0_15
    dw C1Act0_16
    dw C1Act0_17
    dw C1Act0_18
    dw C1Act0_19
    dw C1Act0_1A
jr_006_415b:
    dw C1Act0_1B
    dw C1Act0_1C
    dw C1Act0_1D
    dw C1Act0_1E
    dw C1Act0_1F
    dw C1Act0_20
    dw C1Act0_21
    dw C1Act0_22
    dw C1Act0_23
    dw C1Act0_24
    dw C1Act0_25
    dw C1Act0_26
    dw C1Act0_27
    dw C1Act0_28
    dw C1Act0_29
    dw C1Act0_2A
    dw C1Act0_2B
    dw C1Act0_2C
    dw C1Act0_2D
    dw C1Act0_2E
    dw C1Act0_2F
    dw C1Act0_30
    dw C1Act0_31
    dw C1Act0_32
    dw C1Act0_33
    dw C1Act0_34
    dw C1Act0_35
    dw C1Act0_36
    dw C1Act0_37
    dw C1Act0_38
    dw C1Act0_39
    dw C1Act0_3A
    dw C1Act0_3B
    dw C1Act0_3C
    dw C1Act0_3D
    dw C1Act0_3E
    dw C1Act0_3F
    dw C1Act0_40
    dw C1Act0_41
    dw C1Act0_42
    dw C1Act0_43
    dw C1Act0_44
    dw C1Act0_45
    dw C1Act0_46
    dw C1Act0_47
    dw C1Act0_48
    dw C1Act0_49
    dw C1Act0_4A
    dw C1Act0_4B
    dw C1Act0_4C
    dw C1Act0_4D
    dw C1Act0_4E
    dw C1Act0_4F
    dw C1Act0_50
    dw C1Act0_51
    dw C1Act0_52
    dw C1Act0_53
    dw C1Act0_54
    dw C1Act0_55
    dw C1Act0_56
    dw C1Act0_57
    dw C1Act0_58
    dw C1Act0_59
    dw C1Act0_5A
    dw C1Act0_5B
    dw C1Act0_5C
    dw C1Act0_5D
    dw C1Act0_5E
    dw C1Act0_5F
    dw C1Act0_60
    dw C1Act0_61
    dw C1Act0_62
    dw C1Act0_63
    dw C1Act0_64
    dw C1Act0_65
    dw C1Act0_66
    dw C1Act0_67
    dw C1Act0_68
    dw C1Act0_69
    dw C1Act0_6A
    dw C1Act0_6B
    dw C1Act0_6C
    dw C1Act0_6D
    dw C1Act0_6E
    dw C1Act0_6F
    dw C1Act0_70
    dw C1Act0_71
    dw C1Act0_72
    dw C1Act0_73
    dw C1Act0_74
    dw C1Act0_75
    dw C1Act0_76
    dw C1Act0_77

C1Act0_00:
    dw LookC1CeilLamp1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_01:
    dw LookC1ToiletRoll ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_02:
    dw LookC1CeilLamp2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_03:
    dw LookC1Mirror1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_04:
    dw LookC1Sink1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_05:
    dw LookC1Puddle1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1HitObjectReply ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_06:
    dw LookC1OldLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_07:
    dw LookC1Mirror2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_08:
    dw LookC1Sink2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_09:
    dw LookC1Puddle2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1HitObjectReply ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_0A:
    dw LookC1ToiletRoll2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_0B:
    dw LookC1CrackedWall ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_0C:
    dw LookC1BarCounter ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_0D:
    dw LookC1StreetWin ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_0E:
    dw LookC1WallMarks ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_0F:
    dw LookC1SpiderWeb ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_10:
    dw LookC1CellarLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_11:
    dw LookC1Barrel ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_12:
    dw LookC1Spigot ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_13:
    dw LookC1RackBottle ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw HitC1RackBottle ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_14:
    dw LookC1BareBulb ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_15:
    dw LookC1Roulette ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_16:
jr_006_42c5:
    dw LookC1SlotMachine ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SlotNeedsCoin ; Selected action SelActionUse (class $00)

C1Act0_17:
    dw LookC1SlotMachine ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SlotNeedsCoin ; Selected action SelActionUse (class $00)

C1Act0_18:
jr_006_42d5:
    dw LookC1BlankButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw OpenC1LiftDoor ; Selected action SelActionHit (class $00)
    dw OpenC1LiftDoor ; Selected action SelActionUse (class $00)

C1Act0_19:
    dw LookC1TopButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw RideC1LiftTop ; Selected action SelActionHit (class $00)
    dw RideC1LiftTop ; Selected action SelActionUse (class $00)

C1Act0_1A:
    dw LookC1BlankButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1LiftToRoom3F ; Selected action SelActionHit (class $00)
    dw C1LiftToRoom3F ; Selected action SelActionUse (class $00)

C1Act0_1B:
    dw LookC1BlankButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1LiftToRoom0A ; Selected action SelActionHit (class $00)
    dw C1LiftToRoom0A ; Selected action SelActionUse (class $00)

C1Act0_1C:
    dw LookC1LowButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw RideC1LiftSewer ; Selected action SelActionHit (class $00)
    dw RideC1LiftSewer ; Selected action SelActionUse (class $00)

C1Act0_1D:
    dw LookC1LiftButton ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw OpenC1LiftTopDoor ; Selected action SelActionHit (class $00)
    dw OpenC1LiftTopDoor ; Selected action SelActionUse (class $00)

C1Act0_1E:
    dw LookC1OddChair ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_1F:
    dw LookC1LooseHandset ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_20:
    dw LookC1OldPhone ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_21:
    dw LookC1PlainWin1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_22:
    dw LookC1DeskLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_23:
    dw LookC1Typewriter ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_24:
    dw LookC1Phone1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_25:
    dw LookC1BoxPoster1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_26:
    ; Pointer to $4766; split bytes retain the interior label.
    db LOW(LookC1BoxPoster2) ; Selected action SelActionLook (class $00)
jr_006_4346:
    db HIGH(LookC1BoxPoster2)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_27:
    dw LookC1AcePoster ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_28:
    dw LookC1PlainWin2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_29:
    dw LookC1LuxuryCar ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_2A:
    dw LookC1Newsstand ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_2B:
    dw LookC1NewsBoy ; Selected action SelActionLook (class $00)
    dw TalkC1NewsBoy ; Selected action SelActionTalk (class $00)
    dw HitC1NewsBoy ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_2C:
    dw LookC1GunShopWin ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_2D:
    dw LookC1StreetLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_2E:
    dw C1MuggerShoots ; Selected action SelActionLook (class $00)
    dw C1MuggerShoots ; Selected action SelActionTalk (class $00)
    dw HitC1Mugger ; Selected action SelActionHit (class $00)
    dw C1MuggerShoots ; Selected action SelActionUse (class $00)

C1Act0_2F:
    dw C1MuggerRobReply ; Selected action SelActionLook (class $00)
    dw C1MuggerRobReply ; Selected action SelActionTalk (class $00)
    dw C1MuggerRobFight ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_30:
    dw LookC1HighEscape ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_31:
    dw LookC1RustEscape ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_32:
    dw LookC1EscapeDrop ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_33:
    dw LookC1CrackedWall ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_34:
    dw C1LadyShoots ; Selected action SelActionLook (class $00)
    dw C1LadyShoots ; Selected action SelActionTalk (class $00)
    dw HitC1ArmedLady ; Selected action SelActionHit (class $00)
    dw C1LadyShoots ; Selected action SelActionUse (class $00)

C1Act0_35:
    dw LookC1FallenLady ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_36:
    dw LookC1Bum ; Selected action SelActionLook (class $00)
    dw TalkC1Bum ; Selected action SelActionTalk (class $00)
    dw HitC1Bum ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_37:
    dw LookC1GasPedal ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_38:
    dw LookC1Brake ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_39:
    dw LookC1Clutch ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_3A:
    dw LookC1Steering ; Selected action SelActionLook (class $00)
jr_006_43e7:
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_3B:
    dw LookC1Ignition ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_3C:
    dw LookC1LuxuryCar2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_3D:
    dw LookC1WallMarks ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_3E:
    dw LookC1HoodRelease ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1HoodBombDeath ; Selected action SelActionHit (class $00)
    dw C1HoodBombDeath ; Selected action SelActionUse (class $00)

C1Act0_3F:
    dw LookC1Sternwood ; Selected action SelActionLook (class $00)
    dw TalkC1Sternwood ; Selected action SelActionTalk (class $00)
    dw HitC1Sternwood ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_40:
    dw LookC1GunClerk ; Selected action SelActionLook (class $00)
    dw TalkC1GunClerk ; Selected action SelActionTalk (class $00)
    dw C1GunClerkShoots ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_41:
    dw LookC1GunPrice ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_42:
    dw LookC1CabDriver1 ; Selected action SelActionLook (class $00)
    dw TalkC1Cab1 ; Selected action SelActionTalk (class $00)
    dw HitC1CabGlass ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_43:
    dw LookC1FareMeter ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_44:
    dw LookC1FareSlot1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_45:
    dw C1MedicineImmuneReply ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_46:
    dw LookC1CabDriver2 ; Selected action SelActionLook (class $00)
    dw TalkC1Cab2 ; Selected action SelActionTalk (class $00)
    dw HitC1CabGlass ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_47:
    dw LookC1FareMeter ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_48:
    dw LookC1FareSlot2 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_49:
    dw C1MedicineImmuneReply ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_4A:
    dw LookC1Building ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_4B:
    dw LookC1OuterSlot ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_4C:
    dw LookC1InnerSlot ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_4D:
    dw LookC1Chandelier ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_4E:
    dw LookC1FineChair ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_4F:
    dw LookC1LeatherSofa ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_50:
    dw LookC1Fireplace ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_51:
    dw LookC1Bookcase ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_52:
    dw LookC1RoomArt ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_53:
    dw LookC1LowTable ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_54:
    dw LookC1RoundMirror ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_55:
    dw LookC1CotBed ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_56:
    dw LookC1GrimyWin1 ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_57:
    dw LookC1Bungalow ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_58:
    dw LookC1PlainBuilding ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_59:
    dw LookC1EyeChart ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_5A:
    dw LookC1DrugCabinet ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_5B:
    dw LookC1GrimyWin2 ; Selected action SelActionLook (class $00)
    ; Pointer to $45d8; split bytes retain the interior label.
    db LOW(C1WhoTalkReply) ; Selected action SelActionTalk (class $00)
jr_006_44f0:
    db HIGH(C1WhoTalkReply)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_5C:
    dw LookC1DeadMan ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_5D:
    dw C1EmptyView ; Selected action SelActionLook (class $00)
    dw C1SilentAction ; Selected action SelActionTalk (class $00)
    dw C1SilentAction ; Selected action SelActionHit (class $00)
    dw C1SilentAction ; Selected action SelActionUse (class $00)

C1Act0_5E:
    dw LookC1MansionDoor ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw KnockC1Mansion ; Selected action SelActionHit (class $00)
    dw KnockC1Mansion ; Selected action SelActionUse (class $00)

C1Act0_5F:
    dw LookC1Butler ; Selected action SelActionLook (class $00)
    dw TalkC1Butler ; Selected action SelActionTalk (class $00)
    dw HitC1Butler ; Selected action SelActionHit (class $00)
    dw TalkC1Butler ; Selected action SelActionUse (class $00)

C1Act0_60:
    dw LookC1BigChandelier ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_61:
    dw LookC1FineTable ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_62:
    dw LookC1RoomLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_63:
    dw LookC1SternBed ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_64:
    dw LookC1MrSternwood ; Selected action SelActionLook (class $00)
    dw TalkC1MrSternwood ; Selected action SelActionTalk (class $00)
    dw HitC1Sleeper ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_65:
    dw LookC1WallMirror ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_66:
    dw LookC1FineLamp ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_67:
    dw LookC1VickersBed ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_68:
    dw LookC1SleepWoman ; Selected action SelActionLook (class $00)
    dw TalkC1SleepWoman ; Selected action SelActionTalk (class $00)
    dw HitC1Sleeper ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_69:
    dw LookC1Sewage ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_6A:
    dw LookC1Alligator ; Selected action SelActionLook (class $00)
    dw C1AlligatorDeath ; Selected action SelActionTalk (class $00)
    dw C1AlligatorDeath ; Selected action SelActionHit (class $00)
    dw C1AlligatorDeath ; Selected action SelActionUse (class $00)

C1Act0_6B:
    dw LookC1ShadowView ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_6C:
    dw LookC1CrackedWall ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1ActionRefusal ; Selected action SelActionUse (class $00)

C1Act0_6D:
    dw LookC1WallMarks ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_6E:
    dw LookC1WallMarks ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_6F:
    dw C1NothingOddReply ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_70:
    dw LookC1CrackedWall ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_71:
    dw LookC1WallMarks ; Selected action SelActionLook (class $00)
    dw C1CantDoHere ; Selected action SelActionTalk (class $00)
    dw C1CantDoHere ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_72:
    dw LookC1OldShelf ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_73:
    dw LookC1Self ; Selected action SelActionLook (class $00)
    dw TalkC1Self ; Selected action SelActionTalk (class $00)
    dw HitC1Self ; Selected action SelActionHit (class $00)
    dw C1CantDoHere ; Selected action SelActionUse (class $00)

C1Act0_74:
    dw LookC1SaleNews ; Selected action SelActionLook (class $00)
    dw C1WhoTalkReply ; Selected action SelActionTalk (class $00)
    dw C1PunchFixture ; Selected action SelActionHit (class $00)
    dw C1SceneQuestion ; Selected action SelActionUse (class $00)

C1Act0_75:
    dw C1MuggerShoots ; Selected action SelActionLook (class $00)
    dw C1MuggerShoots ; Selected action SelActionTalk (class $00)
    dw HitC1Mugger ; Selected action SelActionHit (class $00)
    dw C1MuggerShoots ; Selected action SelActionUse (class $00)

C1Act0_76:
    dw C1MuggerShoots ; Selected action SelActionLook (class $00)
    dw C1MuggerShoots ; Selected action SelActionTalk (class $00)
    dw HitC1Mugger ; Selected action SelActionHit (class $00)
    dw C1MuggerShoots ; Selected action SelActionUse (class $00)

C1Act0_77:
    dw C1MuggerShoots ; Selected action SelActionLook (class $00)
    dw C1MuggerShoots ; Selected action SelActionTalk (class $00)
    dw HitC1Mugger ; Selected action SelActionHit (class $00)
    dw C1MuggerShoots ; Selected action SelActionUse (class $00)
; END MODULE c1_type0_refs.asm
INCLUDE "c1_type0_scripts.asm"
; BEGIN MODULE c1_type1_refs.asm
; Type 1 has 13 item rows, each containing four script pointers.

C1Type1Refs:
    dw C1Act1_00
    dw C1Act1_01
    dw C1Act1_02
    dw C1Act1_03
    dw C1Act1_04
    dw C1Act1_05
    dw C1Act1_06
    dw C1Act1_07
    dw C1Act1_08
    dw C1Act1_09
    dw C1Act1_0A
    dw C1Act1_0B
    dw C1Act1_0C

C1Act1_00:
    dw LookC1Siegel ; Selected action SelActionLook (class $01)
    dw OpenC1Pocket ; Selected action SelActionOpen (class $01)
    dw CloseC1Pocket ; Selected action SelActionClose (class $01)
    dw C1ContainerPuzzled ; Selected action SelActionUse (class $01)

C1Act1_01:
    dw LookC1Desk1 ; Selected action SelActionLook (class $01)
    dw OpenC1Desk1 ; Selected action SelActionOpen (class $01)
    dw CloseC1Desk1 ; Selected action SelActionClose (class $01)
    dw C1ContainerRefuse ; Selected action SelActionUse (class $01)

C1Act1_02:
    dw LookC1WallSafe ; Selected action SelActionLook (class $01)
    dw TryC1WallSafe ; Selected action SelActionOpen (class $01)
    dw CloseC1WallSafe ; Selected action SelActionClose (class $01)
    dw C1ContainerNoHere ; Selected action SelActionUse (class $01)

C1Act1_03:
    dw LookC1Desk2 ; Selected action SelActionLook (class $01)
    dw OpenC1Desk2 ; Selected action SelActionOpen (class $01)
    dw CloseC1Desk2 ; Selected action SelActionClose (class $01)
    dw C1ContainerRefuse ; Selected action SelActionUse (class $01)

C1Act1_04:
    dw LookC1Dash ; Selected action SelActionLook (class $01)
    dw OpenC1Dash ; Selected action SelActionOpen (class $01)
    dw CloseC1Dash ; Selected action SelActionClose (class $01)
    dw C1ContainerPuzzled ; Selected action SelActionUse (class $01)

C1Act1_05:
    dw LookC1Desk3 ; Selected action SelActionLook (class $01)
    dw OpenC1Desk3 ; Selected action SelActionOpen (class $01)
    dw CloseC1Desk3 ; Selected action SelActionClose (class $01)
    dw C1ContainerRefuse ; Selected action SelActionUse (class $01)

C1Act1_06:
    dw LookC1LockedCab ; Selected action SelActionLook (class $01)
    dw TryC1LockedCab ; Selected action SelActionOpen (class $01)
    dw CloseC1Cabinet ; Selected action SelActionClose (class $01)
    dw C1ContainerNoHere ; Selected action SelActionUse (class $01)

C1Act1_07:
    dw LookC1Desk4 ; Selected action SelActionLook (class $01)
    dw OpenC1Desk4 ; Selected action SelActionOpen (class $01)
    dw CloseC1Desk4 ; Selected action SelActionClose (class $01)
    dw C1ContainerPuzzled ; Selected action SelActionUse (class $01)

C1Act1_08:
    dw LookC1Cabinet ; Selected action SelActionLook (class $01)
    dw OpenC1Cabinet ; Selected action SelActionOpen (class $01)
    dw CloseC1Cabinet ; Selected action SelActionClose (class $01)
    dw C1ContainerRefuse ; Selected action SelActionUse (class $01)

C1Act1_09:
    dw LookC1Mailbox ; Selected action SelActionLook (class $01)
    dw OpenC1Mailbox ; Selected action SelActionOpen (class $01)
    dw CloseC1Mailbox ; Selected action SelActionClose (class $01)
    dw C1ContainerPuzzled ; Selected action SelActionUse (class $01)

C1Act1_0A:
    dw LookC1Tables ; Selected action SelActionLook (class $01)
    dw OpenC1Table1 ; Selected action SelActionOpen (class $01)
jr_006_4a78:
    dw CloseC1Table1 ; Selected action SelActionClose (class $01)
    dw C1ContainerRefuse ; Selected action SelActionUse (class $01)

C1Act1_0B:
    dw LookC1Tables ; Selected action SelActionLook (class $01)
    dw OpenC1Table2 ; Selected action SelActionOpen (class $01)
    dw CloseC1Table2 ; Selected action SelActionClose (class $01)
    dw C1ContainerPuzzled ; Selected action SelActionUse (class $01)

C1Act1_0C:
    dw LookC1Lid ; Selected action SelActionLook (class $01)
    dw OpenC1Lid ; Selected action SelActionOpen (class $01)
    dw CloseC1Lid ; Selected action SelActionClose (class $01)
    dw C1ContainerNoHere ; Selected action SelActionUse (class $01)
; END MODULE c1_type1_refs.asm
INCLUDE "c1_type1_scripts.asm"
; BEGIN MODULE c1_type2_refs.asm
; Type 2 has 5 item rows, each containing four script pointers.

C1Type2Refs:
    dw C1Act2_00
    dw C1Act2_01
    dw C1Act2_02
    dw C1Act2_03
    dw C1Act2_04

C1Act2_00:
    dw LookC1Trash1 ; Selected action SelActionLook (class $02)
    dw OpenC1Trash1 ; Selected action SelActionOpen (class $02)
    dw CloseC1Trash1 ; Selected action SelActionClose (class $02)
    dw C1TrashPuzzled ; Selected action SelActionUse (class $02)

C1Act2_01:
    dw LookC1Trash2 ; Selected action SelActionLook (class $02)
    dw OpenC1Trash2 ; Selected action SelActionOpen (class $02)
    dw CloseC1Trash2 ; Selected action SelActionClose (class $02)
    dw C1TrashRefuse ; Selected action SelActionUse (class $02)

C1Act2_02:
    dw LookC1Trash34 ; Selected action SelActionLook (class $02)
    dw OpenC1Trash3 ; Selected action SelActionOpen (class $02)
    dw CloseC1Trash3 ; Selected action SelActionClose (class $02)
    dw C1TrashPuzzled ; Selected action SelActionUse (class $02)

C1Act2_03:
    dw LookC1Trash34 ; Selected action SelActionLook (class $02)
    dw OpenC1Trash4 ; Selected action SelActionOpen (class $02)
    dw CloseC1Trash4 ; Selected action SelActionClose (class $02)
    dw C1TrashRefuse ; Selected action SelActionUse (class $02)

C1Act2_04:
    dw LookC1SewerDrop ; Selected action SelActionLook (class $02)
    dw C1TrashPuzzled ; Selected action SelActionOpen (class $02)
    dw C1TrashPuzzled ; Selected action SelActionClose (class $02)
    dw C1TrashPuzzled ; Selected action SelActionUse (class $02)
; END MODULE c1_type2_refs.asm
INCLUDE "c1_type2_scripts.asm"
; BEGIN MODULE c1_type3_refs.asm
; Type 3 has 93 item rows, each containing 4 script pointers.

C1Type3Refs:
    dw C1Act3_00
    dw C1Act3_01
    dw C1Act3_02
    dw C1Act3_03
    dw C1Act3_04
    dw C1Act3_05
    dw C1Act3_06
    dw C1Act3_07
    dw C1Act3_08
    ; Pointer to C1Act3_09; split bytes retain the interior label.
    db LOW(C1Act3_09)
jr_006_4d75:
    db HIGH(C1Act3_09)
    dw C1Act3_0A
    dw C1Act3_0B
    dw C1Act3_0C
    dw C1Act3_0D
    dw C1Act3_0E
    dw C1Act3_0F
    dw C1Act3_10
    dw C1Act3_11
    dw C1Act3_12
    dw C1Act3_13
    dw C1Act3_14
    dw C1Act3_15
    dw C1Act3_16
    dw C1Act3_17
    dw C1Act3_18
    dw C1Act3_19
    dw C1Act3_1A
    dw C1Act3_1B
    dw C1Act3_1C
    dw C1Act3_1D
    dw C1Act3_1E
    dw C1Act3_1F
    dw C1Act3_20
    dw C1Act3_21
    dw C1Act3_22
    dw C1Act3_23
    dw C1Act3_24
    dw C1Act3_25
    dw C1Act3_26
    dw C1Act3_27
    dw C1Act3_28
    dw C1Act3_29
    dw C1Act3_2A
    dw C1Act3_2B
    dw C1Act3_2C
    dw C1Act3_2D
    dw C1Act3_2E
    dw C1Act3_2F
    dw C1Act3_30
    dw C1Act3_31
    dw C1Act3_32
    dw C1Act3_33
    dw C1Act3_34
    dw C1Act3_35
    dw C1Act3_36
    dw C1Act3_37
    dw C1Act3_38
    dw C1Act3_39
    dw C1Act3_3A
    dw C1Act3_3B
    dw C1Act3_3C
    dw C1Act3_3D
    dw C1Act3_3E
    dw C1Act3_3F
    dw C1Act3_40
    dw C1Act3_41
    dw C1Act3_42
    dw C1Act3_43
    dw C1Act3_44
    dw C1Act3_45
    dw C1Act3_46
    dw C1Act3_47
    dw C1Act3_48
    dw C1Act3_49
    dw C1Act3_4A
    dw C1Act3_4B
    dw C1Act3_4C
    dw C1Act3_4D
    dw C1Act3_4E
    dw C1Act3_4F
    dw C1Act3_50
    dw C1Act3_51
    dw C1Act3_52
    dw C1Act3_53
    dw C1Act3_54
    dw C1Act3_55
    dw C1Act3_56
    dw C1Act3_57
    dw C1Act3_58
    dw C1Act3_59
    dw C1Act3_5A
    dw C1Act3_5B
    dw C1Act3_5C

C1Act3_00:
    dw LookC1Coin ; Selected action SelActionLook (class $03)
    dw TakeC1Coins ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Coins ; Selected action SelActionUse (class $03)

C1Act3_01:
    dw LookC1Lighter ; Selected action SelActionLook (class $03)
    dw TakeC1Lighter ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Lighter ; Selected action SelActionUse (class $03)

C1Act3_02:
    dw LookC1GumCigs ; Selected action SelActionLook (class $03)
    dw TakeC1GumCigs ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1GumCigs ; Selected action SelActionUse (class $03)

C1Act3_03:
    dw LookC1Hanky ; Selected action SelActionLook (class $03)
    dw TakeC1Hanky ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw OfferC1Item ; Selected action SelActionUse (class $03)

C1Act3_04:
    dw LookC1Sunglasses ; Selected action SelActionLook (class $03)
    dw TakeC1Sunglasses ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Sunglasses ; Selected action SelActionUse (class $03)

C1Act3_05:
    ; Pointer to $5d76; split bytes retain the interior label.
    db LOW(LookC1Key1) ; Selected action SelActionLook (class $03)
Call_006_4e45:
    db HIGH(LookC1Key1)
    dw TakeC1Key1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Key1 ; Selected action SelActionUse (class $03)

C1Act3_06:
    dw LookC1Card ; Selected action SelActionLook (class $03)
    dw TakeC1Card ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Card ; Selected action SelActionUse (class $03)

C1Act3_07:
    dw LookC1Bill20 ; Selected action SelActionLook (class $03)
    dw TakeC1Bill20 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Bill20 ; Selected action SelActionUse (class $03)

C1Act3_08:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw C1ItemNoHere ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw UseC1Bullet1 ; Selected action SelActionUse (class $03)

C1Act3_09:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1NoPickupAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_0A:
    dw LookC1MedTool ; Selected action SelActionLook (class $03)
    dw TakeC1MedTool ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1MedTool ; Selected action SelActionUse (class $03)

C1Act3_0B:
    dw LookC1Key2 ; Selected action SelActionLook (class $03)
    dw TakeC1Key2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Key2 ; Selected action SelActionUse (class $03)

C1Act3_0C:
    dw LookC1Pencil ; Selected action SelActionLook (class $03)
    dw TakeC1Pencil ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Pencil ; Selected action SelActionUse (class $03)

C1Act3_0D:
    dw LookC1Key3 ; Selected action SelActionLook (class $03)
    dw TakeC1Key3 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Key3 ; Selected action SelActionUse (class $03)

C1Act3_0E:
    dw LookC1Note1 ; Selected action SelActionLook (class $03)
    dw TakeC1Note1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Note1 ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_0F:
    dw LookC1Key4 ; Selected action SelActionLook (class $03)
    dw TakeC1Key4 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Key4 ; Selected action SelActionUse (class $03)

C1Act3_10:
    dw LookC1Bill ; Selected action SelActionLook (class $03)
    dw TakeC1Bill ; Selected action SelActionTake (class $03)
    dw PlaceC1Bill ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_11:
    dw LookC1Note2 ; Selected action SelActionLook (class $03)
    dw TakeC1Note2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Note2 ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_12:
    dw LookC1Map ; Selected action SelActionLook (class $03)
    dw TakeC1Map ; Selected action SelActionTake (class $03)
    dw PlaceC1Map ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_13:
    dw LookC1Snapshot ; Selected action SelActionLook (class $03)
    dw TakeC1Snapshot ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_14:
    dw LookC1Cosmetic ; Selected action SelActionLook (class $03)
    dw TakeC1Cosmetic ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw OfferC1Item ; Selected action SelActionUse (class $03)

C1Act3_15:
    ; Pointer to $6344; split bytes retain the interior label.
    db LOW(LookC1Key5) ; Selected action SelActionLook (class $03)
jr_006_4ec5:
    db HIGH(LookC1Key5)
    dw TakeC1Key5 ; Selected action SelActionTake (class $03)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_4ec9:
    db HIGH(PlaceC1Item)
    dw UseC1Key5 ; Selected action SelActionUse (class $03)

C1Act3_16:
    dw LookC1Bookmark ; Selected action SelActionLook (class $03)
    dw TakeC1Bookmark ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_17:
    dw LookC1File1 ; Selected action SelActionLook (class $03)
    dw TakeC1File1 ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_18:
    dw LookC1File2 ; Selected action SelActionLook (class $03)
    dw TakeC1File2 ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_19:
    dw LookC1File3 ; Selected action SelActionLook (class $03)
    dw TakeC1File3 ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1A:
    dw LookC1File4 ; Selected action SelActionLook (class $03)
    dw TakeC1File4 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1B:
    dw LookC1File5 ; Selected action SelActionLook (class $03)
    dw TakeC1File5 ; Selected action SelActionTake (class $03)
    dw PlaceC1File5 ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1C:
    dw LookC1File6 ; Selected action SelActionLook (class $03)
    dw TakeC1File6 ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1D:
    dw LookC1File7 ; Selected action SelActionLook (class $03)
    dw TakeC1File7 ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1E:
    dw LookC1Letter1 ; Selected action SelActionLook (class $03)
    dw TakeC1Letter1 ; Selected action SelActionTake (class $03)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_4f11:
    db HIGH(PlaceC1Item)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_1F:
    dw LookC1Sugar ; Selected action SelActionLook (class $03)
    dw TakeC1Sugar ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Sugar ; Selected action SelActionUse (class $03)

C1Act3_20:
    dw LookC1Flour ; Selected action SelActionLook (class $03)
    dw TakeC1Flour ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Flour ; Selected action SelActionUse (class $03)

C1Act3_21:
    dw LookC1Tissue ; Selected action SelActionLook (class $03)
    dw TakeC1Tissue ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw OfferC1Item ; Selected action SelActionUse (class $03)

C1Act3_22:
    dw LookC1Letter2 ; Selected action SelActionLook (class $03)
    dw TakeC1Letter2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_23:
    dw LookC1Candy ; Selected action SelActionLook (class $03)
    dw TakeC1Candy ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Candy ; Selected action SelActionUse (class $03)

C1Act3_24:
    dw LookC1Memo ; Selected action SelActionLook (class $03)
    dw TakeC1Memo ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_25:
    dw LookC1Pen ; Selected action SelActionLook (class $03)
jr_006_4f46:
    dw TakeC1Pen ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Pen ; Selected action SelActionUse (class $03)

C1Act3_26:
    dw LookC1Glasses ; Selected action SelActionLook (class $03)
    dw TakeC1Glasses ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Glasses ; Selected action SelActionUse (class $03)

C1Act3_27:
    dw LookC1Seltzer ; Selected action SelActionLook (class $03)
    dw TakeC1Seltzer ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Seltzer ; Selected action SelActionUse (class $03)

C1Act3_28:
    dw LookC1Meds1 ; Selected action SelActionLook (class $03)
    dw C1EmptyVialReply ; Selected action SelActionTake (class $03)
    dw C1PlaceNeedsTaken ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_29:
    dw LookC1Meds2 ; Selected action SelActionLook (class $03)
    dw TakeC1Meds2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Medrezine29 ; Selected action SelActionUse (class $03)

C1Act3_2A:
    dw LookC1Diethanol ; Selected action SelActionLook (class $03)
    dw C1EmptyVialReply ; Selected action SelActionTake (class $03)
    dw C1PlaceNeedsTaken ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_2B:
    dw LookC1Newspaper ; Selected action SelActionLook (class $03)
    dw BuyC1Newspaper ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_2C:
    dw LookC1Gag ; Selected action SelActionLook (class $03)
    dw TakeC1Gag ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw OfferC1Item ; Selected action SelActionUse (class $03)

C1Act3_2D:
    dw LookC1Bullet2 ; Selected action SelActionLook (class $03)
    dw C1ItemNoHere ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet2 ; Selected action SelActionPut (class $03)
    dw UseC1Bullet2 ; Selected action SelActionUse (class $03)

C1Act3_2E:
    dw LookC1Magazine ; Selected action SelActionLook (class $03)
    dw TakeC1Magazine ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_2F:
    dw LookC1Photo ; Selected action SelActionLook (class $03)
    dw TakeC1Photo ; Selected action SelActionTake (class $03)
    dw PlaceC1Photo ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_30:
    dw LookC1Earring ; Selected action SelActionLook (class $03)
    dw TakeC1Earring ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw OfferC1Item ; Selected action SelActionUse (class $03)

C1Act3_31:
    dw LookC1Note3 ; Selected action SelActionLook (class $03)
    dw TakeC1Note3 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Note3 ; Selected action SelActionUse (class $03)

C1Act3_32:
    dw LookC1Note4 ; Selected action SelActionLook (class $03)
    dw TakeC1Note4 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Note4 ; Selected action SelActionUse (class $03)

C1Act3_33:
    dw LookC1Ofreeall ; Selected action SelActionLook (class $03)
    dw TakeC1Meds4 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Ofreeall33 ; Selected action SelActionUse (class $03)

C1Act3_34:
    dw LookC1Chemopapain ; Selected action SelActionLook (class $03)
    dw TakeC1Meds5 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Chemopapain34 ; Selected action SelActionUse (class $03)

C1Act3_35:
    dw LookC1Bisodiumitis ; Selected action SelActionLook (class $03)
    dw TakeC1Meds6 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Bisodiumitis35 ; Selected action SelActionUse (class $03)

C1Act3_36:
    dw LookC1Bicarbonate ; Selected action SelActionLook (class $03)
    dw TakeC1Bicarbonate ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Bicarbonate36 ; Selected action SelActionUse (class $03)

C1Act3_37:
    dw LookC1Sausage ; Selected action SelActionLook (class $03)
    dw TakeC1Sausage ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw UseC1Sausage ; Selected action SelActionUse (class $03)

C1Act3_38:
    dw LookC1Plate ; Selected action SelActionLook (class $03)
    dw TakeC1Plate ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_39:
    dw LookC1FryingPan ; Selected action SelActionLook (class $03)
    dw TakeC1FryingPan ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_3A:
    dw LookC1Pitcher ; Selected action SelActionLook (class $03)
    dw TakeC1Pitcher ; Selected action SelActionTake (class $03)
    dw PlaceC1CheckedItem ; Selected action SelActionPut (class $03)
    dw C1ItemNoHere ; Selected action SelActionUse (class $03)

C1Act3_3B:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_3C:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_3D:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_3E:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_3F:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_40:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_41:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_42:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet1 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_43:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw C1ItemNoHere ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_44:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_45:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_46:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_47:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_48:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_49:
    dw LookC1Bullet1 ; Selected action SelActionLook (class $03)
    dw TakeC1SixBullets ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet1 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_4A:
    dw LookC1Bullet2 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet2 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_4B:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_4C:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_4D:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_4E:
    dw C1ItemNoAction ; Selected action SelActionLook (class $03)
    dw C1ItemNoAction ; Selected action SelActionTake (class $03)
    dw C1ItemNoAction ; Selected action SelActionPut (class $03)
    dw C1ItemNoAction ; Selected action SelActionUse (class $03)

C1Act3_4F:
    dw LookC1Bullet2 ; Selected action SelActionLook (class $03)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    dw PlaceC1Bullet2 ; Selected action SelActionPut (class $03)
    dw C1UseNeedsTaken ; Selected action SelActionUse (class $03)

C1Act3_50:
    ; Pointer to $6413; split bytes retain the interior label.
    db LOW(LookC1Bullet2) ; Selected action SelActionLook (class $03)
jr_006_509d:
    db HIGH(LookC1Bullet2)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57f8; split bytes retain the interior label.
    db LOW(PlaceC1Bullet2) ; Selected action SelActionPut (class $03)
jr_006_50a1:
    db HIGH(PlaceC1Bullet2)
    ; Pointer to $5aa1; split bytes retain the interior label.
    db LOW(C1UseNeedsTaken) ; Selected action SelActionUse (class $03)
jr_006_50a3:
    db HIGH(C1UseNeedsTaken)

C1Act3_51:
    ; Pointer to $6413; split bytes retain the interior label.
    db LOW(LookC1Bullet2) ; Selected action SelActionLook (class $03)
jr_006_50a5:
    db HIGH(LookC1Bullet2)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57f8; split bytes retain the interior label.
    db LOW(PlaceC1Bullet2) ; Selected action SelActionPut (class $03)
jr_006_50a9:
    db HIGH(PlaceC1Bullet2)
    ; Pointer to $5aa1; split bytes retain the interior label.
    db LOW(C1UseNeedsTaken) ; Selected action SelActionUse (class $03)
jr_006_50ab:
    db HIGH(C1UseNeedsTaken)

C1Act3_52:
    ; Pointer to $6413; split bytes retain the interior label.
    db LOW(LookC1Bullet2) ; Selected action SelActionLook (class $03)
jr_006_50ad:
    db HIGH(LookC1Bullet2)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57f8; split bytes retain the interior label.
    db LOW(PlaceC1Bullet2) ; Selected action SelActionPut (class $03)
jr_006_50b1:
    db HIGH(PlaceC1Bullet2)
    ; Pointer to $5aa1; split bytes retain the interior label.
    db LOW(C1UseNeedsTaken) ; Selected action SelActionUse (class $03)
jr_006_50b3:
    db HIGH(C1UseNeedsTaken)

C1Act3_53:
    ; Pointer to $6413; split bytes retain the interior label.
    db LOW(LookC1Bullet2) ; Selected action SelActionLook (class $03)
jr_006_50b5:
    db HIGH(LookC1Bullet2)
    dw BuyC1Bullet2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57f8; split bytes retain the interior label.
    db LOW(PlaceC1Bullet2) ; Selected action SelActionPut (class $03)
jr_006_50b9:
    db HIGH(PlaceC1Bullet2)
    ; Pointer to $5aa1; split bytes retain the interior label.
    db LOW(C1UseNeedsTaken) ; Selected action SelActionUse (class $03)
jr_006_50bb:
    db HIGH(C1UseNeedsTaken)

C1Act3_54:
    ; Pointer to $5d84; split bytes retain the interior label.
    db LOW(LookC1Bill20) ; Selected action SelActionLook (class $03)
jr_006_50bd:
    db HIGH(LookC1Bill20)
    ; Pointer to $54db; split bytes retain the interior label.
    db LOW(TakeC1Bill20Alt) ; Selected action SelActionTake (class $03)
jr_006_50bf:
    db HIGH(TakeC1Bill20Alt)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_50c1:
    db HIGH(PlaceC1Item)
    ; Pointer to $5d87; split bytes retain the interior label.
    db LOW(UseC1Bill20Alt) ; Selected action SelActionUse (class $03)
jr_006_50c3:
    db HIGH(UseC1Bill20Alt)

C1Act3_55:
    dw LookC1Pentothal ; Selected action SelActionLook (class $03)
    dw TakeC1Pentothal ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Pentothal55 ; Selected action SelActionUse (class $03)

C1Act3_56:
    dw LookC1Pentothal ; Selected action SelActionLook (class $03)
    dw TakeC1Pentothal ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Pentothal56 ; Selected action SelActionUse (class $03)

C1Act3_57:
    ; Pointer to $648c; split bytes retain the interior label.
    db LOW(LookC1Pentothal) ; Selected action SelActionLook (class $03)
jr_006_50d5:
    db HIGH(LookC1Pentothal)
    ; Pointer to $6491; split bytes retain the interior label.
    db LOW(TakeC1Pentothal) ; Selected action SelActionTake (class $03)
jr_006_50d7:
    db HIGH(TakeC1Pentothal)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_50d9:
    db HIGH(PlaceC1Item)
    dw UseC1Pentothal57 ; Selected action SelActionUse (class $03)

C1Act3_58:
    ; Pointer to $63c9; split bytes retain the interior label.
    db LOW(LookC1Meds2) ; Selected action SelActionLook (class $03)
jr_006_50dd:
    db HIGH(LookC1Meds2)
    dw TakeC1Meds2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_50e1:
    db HIGH(PlaceC1Item)
    ; Pointer to $5ca7; split bytes retain the interior label.
    db LOW(UseC1Medrezine58) ; Selected action SelActionUse (class $03)
jr_006_50e3:
    db HIGH(UseC1Medrezine58)

C1Act3_59:
    ; Pointer to $63c9; split bytes retain the interior label.
    db LOW(LookC1Meds2) ; Selected action SelActionLook (class $03)
jr_006_50e5:
    db HIGH(LookC1Meds2)
    dw TakeC1Meds2 ; Selected action SelActionTake (class $03)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_50e9:
    db HIGH(PlaceC1Item)
    dw UseC1Medrezine59 ; Selected action SelActionUse (class $03)

C1Act3_5A:
    ; Pointer to $6506; split bytes retain the interior label.
    db LOW(LookC1Ofreeall) ; Selected action SelActionLook (class $03)
jr_006_50ed:
    db HIGH(LookC1Ofreeall)
    ; Pointer to $64f7; split bytes retain the interior label.
    db LOW(TakeC1Meds4) ; Selected action SelActionTake (class $03)
jr_006_50ef:
    db HIGH(TakeC1Meds4)
    ; Pointer to $57d3; split bytes retain the interior label.
    db LOW(PlaceC1Item) ; Selected action SelActionPut (class $03)
jr_006_50f1:
    db HIGH(PlaceC1Item)
    dw UseC1Ofreeall5A ; Selected action SelActionUse (class $03)

C1Act3_5B:
    dw LookC1Bisodiumitis ; Selected action SelActionLook (class $03)
    dw TakeC1Meds6 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Bisodiumitis5B ; Selected action SelActionUse (class $03)

C1Act3_5C:
    dw LookC1Bisodiumitis ; Selected action SelActionLook (class $03)
    dw TakeC1Meds6 ; Selected action SelActionTake (class $03)
    dw PlaceC1Item ; Selected action SelActionPut (class $03)
    dw UseC1Bisodiumitis5C ; Selected action SelActionUse (class $03)
; END MODULE c1_type3_refs.asm
INCLUDE "c1_type3_scripts.asm"
; BEGIN MODULE c1_type4_refs.asm
; Type 4 has 18 item rows, each containing 6 script pointers.

C1Type4Refs:
    dw C1Act4_00
    dw C1Act4_01
    dw C1Act4_02
    dw C1Act4_03
    dw C1Act4_04
    dw C1Act4_05
    dw C1Act4_06
    dw C1Act4_07
    dw C1Act4_08
    dw C1Act4_09
    dw C1Act4_0A
    dw C1Act4_0B
    dw C1Act4_0C
    dw C1Act4_0D
    dw C1Act4_0E
    dw C1Act4_0F
    dw C1Act4_10
    dw C1Act4_11

C1Act4_00:
    dw LookC1Coat ; Selected action SelActionLook (class $04)
    dw OpenC1CoatPocket ; Selected action SelActionOpen (class $04)
    dw CloseC1CoatPocket ; Selected action SelActionClose (class $04)
    dw TakeC1Coat ; Selected action SelActionTake (class $04)
    dw PlaceC1Coat ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_01:
    dw LookC1Wallet ; Selected action SelActionLook (class $04)
    dw OpenC1Wallet ; Selected action SelActionOpen (class $04)
    dw CloseC1Wallet ; Selected action SelActionClose (class $04)
    dw TakeC1Wallet ; Selected action SelActionTake (class $04)
    dw PlaceC1Wallet ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_02:
    dw LookC1Gun1 ; Selected action SelActionLook (class $04)
    dw OpenC1Gun1 ; Selected action SelActionOpen (class $04)
    dw CloseC1Gun1 ; Selected action SelActionClose (class $04)
    dw TakeC1Gun1 ; Selected action SelActionTake (class $04)
    dw PlaceC1Gun1 ; Selected action SelActionPut (class $04)
    dw UseC1Gun1 ; Selected action SelActionUse (class $04)

C1Act4_03:
    dw LookC1Folder ; Selected action SelActionLook (class $04)
    dw OpenC1Folder ; Selected action SelActionOpen (class $04)
    dw CloseC1Folder ; Selected action SelActionClose (class $04)
    dw TakeC1Folder ; Selected action SelActionTake (class $04)
    dw PlaceC1Folder ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_04:
    dw LookC1Box ; Selected action SelActionLook (class $04)
    dw OpenC1Box ; Selected action SelActionOpen (class $04)
    dw CloseC1Box ; Selected action SelActionClose (class $04)
    dw TakeC1Box ; Selected action SelActionTake (class $04)
    dw PlaceC1Box ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_05:
    dw LookC1Envelope1 ; Selected action SelActionLook (class $04)
    dw OpenC1Envelope1 ; Selected action SelActionOpen (class $04)
    dw CloseC1Envelope1 ; Selected action SelActionClose (class $04)
    dw TakeC1Envelope1 ; Selected action SelActionTake (class $04)
    dw PlaceC1Envelope1 ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_06:
    dw LookC1Handbag ; Selected action SelActionLook (class $04)
    dw OpenC1Handbag ; Selected action SelActionOpen (class $04)
    dw CloseC1Handbag ; Selected action SelActionClose (class $04)
    dw TakeC1Handbag ; Selected action SelActionTake (class $04)
    dw PlaceC1Handbag ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_07:
    dw LookC1Gun2 ; Selected action SelActionLook (class $04)
    dw OpenC1Gun2 ; Selected action SelActionOpen (class $04)
    dw CloseC1Gun2 ; Selected action SelActionClose (class $04)
    dw TakeC1Gun2 ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw UseC1Gun2 ; Selected action SelActionUse (class $04)

C1Act4_08:
    dw LookC1Diary ; Selected action SelActionLook (class $04)
    dw OpenC1Diary ; Selected action SelActionOpen (class $04)
    dw CloseC1Diary ; Selected action SelActionClose (class $04)
    dw TakeC1Diary ; Selected action SelActionTake (class $04)
    dw PlaceC1Diary ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_09:
    dw LookC1AmmoCase ; Selected action SelActionLook (class $04)
    dw OpenC1AmmoCase ; Selected action SelActionOpen (class $04)
    dw CloseC1AmmoCase ; Selected action SelActionClose (class $04)
    dw TakeC1AmmoCase ; Selected action SelActionTake (class $04)
    dw PlaceC1AmmoCase ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0A:
    dw LookC1Envelope2 ; Selected action SelActionLook (class $04)
    dw OpenC1Envelope2 ; Selected action SelActionOpen (class $04)
    dw CloseC1Envelope2 ; Selected action SelActionClose (class $04)
    dw TakeC1Envelope2 ; Selected action SelActionTake (class $04)
    dw PlaceC1Envelope2 ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0B:
    dw LookC1Bowl1 ; Selected action SelActionLook (class $04)
    dw OpenC1Bowl1 ; Selected action SelActionOpen (class $04)
    dw CloseC1Bowl1 ; Selected action SelActionClose (class $04)
    dw TakeC1Bowl1 ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0C:
    dw LookC1Bowl2 ; Selected action SelActionLook (class $04)
    dw OpenC1Bowl2 ; Selected action SelActionOpen (class $04)
    dw CloseC1Bowl2 ; Selected action SelActionClose (class $04)
    dw TakeC1Bowl2 ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0D:
    dw LookC1Envelope3 ; Selected action SelActionLook (class $04)
    dw OpenC1Envelope3 ; Selected action SelActionOpen (class $04)
    dw CloseC1Envelope3 ; Selected action SelActionClose (class $04)
    dw TakeC1Envelope3 ; Selected action SelActionTake (class $04)
    dw PlaceC1Envelope3 ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0E:
    dw LookC1CandyBox ; Selected action SelActionLook (class $04)
    dw OpenC1CandyBox ; Selected action SelActionOpen (class $04)
    dw CloseC1CandyBox ; Selected action SelActionClose (class $04)
    dw TakeC1CandyBox ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_0F:
    dw LookC1Case ; Selected action SelActionLook (class $04)
    dw OpenC1Case ; Selected action SelActionOpen (class $04)
    dw CloseC1Case ; Selected action SelActionClose (class $04)
    dw TakeC1Case ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_10:
    dw LookC1Bowl3 ; Selected action SelActionLook (class $04)
    dw OpenC1Bowl3 ; Selected action SelActionOpen (class $04)
    dw CloseC1Bowl3 ; Selected action SelActionClose (class $04)
    dw TakeC1Bowl3 ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw C1ContainerActionNoHere ; Selected action SelActionUse (class $04)

C1Act4_11:
    dw LookC1Gun3 ; Selected action SelActionLook (class $04)
    dw OpenC1Gun3 ; Selected action SelActionOpen (class $04)
    dw CloseC1Gun3 ; Selected action SelActionClose (class $04)
    dw TakeC1Gun3 ; Selected action SelActionTake (class $04)
    dw PlaceC1Container ; Selected action SelActionPut (class $04)
    dw UseC1Gun3 ; Selected action SelActionUse (class $04)
; END MODULE c1_type4_refs.asm
INCLUDE "c1_type4_scripts.asm"
; BEGIN MODULE c1_type5_refs.asm
; Type 5 has 78 item rows, each containing 4 script pointers.

C1Type5Refs:
    dw C1Act5_00
    dw C1Act5_01
    dw C1Act5_02
    dw C1Act5_03
    dw C1Act5_04
    dw C1Act5_05
    dw C1Act5_06
    dw C1Act5_07
    dw C1Act5_08
    dw C1Act5_09
    dw C1Act5_0A
    dw C1Act5_0B
    dw C1Act5_0C
    dw C1Act5_0D
    dw C1Act5_0E
    dw C1Act5_0F
    dw C1Act5_10
    dw C1Act5_11
    dw C1Act5_12
    dw C1Act5_13
    dw C1Act5_14
    dw C1Act5_15
    dw C1Act5_16
    dw C1Act5_17
    dw C1Act5_18
    dw C1Act5_19
    dw C1Act5_1A
    ; Pointer to C1Act5_1B; split bytes retain the interior label.
    db LOW(C1Act5_1B)
jr_006_700d:
    db HIGH(C1Act5_1B)
    dw C1Act5_1C
    dw C1Act5_1D
    dw C1Act5_1E
    dw C1Act5_1F
    dw C1Act5_20
    dw C1Act5_21
    dw C1Act5_22
    dw C1Act5_23
    dw C1Act5_24
    dw C1Act5_25
    dw C1Act5_26
    dw C1Act5_27
    dw C1Act5_28
    dw C1Act5_29
    dw C1Act5_2A
    dw C1Act5_2B
    dw C1Act5_2C
    dw C1Act5_2D
    dw C1Act5_2E
    dw C1Act5_2F
    dw C1Act5_30
    dw C1Act5_31
    dw C1Act5_32
    dw C1Act5_33
    dw C1Act5_34
    dw C1Act5_35
    dw C1Act5_36
    dw C1Act5_37
    dw C1Act5_38
    dw C1Act5_39
    dw C1Act5_3A
    dw C1Act5_3B
    dw C1Act5_3C
    dw C1Act5_3D
    dw C1Act5_3E
    dw C1Act5_3F
    dw C1Act5_40
    dw C1Act5_41
    dw C1Act5_42
    dw C1Act5_43
    dw C1Act5_44
    dw C1Act5_45
    dw C1Act5_46
    dw C1Act5_47
    dw C1Act5_48
    dw C1Act5_49
    dw C1Act5_4A
    dw C1Act5_4B
    dw C1Act5_4C
    dw C1Act5_4D

C1Act5_00:
    dw LookC1Door00 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door00 ; Selected action SelActionMove (class $05)

C1Act5_01:
    dw LookC1Door01 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door01 ; Selected action SelActionMove (class $05)

C1Act5_02:
    dw LookC1Door02 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door02 ; Selected action SelActionMove (class $05)

C1Act5_03:
    dw LookC1Door03 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door03 ; Selected action SelActionMove (class $05)

C1Act5_04:
    dw LookC1Door04 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door04 ; Selected action SelActionMove (class $05)

C1Act5_05:
    dw LookC1CellarDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1CellarDoor ; Selected action SelActionMove (class $05)

C1Act5_06:
    dw LookC1FrontDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door06 ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1FrontDoor ; Selected action SelActionMove (class $05)

C1Act5_07:
    dw LookC1Stairs ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1Stairs ; Selected action SelActionMove (class $05)

C1Act5_08:
    dw LookC1RackPassage ; Selected action SelActionLook (class $05)
    dw OpenC1RackPassage ; Selected action SelActionOpen (class $05)
    dw CloseC1RackPassage ; Selected action SelActionClose (class $05)
    dw MoveC1RackPassage ; Selected action SelActionMove (class $05)

C1Act5_09:
    dw LookC1CasinoDoor ; Selected action SelActionLook (class $05)
    dw OpenC1OneWayDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1OneWayDoor ; Selected action SelActionClose (class $05)
    dw MoveC1CasinoDoor ; Selected action SelActionMove (class $05)

C1Act5_0A:
    dw LookC1SewerLadder ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerLadder ; Selected action SelActionMove (class $05)

C1Act5_0B:
    dw C1PassageEmptyScript ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1CasinoPassage ; Selected action SelActionMove (class $05)

C1Act5_0C:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1SmallLiftDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1LiftDoor0C ; Selected action SelActionMove (class $05)

C1Act5_0D:
    dw MoveC1OfficePassage ; Selected action SelActionLook (class $05)
    dw MoveC1OfficePassage ; Selected action SelActionOpen (class $05)
    dw MoveC1OfficePassage ; Selected action SelActionClose (class $05)
    dw MoveC1OfficePassage ; Selected action SelActionMove (class $05)

C1Act5_0E:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1SmallLiftDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1OfficePassage ; Selected action SelActionMove (class $05)

C1Act5_0F:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1SmallLiftDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1LiftDoor0F ; Selected action SelActionMove (class $05)

C1Act5_10:
    dw LookC1Window10 ; Selected action SelActionLook (class $05)
    dw OpenC1PassageWindow ; Selected action SelActionOpen (class $05)
    dw CloseC1PassageWindow ; Selected action SelActionClose (class $05)
    dw MoveC1Window10 ; Selected action SelActionMove (class $05)

C1Act5_11:
    dw C1FireEscapeEmptyView ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1FireEscape11 ; Selected action SelActionMove (class $05)

C1Act5_12:
    dw LookC1Window12 ; Selected action SelActionLook (class $05)
    dw OpenC1PassageWindow ; Selected action SelActionOpen (class $05)
jr_006_7106:
    dw CloseC1PassageWindow ; Selected action SelActionClose (class $05)
    dw MoveC1Window12 ; Selected action SelActionMove (class $05)

C1Act5_13:
    dw LookC1FireEscape13 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1FireEscape13 ; Selected action SelActionMove (class $05)

C1Act5_14:
    dw LookC1Door14 ; Selected action SelActionLook (class $05)
    dw OpenC1Door14 ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    ; Pointer to $7688; split bytes retain the interior label.
    db LOW(MoveC1Door14) ; Selected action SelActionMove (class $05)
jr_006_7119:
    db HIGH(MoveC1Door14)

C1Act5_15:
    dw LookC1Door15 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1Door15 ; Selected action SelActionMove (class $05)

C1Act5_16:
    dw LookC1AlleyPassage16 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1AlleyPassage16 ; Selected action SelActionMove (class $05)

C1Act5_17:
    dw C1NewsstandEmptyView ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1NewsstandPassage ; Selected action SelActionMove (class $05)

C1Act5_18:
    dw LookC1Manhole18 ; Selected action SelActionLook (class $05)
    dw OpenC1Manhole ; Selected action SelActionOpen (class $05)
    dw CloseC1Manhole ; Selected action SelActionClose (class $05)
    dw MoveC1Manhole18 ; Selected action SelActionMove (class $05)

C1Act5_19:
    dw C1SewerEntryEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1PolicePassage ; Selected action SelActionMove (class $05)

C1Act5_1A:
    dw C1PoliceEntryEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1CarRearPassage ; Selected action SelActionMove (class $05)

C1Act5_1B:
    dw LookC1CarDoor1B ; Selected action SelActionLook (class $05)
    dw OpenC1Door1B ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1CarDoor1B ; Selected action SelActionMove (class $05)

C1Act5_1C:
    dw C1CarInteriorEntryEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1GunShopStreet ; Selected action SelActionMove (class $05)

C1Act5_1D:
    dw C1GunShopStreetEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1PeoriaPassage1D ; Selected action SelActionMove (class $05)

C1Act5_1E:
    dw LookC1GunShopDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1GunShopDoor ; Selected action SelActionMove (class $05)

C1Act5_1F:
    dw C1GunShopEntryEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1PeoriaPassage1F ; Selected action SelActionMove (class $05)

C1Act5_20:
    dw LookC1PoliceDoor ; Selected action SelActionLook (class $05)
    dw EnterC1PoliceStation ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw EnterC1PoliceStation ; Selected action SelActionMove (class $05)

C1Act5_21:
    dw C1PoliceDoorViewEnd ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1ConstructionPit ; Selected action SelActionMove (class $05)

C1Act5_22:
    dw LookC1Manhole22 ; Selected action SelActionLook (class $05)
    dw OpenC1Manhole ; Selected action SelActionOpen (class $05)
    dw CloseC1Manhole ; Selected action SelActionClose (class $05)
    dw MoveC1Manhole22 ; Selected action SelActionMove (class $05)

C1Act5_23:
    dw LookC1BlueCab26 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1BlueCab26 ; Selected action SelActionMove (class $05)

C1Act5_24:
    dw LookC1BlueCab42 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1BlueCab42 ; Selected action SelActionMove (class $05)

C1Act5_25:
    dw LookC1BlueCab44 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1BlueCab44 ; Selected action SelActionMove (class $05)

C1Act5_26:
    dw LookC1BlueCab46 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1BlueCab46 ; Selected action SelActionMove (class $05)

C1Act5_27:
    dw LookC1BlueCab48 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1BlueCab48 ; Selected action SelActionMove (class $05)

C1Act5_28:
    dw LookC1YellowCab27 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1YellowCab27 ; Selected action SelActionMove (class $05)

C1Act5_29:
    dw LookC1YellowCab43 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1YellowCab43 ; Selected action SelActionMove (class $05)

C1Act5_2A:
    dw LookC1YellowCab45 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1YellowCab45 ; Selected action SelActionMove (class $05)

C1Act5_2B:
    dw LookC1YellowCab47 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1YellowCab47 ; Selected action SelActionMove (class $05)

C1Act5_2C:
    dw LookC1YellowCab49 ; Selected action SelActionLook (class $05)
    dw C1DoorAlreadyOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1YellowCab49 ; Selected action SelActionMove (class $05)

C1Act5_2D:
    dw LookC1StanfordDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1StanfordDoor ; Selected action SelActionMove (class $05)

C1Act5_2E:
    dw LookC1PrivateLift ; Selected action SelActionLook (class $05)
    dw LookC1PrivateLift ; Selected action SelActionOpen (class $05)
    dw LookC1PrivateLift ; Selected action SelActionClose (class $05)
    dw LookC1PrivateLift ; Selected action SelActionMove (class $05)

C1Act5_2F:
    dw LookC1PrivateLift ; Selected action SelActionLook (class $05)
    dw OpenC1SmallLiftDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1PrivateLift2F ; Selected action SelActionMove (class $05)

C1Act5_30:
    dw LookC1PrivateLift30 ; Selected action SelActionLook (class $05)
    dw OpenC1SmallLiftDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1PrivateLift30 ; Selected action SelActionMove (class $05)

C1Act5_31:
    dw LookC1BungalowDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door31 ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1BungalowDoor ; Selected action SelActionMove (class $05)

C1Act5_32:
    dw LookC1OfficeDoor32 ; Selected action SelActionLook (class $05)
    dw LookC1OfficeDoor32 ; Selected action SelActionOpen (class $05)
    dw LookC1OfficeDoor32 ; Selected action SelActionClose (class $05)
    dw LookC1OfficeDoor32 ; Selected action SelActionMove (class $05)

C1Act5_33:
    dw LookC1OfficeDoor32 ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1OfficeDoor32 ; Selected action SelActionMove (class $05)

C1Act5_34:
    dw C1OfficeStairEmptyView ; Selected action SelActionLook (class $05)
    dw C1OfficeStairEmptyView ; Selected action SelActionOpen (class $05)
    dw C1OfficeStairEmptyView ; Selected action SelActionClose (class $05)
    dw C1OfficeStairEmptyView ; Selected action SelActionMove (class $05)

C1Act5_35:
    dw LookC1OfficeStairs ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1OfficeStairs ; Selected action SelActionMove (class $05)

C1Act5_36:
    ; Pointer to $7b82; split bytes retain the interior label.
    db LOW(LookC1DoctorDoor) ; Selected action SelActionLook (class $05)
jr_006_7223:
    db HIGH(LookC1DoctorDoor)
    dw OpenC1Door36 ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1DoctorDoor ; Selected action SelActionMove (class $05)

C1Act5_37:
    dw LookC1OfficeHall37 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1OfficeHall37 ; Selected action SelActionMove (class $05)

C1Act5_38:
    dw LookC1ShadowDoor ; Selected action SelActionLook (class $05)
    dw OpenC1ShadowDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1ShadowDoor ; Selected action SelActionMove (class $05)

C1Act5_39:
    dw LookC1EstatePassage39 ; Selected action SelActionLook (class $05)
    dw C1LiftDoorWontOpen ; Selected action SelActionOpen (class $05)
    dw CloseC1LiftDoor ; Selected action SelActionClose (class $05)
    dw MoveC1EstatePassage39 ; Selected action SelActionMove (class $05)

C1Act5_3A:
    dw C1EstateInnerEmptyView ; Selected action SelActionLook (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionOpen (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionClose (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionMove (class $05)

C1Act5_3B:
    dw C1EstateInnerEmptyView ; Selected action SelActionLook (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionOpen (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionClose (class $05)
    dw C1EstateInnerEmptyView ; Selected action SelActionMove (class $05)

C1Act5_3C:
    dw LookC1KitchenDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door3C ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1KitchenDoor ; Selected action SelActionMove (class $05)

C1Act5_3D:
    dw LookC1EstateStairs ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1EstateStairs ; Selected action SelActionMove (class $05)

C1Act5_3E:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1MasterBedroom ; Selected action SelActionMove (class $05)

C1Act5_3F:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1GuestBedroom ; Selected action SelActionMove (class $05)

C1Act5_40:
    dw LookC1LiftDoor ; Selected action SelActionLook (class $05)
    dw OpenC1Door ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw MoveC1BedroomLink ; Selected action SelActionMove (class $05)

C1Act5_41:
    dw LookC1SewerLadder41 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerLadder41 ; Selected action SelActionMove (class $05)

C1Act5_42:
    dw LookC1SewerLadder42 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerLadder42 ; Selected action SelActionMove (class $05)

C1Act5_43:
    dw LookC1SewerTunnel43 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerTunnel43 ; Selected action SelActionMove (class $05)

C1Act5_44:
    dw LookC1SewerTunnel44 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerTunnel44 ; Selected action SelActionMove (class $05)

C1Act5_45:
    dw LookC1SewerTunnel45 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerTunnel45 ; Selected action SelActionMove (class $05)

C1Act5_46:
    dw LookC1SewerTunnel46 ; Selected action SelActionLook (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionOpen (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionClose (class $05)
    dw MoveC1SewerTunnel46 ; Selected action SelActionMove (class $05)

C1Act5_47:
    dw LookC1TrunkDoor ; Selected action SelActionLook (class $05)
    dw OpenC1TrunkDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1Door ; Selected action SelActionClose (class $05)
    dw C1PassageActionRefusal ; Selected action SelActionMove (class $05)

C1Act5_48:
    dw C1Passage48Empty ; Selected action SelActionLook (class $05)
    dw C1Passage48Empty ; Selected action SelActionOpen (class $05)
    dw C1Passage48Empty ; Selected action SelActionClose (class $05)
    dw C1Passage48Empty ; Selected action SelActionMove (class $05)

C1Act5_49:
    dw LookC1MansionFrontDoor ; Selected action SelActionLook (class $05)
    dw OpenC1MansionFrontDoor ; Selected action SelActionOpen (class $05)
    dw CloseC1MansionFrontDoor ; Selected action SelActionClose (class $05)
    dw MoveC1MansionFrontDoor ; Selected action SelActionMove (class $05)

C1Act5_4A:
    dw C1TrailingPassageEmpty ; Selected action SelActionLook (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionOpen (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionClose (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionMove (class $05)

C1Act5_4B:
    dw C1TrailingPassageEmpty ; Selected action SelActionLook (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionOpen (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionClose (class $05)
jr_006_72d0:
    dw C1TrailingPassageEmpty ; Selected action SelActionMove (class $05)

C1Act5_4C:
    dw C1TrailingPassageEmpty ; Selected action SelActionLook (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionOpen (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionClose (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionMove (class $05)

C1Act5_4D:
    dw C1TrailingPassageEmpty ; Selected action SelActionLook (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionOpen (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionClose (class $05)
    dw C1TrailingPassageEmpty ; Selected action SelActionMove (class $05)
; END MODULE c1_type5_refs.asm
INCLUDE "c1_type5_scripts.asm"

Bank6Pad:
    ds $0028, $00
jr_006_7da6:
    ds $0005, $00
jr_006_7dab:
    ds $0255, $00

; End of bank 6.
