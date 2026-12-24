; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (Japan).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

SECTION "ROM Bank $007", ROMX[$4000], BANK[$7]

; BEGIN MODULE c2_type0_refs.asm
; Type 0 has 170 four-pointer rows and three nine-pointer rows.

C2Type0Refs:
    dw C2Act0_00
    dw C2Act0_01
    dw C2Act0_02
    dw C2Act0_03
    dw C2Act0_04
    dw C2Act0_05
    dw C2Act0_06
    dw C2Act0_07
    dw C2Act0_08
    dw C2Act0_09
    dw C2Act0_0A
    dw C2Act0_0B
    dw C2Act0_0C
    dw C2Act0_0D
    dw C2Act0_0E
    dw C2Act0_0F
    dw C2Act0_10
    dw C2Act0_11
    dw C2Act0_12
    dw C2Act0_13
    dw C2Act0_14
    dw C2Act0_15
    dw C2Act0_16
    dw C2Act0_17
    dw C2Act0_18
    dw C2Act0_19
    dw C2Act0_1A
    dw C2Act0_1B
    dw C2Act0_1C
    dw C2Act0_1D
    dw C2Act0_1E
    dw C2Act0_1F
    dw C2Act0_20
    dw C2Act0_21
    dw C2Act0_22
    dw C2Act0_23
    dw C2Act0_24
    dw C2Act0_25
    dw C2Act0_26
    dw C2Act0_27
    dw C2Act0_28
    dw C2Act0_29
    dw C2Act0_2A
    dw C2Act0_2B
    dw C2Act0_2C
    dw C2Act0_2D
    dw C2Act0_2E
    dw C2Act0_2F
    dw C2Act0_30
    dw C2Act0_31
    dw C2Act0_32
    dw C2Act0_33
    dw C2Act0_34
    dw C2Act0_35
    dw C2Act0_36
    dw C2Act0_37
    dw C2Act0_38
    dw C2Act0_39
    dw C2Act0_3A
    dw C2Act0_3B
    dw C2Act0_3C
    dw C2Act0_3D
    dw C2Act0_3E
    dw C2Act0_3F
    dw C2Act0_40
    dw C2Act0_41
    dw C2Act0_42
    dw C2Act0_43
    dw C2Act0_44
    dw C2Act0_45
    dw C2Act0_46
    dw C2Act0_47
    dw C2Act0_48
    dw C2Act0_49
    dw C2Act0_4A
    dw C2Act0_4B
    dw C2Act0_4C
    dw C2Act0_4D
    dw C2Act0_4E
    dw C2Act0_4F
    dw C2Act0_50
    dw C2Act0_51
    dw C2Act0_52
    dw C2Act0_53
    dw C2Act0_54
    dw C2Act0_55
    dw C2Act0_56
    dw C2Act0_57
    dw C2Act0_58
    dw C2Act0_59
    dw C2Act0_5A
    dw C2Act0_5B
    dw C2Act0_5C
    dw C2Act0_5D
    dw C2Act0_5E
    dw C2Act0_5F
    dw C2Act0_60
    dw C2Act0_61
    dw C2Act0_62
    dw C2Act0_63
    dw C2Act0_64
    dw C2Act0_65
    dw C2Act0_66
    dw C2Act0_67
    dw C2Act0_68
    dw C2Act0_69
    dw C2Act0_6A
    dw C2Act0_6B
    dw C2Act0_6C
    dw C2Act0_6D
    dw C2Act0_6E
    dw C2Act0_6F
    dw C2Act0_70
    dw C2Act0_71
    dw C2Act0_72
    dw C2Act0_73
    dw C2Act0_74
    dw C2Act0_75
    dw C2Act0_76
    dw C2Act0_77
    dw C2Act0_78
    dw C2Act0_79
    dw C2Act0_7A
    dw C2Act0_7B
    dw C2Act0_7C
    dw C2Act0_7D
    dw C2Act0_7E
    dw C2Act0_7F
    dw C2Act0_80
    dw C2Act0_81
    dw C2Act0_82
    dw C2Act0_83
    dw C2Act0_84
    dw C2Act0_85
    dw C2Act0_86
    dw C2Act0_87
    dw C2Act0_88
    dw C2Act0_89
    dw C2Act0_8A
    dw C2Act0_8B
    dw C2Act0_8C
    dw C2Act0_8D
    dw C2Act0_8E
    dw C2Act0_8F
    dw C2Act0_90
    dw C2Act0_91
    dw C2Act0_92
    dw C2Act0_93
    dw C2Act0_94
    dw C2Act0_95
    dw C2Act0_96
    dw C2Act0_97
    dw C2Act0_98
    ; Pointer to C2Act0_99; split bytes retain the interior label.
    db LOW(C2Act0_99)
jr_007_4133:
    db HIGH(C2Act0_99)
    ; Pointer to C2Act0_9A; split bytes retain the interior label.
    db LOW(C2Act0_9A)
jr_007_4135:
    db HIGH(C2Act0_9A)
    ; Pointer to C2Act0_9B; split bytes retain the interior label.
    db LOW(C2Act0_9B)
jr_007_4137:
    db HIGH(C2Act0_9B)
    dw C2Act0_9C
    dw C2Act0_9D
    dw C2Act0_9E
    dw C2Act0_9F
    dw C2Act0_A0
    dw C2Act0_A1
    dw C2Act0_A2
    dw C2Act0_A3
    dw C2Act0_A4
    dw C2Act0_A5
    dw C2Act0_A6
    dw C2Act0_A7
    dw C2Act0_A8
    dw C2Act0_A9
    dw C2Act0_AA
    dw C2Act0_AB
    dw C2Act0_AC

C2Act0_00:
    dw LookC2Tub ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_01:
    dw LookColdTap ; Selected action SelActionLook (class $01)
    dw OpenColdTap ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw CloseColdTap ; Selected action SelActionClose (class $01)

C2Act0_02:
    dw LookHotTap ; Selected action SelActionLook (class $01)
    dw OpenHotTap ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
jr_007_4170:
    dw CloseHotTap ; Selected action SelActionClose (class $01)

C2Act0_03:
jr_007_4172:
    dw LookBathMirror ; Selected action SelActionLook (class $00)
jr_007_4174:
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
jr_007_4176:
    dw BreakBathMirror ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_04:
    dw LookTowelRod ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_05:
    dw LookC2Sink ; Selected action SelActionLook (class $00)
    dw UseSinkTarget ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_06:
    dw LookGrimyWindow ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakGrimyGlass ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_07:
    dw LookRoomCurtain ; Selected action SelActionLook (class $01)
    dw OpenRoomCurtain ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw CloseRoomCurtain ; Selected action SelActionClose (class $01)

C2Act0_08:
    dw LookRoomMirror ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakRoomMirror ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_09:
    dw LookC2Bed ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0A:
    dw LookRoomArt ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0B:
    dw LookHotelTable ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0C:
    dw LookLitLamp ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0D:
    dw LookTackyLamp ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0E:
    dw LookC2LiftButton ; Selected action SelActionLook (class $00)
    dw CallVegasLift1 ; Selected action SelActionUse (class $00)
    dw CallVegasLift1 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_0F:
    dw ReadCasinoSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_10:
    dw LookShowdownArt ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_11:
    dw LookRedChair ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_12:
    dw LookC2Chair ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_13:
    dw LookCoffeeTable ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_14:
    dw ReadCashierSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_15:
    dw ShowChipPrice ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_16:
    dw LookCashCounter ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_17:
    dw LookCashierLady ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Cashier ; Selected action SelActionHit (class $00)
    dw TalkC2Cashier ; Selected action SelActionTalk (class $00)

C2Act0_18:
    dw LookBJTable ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_19:
    dw EndC2Scene ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_1A:
    dw ReadRudyTag ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_1B:
    dw LookC2Rudy ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Dealer ; Selected action SelActionHit (class $00)
    dw AskC2Dealer ; Selected action SelActionTalk (class $00)

C2Act0_1C:
    dw LookC2Tub ; Selected action SelActionLook (class $00)
    dw LookC2Tub ; Selected action SelActionUse (class $00)
    dw LookC2Tub ; Selected action SelActionHit (class $00)
    dw LookC2Tub ; Selected action SelActionTalk (class $00)

C2Act0_1D:
    dw LookC2Tub ; Selected action SelActionLook (class $00)
    dw LookC2Tub ; Selected action SelActionUse (class $00)
    dw LookC2Tub ; Selected action SelActionHit (class $00)
    dw LookC2Tub ; Selected action SelActionTalk (class $00)

C2Act0_1E:
    dw ReadCasinoAd ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_1F:
    dw LookLiftPanel ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_20:
    dw LookLift1Btn ; Selected action SelActionLook (class $00)
    dw TravelLift1 ; Selected action SelActionUse (class $00)
    dw TravelLift1 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_21:
    dw LookLift2Btn ; Selected action SelActionLook (class $00)
    dw TravelLift2 ; Selected action SelActionUse (class $00)
    dw TravelLift2 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_22:
    dw LookLift3Btn ; Selected action SelActionLook (class $00)
    dw TravelLift3 ; Selected action SelActionUse (class $00)
    dw TravelLift3 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_23:
    dw LookHotelArt1 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_24:
    dw LookHotelArt2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_25:
    dw LookPalmShade ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_26:
    dw LookEntryPalm ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_27:
    dw ReadHotelAwning ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_28:
    dw LookCactusThorn ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_29:
    dw LookDesertTree ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2A:
    dw LookHotRock ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2B:
    dw LookAnimalSkull ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2C:
    dw LookDesertGrass ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2D:
    dw LookDesertCactus ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2E:
    dw LookArchWin1 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakArchWin1 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_2F:
    dw LookArchWin2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakArchWin2 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_30:
    dw ReadVegasSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_31:
    dw LookWoodBench ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_32:
    dw ReadPlatform6 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_33:
    dw ReadPlatform7 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_34:
    dw ReadPlatform8 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_35:
    dw ReadPlatform9 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_36:
    dw ReadBaggageSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_37:
    dw LookC2Seller ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Person ; Selected action SelActionHit (class $00)
    dw TalkC2Seller ; Selected action SelActionTalk (class $00)

C2Act0_38:
    dw ViewTrains6To9 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_39:
    dw ViewTrains6To9 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_3A:
    dw ReadClaimSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_3B:
    dw LookScheduleBox ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_3C:
    dw LookAttendant ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Person ; Selected action SelActionHit (class $00)
    dw TalkAttendant ; Selected action SelActionTalk (class $00)

C2Act0_3D:
    dw LookCeilPlatform ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_3E:
    dw LookC2Train ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_3F:
    dw LookTrainSeats ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_40:
    dw LookTrainShade ; Selected action SelActionLook (class $01)
    dw TrainShadeNoOpen ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw ShadeClosedReply ; Selected action SelActionClose (class $01)

C2Act0_41:
    dw LookTrainWindow ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
Jump_007_4366:
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_42:
    dw ReadTrainDest ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_43:
    dw LookC2Conductor ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Conductor ; Selected action SelActionHit (class $00)
    dw TalkC2Conductor ; Selected action SelActionTalk (class $00)

C2Act0_44:
    dw LookChattyWoman ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Conductor ; Selected action SelActionHit (class $00)
    dw TalkChattyWoman ; Selected action SelActionTalk (class $00)

C2Act0_45:
    dw LookSeatMan ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Conductor ; Selected action SelActionHit (class $00)
    dw TalkSeatMan ; Selected action SelActionTalk (class $00)

C2Act0_46:
    dw LookYoungWoman ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Conductor ; Selected action SelActionHit (class $00)
    dw TalkYoungWoman ; Selected action SelActionTalk (class $00)

C2Act0_47:
    dw ReadPlatform2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_48:
    dw ReadPlatform3 ; Selected action SelActionLook (class $00)
jr_007_439c:
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_49:
    dw ReadPlatform4 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_4A:
    dw ReadPlatform5 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_4B:
    dw LookOldBench ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_4C:
    dw ViewTrains2To5 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_4D:
    dw ViewTrains2To5 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_4E:
    dw LookNewsStand ; Selected action SelActionLook (class $01)
    dw TryNewsShutter ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw NewsShutterClose ; Selected action SelActionClose (class $01)

C2Act0_4F:
    dw LookNewsSeller ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw DogDefendsNews ; Selected action SelActionHit (class $00)
    dw TalkNewsSeller ; Selected action SelActionTalk (class $00)

C2Act0_50:
    dw LookNewsDog ; Selected action SelActionLook (class $06)
    dw C2SceneQuestion ; Selected action SelActionOpen (class $06)
    dw UseDogTarget ; Selected action SelActionUse (class $06)
    dw SceneDropReply ; Selected action SelActionPut (class $06)
    dw PetC2Dog ; Selected action SelActionTake (class $06)
    dw C2SceneQuestion ; Selected action SelActionClose (class $06)
    dw DieFromC2Dog ; Selected action SelActionHit (class $06)
    dw TalkC2Dog ; Selected action SelActionTalk (class $06)
    dw C2SceneQuestion ; Selected action SelActionMove (class $06)

C2Act0_51:
    dw LookChiStnSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_52:
    dw LookChiWindow1 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakChiWindow1 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_53:
    dw LookChiWindow2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakChiWindow2 ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_54:
    dw LookCabMirror ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_55:
    dw LookGabby ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw GabbyPunchReply ; Selected action SelActionHit (class $00)
    dw TalkGabby ; Selected action SelActionTalk (class $00)

C2Act0_56:
    dw LookCabMeter ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_57:
    dw LookCabPoster ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_58:
    dw LookVacancySign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_59:
    dw LookSpiderWeb ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_5A:
jr_007_4434:
    dw LookLockMarks ; Selected action SelActionLook (class $01)
    dw C2LockedReply ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw MailClosedReply ; Selected action SelActionClose (class $01)

C2Act0_5B:
    dw LookDentedMail ; Selected action SelActionLook (class $01)
    dw C2LockedReply ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw MailClosedReply ; Selected action SelActionClose (class $01)

C2Act0_5C:
    dw LookC2ElkHead ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_5D:
    dw LookOMalleyPhoto ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_5E:
    dw LookHomeCouch ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_5F:
    dw LookHomeCurtain ; Selected action SelActionLook (class $01)
    dw OpenHomeCurtain ; Selected action SelActionOpen (class $01)
    ; Pointer to $4945; split bytes retain the interior label.
    db LOW(C2SceneQuestion) ; Selected action SelActionUse (class $01)
jr_007_4461:
    db HIGH(C2SceneQuestion)
    dw CloseHomeCurtain ; Selected action SelActionClose (class $01)

C2Act0_60:
    dw LookJoeWindow1 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw JoeWindowNoHit ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_61:
    dw LookC2Lamppost ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_62:
    dw LookC2Lamppost ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_63:
    dw LookNailedBoards ; Selected action SelActionLook (class $06)
    dw C2SceneQuestion ; Selected action SelActionOpen (class $06)
    dw C2SceneQuestion ; Selected action SelActionUse (class $06)
    dw SceneDropReply ; Selected action SelActionPut (class $06)
    dw NeedPullBoard ; Selected action SelActionTake (class $06)
    dw C2SceneQuestion ; Selected action SelActionClose (class $06)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $06)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $06)
    dw C2SceneQuestion ; Selected action SelActionMove (class $06)

C2Act0_64:
    dw LookSpiderWeb ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_65:
    dw LookDustWeb ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_66:
    dw LookDustCounter ; Selected action SelActionLook (class $01)
    dw C2SceneQuestion ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw C2SceneQuestion ; Selected action SelActionClose (class $01)

C2Act0_67:
    dw LookFlyWeb ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_68:
    dw LookJoeWindow2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakJoeWindow ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_69:
    dw LookCleanBottle ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw HitWineBottle ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_6A:
    dw LookWineCask ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_6B:
    dw LookWineSpigot ; Selected action SelActionLook (class $01)
    dw OpenWineTap ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw CloseWineTap ; Selected action SelActionClose (class $01)

C2Act0_6C:
    dw LookBottleRack ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_6D:
    dw LookBareBulb ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_6E:
    dw LookRoulette ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_6F:
    dw LookSplinterBoard ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchLooseBoard ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_70:
    dw LookBoardWindow ; Selected action SelActionLook (class $06)
    dw C2SceneQuestion ; Selected action SelActionOpen (class $06)
    dw C2SceneQuestion ; Selected action SelActionUse (class $06)
    dw SceneDropReply ; Selected action SelActionPut (class $06)
    dw NeedPullBoard ; Selected action SelActionTake (class $06)
    dw C2SceneQuestion ; Selected action SelActionClose (class $06)
    dw KnockLooseBoard ; Selected action SelActionHit (class $06)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $06)
    dw WindowBoarded ; Selected action SelActionMove (class $06)

C2Act0_71:
    dw LookFireEscape ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_72:
    dw LookBoardGap ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_73:
    dw LookOpenShade ; Selected action SelActionLook (class $01)
    dw ShadeIsOpen ; Selected action SelActionOpen (class $01)
    dw C2SceneQuestion ; Selected action SelActionUse (class $01)
    dw ShadeBrokenReply ; Selected action SelActionClose (class $01)

C2Act0_74:
    dw LookAcePoster ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
jr_007_451c:
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_75:
    dw LookBoxer1 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_76:
    dw LookBoxer2 ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_77:
    dw LookStreetLamp ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_78:
    dw LookPeepWindow ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw BreakPeepWindow ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_79:
    dw LookBarWindow ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    ; Pointer to $4945; split bytes retain the interior label.
    db LOW(C2SceneQuestion) ; Selected action SelActionTalk (class $00)
Call_007_4547:
    db HIGH(C2SceneQuestion)

C2Act0_7A:
Jump_007_4548:
    dw LookC2Hobo ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw PunchC2Hobo ; Selected action SelActionHit (class $00)
    dw TalkC2Hobo ; Selected action SelActionTalk (class $00)

C2Act0_7B:
    dw LookSugarLamp ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_7C:
    dw LookSugarBed ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneHitReply ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_7D:
    dw LookSugarTable ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_7E:
    dw ReadMorgueSign ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_7F:
    dw ReadMorgueBoard ; Selected action SelActionLook (class $00)
    dw C2SceneQuestion ; Selected action SelActionUse (class $00)
    dw C2SceneNoEffect ; Selected action SelActionHit (class $00)
    dw C2SceneQuestion ; Selected action SelActionTalk (class $00)

C2Act0_80:
    dw LookMorgueDesk ; Selected action SelActionLook (class $01)
    dw MorgueDeskBlocked ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw DeskCloseReply ; Selected action SelActionClose (class $01)

C2Act0_81:
    dw LookMorgueGate ; Selected action SelActionLook (class $01)
    ; Pointer to $51fb; split bytes retain the interior label.
    db LOW(OpenMorgueGate) ; Selected action SelActionOpen (class $01)
jr_007_4583:
    db HIGH(OpenMorgueGate)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseMorgueGate ; Selected action SelActionClose (class $01)

C2Act0_82:
    dw ReadStaffSign ; Selected action SelActionLook (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionUse (class $00)
jr_007_458b:
    db HIGH(SceneQuestion2)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_83:
    dw LookMorgueClerk ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw PunchMorgueClerk ; Selected action SelActionHit (class $00)
    dw TalkMorgueClerk ; Selected action SelActionTalk (class $00)

C2Act0_84:
    dw ReadPlate1 ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_85:
    dw ReadPlate2 ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_86:
    dw LookMorgueBody ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw NoSceneAnswer ; Selected action SelActionTalk (class $00)

C2Act0_87:
    dw LookScarBody ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw NoSceneAnswer ; Selected action SelActionTalk (class $00)

C2Act0_88:
    dw LookColdDrawer ; Selected action SelActionLook (class $01)
    dw OpenDrawer1 ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseDrawer1 ; Selected action SelActionClose (class $01)

C2Act0_89:
    dw LookMorgueRows ; Selected action SelActionLook (class $01)
    dw OpenDrawer2 ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseDrawer2 ; Selected action SelActionClose (class $01)

C2Act0_8A:
    dw ReadDrawerSign ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_8B:
    dw LookHamper ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_8C:
    dw LookDustWeb2 ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_45df:
    db HIGH(SceneQuestion2)

C2Act0_8D:
    dw LookC2Rope ; Selected action SelActionLook (class $00)
    dw UseC2Rope ; Selected action SelActionUse (class $00)
    dw CheckHandsHit ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_8E:
    dw LookTiedHands ; Selected action SelActionLook (class $00)
    dw C2HandsTied ; Selected action SelActionUse (class $00)
    dw CheckHandsHit ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_45ef:
    db HIGH(SceneQuestion2)

C2Act0_8F:
    dw LookNailCrate ; Selected action SelActionLook (class $00)
    dw UseNailCrate ; Selected action SelActionUse (class $00)
    dw PunchNailCrate ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_45f7:
    db HIGH(SceneQuestion2)

C2Act0_90:
    dw LookCleanHallWin ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakGoonsGlass ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_45ff:
    db HIGH(SceneQuestion2)

C2Act0_91:
    dw ReadCleanPrices ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_4607:
    db HIGH(SceneQuestion2)

C2Act0_92:
    dw LookLaundryDesk ; Selected action SelActionLook (class $01)
    dw OpenCleanCounter ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseCleanCounter ; Selected action SelActionClose (class $01)

C2Act0_93:
    dw LookDartBoard ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw HitDartBoard ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_94:
    dw LookOfficeDrape ; Selected action SelActionLook (class $01)
    dw OpenOfficeDrape ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    ; Pointer to $52e9; split bytes retain the interior label.
    db LOW(CloseOfficeDrape) ; Selected action SelActionClose (class $01)
jr_007_461f:
    db HIGH(CloseOfficeDrape)

C2Act0_95:
    dw LookSunWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakSunWindow ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_4627:
    db HIGH(SceneQuestion2)

C2Act0_96:
    ; Pointer to $4ec0; split bytes retain the interior label.
    db LOW(LookLeatherChair) ; Selected action SelActionLook (class $00)
Call_007_4629:
Jump_007_4629:
    db HIGH(LookLeatherChair)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_462f:
    db HIGH(SceneQuestion2)

C2Act0_97:
    dw ReadCleanSign ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_98:
    dw LookCleanWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakCleanWindow ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_99:
    dw LookDryTree ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_9A:
    dw LookCleanGlass ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakCleanGlass ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_9B:
    dw LookSwivelChair ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_4657:
    db HIGH(SceneQuestion2)

C2Act0_9C:
    dw LookCityWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
Jump_007_465c:
    dw BreakCityWin ; Selected action SelActionHit (class $00)
Jump_007_465e:
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_9D:
    dw LookVegasWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakVegasWin1 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_9E:
    dw LookThinBlinds ; Selected action SelActionLook (class $01)
    dw OpenThinBlinds ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseThinBlinds ; Selected action SelActionClose (class $01)

C2Act0_9F:
    dw LookWhiteBlinds ; Selected action SelActionLook (class $01)
    dw OpenWhiteBlinds ; Selected action SelActionOpen (class $01)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseWhiteBlinds ; Selected action SelActionClose (class $01)

C2Act0_A0:
    dw LookOfficeChair ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_467f:
    db HIGH(SceneQuestion2)

C2Act0_A1:
    dw LookFishPhoto ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_4687:
    db HIGH(SceneQuestion2)

C2Act0_A2:
    dw LookMobPhoto ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_A3:
    dw LookVegasWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakVegasWin2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_4697:
    db HIGH(SceneQuestion2)

C2Act0_A4:
    dw LookSilkCurtain ; Selected action SelActionLook (class $01)
    ; Pointer to $5297; split bytes retain the interior label.
    db LOW(OpenSilkCurtain) ; Selected action SelActionOpen (class $01)
jr_007_469b:
    db HIGH(OpenSilkCurtain)
    dw SceneQuestion2 ; Selected action SelActionUse (class $01)
    dw CloseSilkCurtain ; Selected action SelActionClose (class $01)

C2Act0_A5:
    dw LookSwivelChair2 ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_46a7:
    db HIGH(SceneQuestion2)

C2Act0_A6:
    dw LookC2Self ; Selected action SelActionLook (class $00)
    dw CheckHandsForUse ; Selected action SelActionUse (class $00)
    dw SceneQuestion2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_A7:
    dw LookEmptyPlace ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_A8:
    dw LookStickyWeb ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_A9:
    dw LookStickyWeb ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    dw SceneQuestion2 ; Selected action SelActionTalk (class $00)

C2Act0_AA:
    dw ReadPoliceSign ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw SceneNoEffect2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_46cf:
    db HIGH(SceneQuestion2)

C2Act0_AB:
jr_007_46d0:
    dw LookCleanGlass ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakPoliceWin1 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_46d7:
    db HIGH(SceneQuestion2)

C2Act0_AC:
    dw LookArchWindow ; Selected action SelActionLook (class $00)
    dw SceneQuestion2 ; Selected action SelActionUse (class $00)
    dw BreakPoliceWin2 ; Selected action SelActionHit (class $00)
    ; Pointer to $4f49; split bytes retain the interior label.
    db LOW(SceneQuestion2) ; Selected action SelActionTalk (class $00)
jr_007_46df:
    db HIGH(SceneQuestion2)
; END MODULE c2_type0_refs.asm
INCLUDE "c2_type0_scripts.asm"
; BEGIN MODULE c2_type1_refs.asm
; Type 1 action rows retain their original pointer counts.

C2Type1Refs:
    dw C2Act1_00
    dw C2Act1_01
    dw C2Act1_02
    dw C2Act1_03
    dw C2Act1_04
    dw C2Act1_05
    dw C2Act1_06
    dw C2Act1_07
    dw C2Act1_08
    dw C2Act1_09
    dw C2Act1_0A
    dw C2Act1_0B
    dw C2Act1_0C

C2Act1_00:
    dw LookC2Dresser ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_01:
    dw LookNightstand1 ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_02:
    dw LookC2Mailbox ; Selected action SelActionLook (class $01)
    dw OpenC2Mailbox ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Mailbox ; Selected action SelActionClose (class $01)

C2Act1_03:
    dw LookDiarySlot ; Selected action SelActionLook (class $01)
    dw OpenDiarySlot ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_04:
    dw LookEmptySlot ; Selected action SelActionLook (class $01)
    dw OpenEmptySlot ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_05:
    dw LookSiegelDesk ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_06:
    dw LookSiegelSafe ; Selected action SelActionLook (class $01)
    dw OpenSiegelSafe ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseSiegelSafe ; Selected action SelActionClose (class $01)

C2Act1_07:
    dw LookJoePhone ; Selected action SelActionLook (class $01)
    dw OpenJoePhone ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_08:
    dw LookNightstand2 ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_09:
    dw LookC2Wardrobe ; Selected action SelActionLook (class $06)
    dw OpenC2Wardrobe ; Selected action SelActionOpen (class $06)
    dw RejectC2Container ; Selected action SelActionUse (class $06)
    dw WardrobeDropReply ; Selected action SelActionPut (class $06)
    dw WardrobeCantDo ; Selected action SelActionTake (class $06)
    dw CloseC2Wardrobe ; Selected action SelActionClose (class $06)
    dw BreakWardMirror ; Selected action SelActionHit (class $06)
    dw WardrobeNoAnswer ; Selected action SelActionTalk (class $06)
    dw WardrobeQuestion ; Selected action SelActionMove (class $06)

C2Act1_0A:
    dw LookMahogDesk ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_0B:
    dw LookSolidDesk ; Selected action SelActionLook (class $01)
    dw OpenC2Container ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseC2Container ; Selected action SelActionClose (class $01)

C2Act1_0C:
    dw LookSecretDesk ; Selected action SelActionLook (class $01)
    dw OpenSecretDesk ; Selected action SelActionOpen (class $01)
    dw RejectC2Container ; Selected action SelActionUse (class $01)
    dw CloseSecretDesk ; Selected action SelActionClose (class $01)
; END MODULE c2_type1_refs.asm
INCLUDE "c2_type1_scripts.asm"
; BEGIN MODULE c2_type2_refs.asm
; Type 2 action rows retain their original pointer counts.

C2Type2Refs:
    dw C2Act2_00
    dw C2Act2_01
    dw C2Act2_02
    dw C2Act2_03

C2Act2_00:
    dw LookC2Washer ; Selected action SelActionLook (class $02)
    dw OpenC2Washer ; Selected action SelActionOpen (class $02)
    dw UseC2Washer ; Selected action SelActionUse (class $02)
    dw CloseC2Washer ; Selected action SelActionClose (class $02)

C2Act2_01:
    dw LookWickerBin ; Selected action SelActionLook (class $02)
    dw OpenC2Group ; Selected action SelActionOpen (class $02)
    dw RejectC2Group ; Selected action SelActionUse (class $02)
    dw CloseC2Group ; Selected action SelActionClose (class $02)

C2Act2_02:
    dw LookFoodTrash ; Selected action SelActionLook (class $02)
    dw OpenC2Group ; Selected action SelActionOpen (class $02)
    dw RejectC2Group ; Selected action SelActionUse (class $02)
    dw CloseC2Group ; Selected action SelActionClose (class $02)

C2Act2_03:
    dw LookMaloneDesk ; Selected action SelActionLook (class $02)
    dw OpenC2Group ; Selected action SelActionOpen (class $02)
    dw RejectC2Group ; Selected action SelActionUse (class $02)
    dw CloseC2Group ; Selected action SelActionClose (class $02)
; END MODULE c2_type2_refs.asm
INCLUDE "c2_type2_scripts.asm"
; BEGIN MODULE c2_type3_refs.asm
; Type 3 action rows retain their original pointer counts.

C2Type3Refs:
    dw C2Act3_00
    dw C2Act3_01
    dw C2Act3_02
    dw C2Act3_03
    dw C2Act3_04
    dw C2Act3_05
    dw C2Act3_06
    dw C2Act3_07
    dw C2Act3_08
    dw C2Act3_09
    dw C2Act3_0A
    dw C2Act3_0B
    dw C2Act3_0C
    dw C2Act3_0D
    dw C2Act3_0E
    dw C2Act3_0F
    dw C2Act3_10
    dw C2Act3_11
    dw C2Act3_12
    dw C2Act3_13
    dw C2Act3_14
    dw C2Act3_15
    dw C2Act3_16
    dw C2Act3_17
    dw C2Act3_18
    dw C2Act3_19
    dw C2Act3_1A
    dw C2Act3_1B
    dw C2Act3_1C
    dw C2Act3_1D
    dw C2Act3_1E
    dw C2Act3_1F
    dw C2Act3_20
    dw C2Act3_21
    dw C2Act3_22
    dw C2Act3_23
    dw C2Act3_24
    dw C2Act3_25
    dw C2Act3_26
    dw C2Act3_27
    dw C2Act3_28
    dw C2Act3_29
    dw C2Act3_2A
    dw C2Act3_2B
    dw C2Act3_2C
    dw C2Act3_2D
    dw C2Act3_2E
    dw C2Act3_2F
    dw C2Act3_30
    dw C2Act3_31
    dw C2Act3_32
    dw C2Act3_33
    dw C2Act3_34
    dw C2Act3_35
    dw C2Act3_36
    dw C2Act3_37
    dw C2Act3_38
    dw C2Act3_39
    dw C2Act3_3A
    dw C2Act3_3B
    dw C2Act3_3C
    dw C2Act3_3D
    dw C2Act3_3E
    dw C2Act3_3F
    dw C2Act3_40
    dw C2Act3_41
    dw C2Act3_42
    dw C2Act3_43
    dw C2Act3_44
    dw C2Act3_45
    dw C2Act3_46
    dw C2Act3_47
    dw C2Act3_48
    dw C2Act3_49
    dw C2Act3_4A
    dw C2Act3_4B
    dw C2Act3_4C
    dw C2Act3_4D
    dw C2Act3_4E
    dw C2Act3_4F
    dw C2Act3_50
    dw C2Act3_51
    dw C2Act3_52
    dw C2Act3_53
    dw C2Act3_54
    dw C2Act3_55
    dw C2Act3_56
    dw C2Act3_57
    dw C2Act3_58
    dw C2Act3_59
    dw C2Act3_5A
    dw C2Act3_5B

C2Act3_00:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_01:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_02:
    dw LookC2Bullet ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_03:
    dw LookC2Cell ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_04:
    dw LookC2Chip ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_05:
    dw LookC2Towel ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw C2Sc3_08 ; Selected action SelActionTake (class $03)

C2Act3_06:
    dw LookC2Key1 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_07:
    dw LookBoxingClip ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_08:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_09:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_0A:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_0B:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_0C:
    dw ReadC2License1 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_0D:
    dw LookEmptyPack ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_0E:
    dw ReadStogieRing ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw UseC2Ring ; Selected action SelActionPut (class $03)
    dw TakeC2Ring ; Selected action SelActionTake (class $03)

C2Act3_0F:
    dw LookC2Pillow ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Pillow ; Selected action SelActionTake (class $03)

C2Act3_10:
    dw ReadPayNote ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_11:
    dw ReadC2Timetable ; Selected action SelActionLook (class $04)
    dw OpenC2Timetable ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Timetable ; Selected action SelActionTake (class $04)
    dw CloseC2Timetable ; Selected action SelActionClose (class $04)

C2Act3_12:
    dw LookC2Plant1 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Plant1 ; Selected action SelActionTake (class $03)

C2Act3_13:
    dw LookC2Pot ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Pot ; Selected action SelActionTake (class $03)

C2Act3_14:
    dw LookC2Ashtray ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Ashtray ; Selected action SelActionTake (class $03)

C2Act3_15:
    dw LookC2Plant2 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Plant2 ; Selected action SelActionTake (class $03)

C2Act3_16:
    dw LookC2Plant3 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Plant3 ; Selected action SelActionTake (class $03)

C2Act3_17:
    dw LookLiftButton ; Selected action SelActionLook (class $06)
    dw ItemCannotOpen ; Selected action SelActionOpen (class $06)
    dw UseLift4Button ; Selected action SelActionUse (class $06)
    dw PutC2Item ; Selected action SelActionPut (class $06)
    dw TakeLiftButton ; Selected action SelActionTake (class $06)
    dw RejectC2Item ; Selected action SelActionClose (class $06)
    dw PressLift4 ; Selected action SelActionHit (class $06)
    dw ItemNoAnswer ; Selected action SelActionTalk (class $06)
    dw RejectC2Item ; Selected action SelActionMove (class $06)

C2Act3_18:
    dw ReadC2Photo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Photo ; Selected action SelActionTake (class $03)

C2Act3_19:
    dw ReadBondLetter ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
jr_007_5727:
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_1A:
    dw ReadC2Pamphlet ; Selected action SelActionLook (class $04)
    dw OpenC2Pamphlet ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Pamphlet ; Selected action SelActionTake (class $04)
    dw CloseC2Pamphlet ; Selected action SelActionClose (class $04)

C2Act3_1B:
    dw ReadC2News3 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2News3 ; Selected action SelActionTake (class $03)

C2Act3_1C:
    dw ReadC2News4 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2News4 ; Selected action SelActionTake (class $03)

C2Act3_1D:
    dw ReadVinnyLetter ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_1E:
    dw LookC2Bottle ; Selected action SelActionLook (class $06)
    dw ItemCannotOpen ; Selected action SelActionOpen (class $06)
    dw UseC2Item ; Selected action SelActionUse (class $06)
    dw PutC2Item ; Selected action SelActionPut (class $06)
    dw TakeC2Bottle ; Selected action SelActionTake (class $06)
    dw RejectC2Item ; Selected action SelActionClose (class $06)
    dw BreakC2Bottle ; Selected action SelActionHit (class $06)
    dw ItemNoAnswer ; Selected action SelActionTalk (class $06)
    dw RejectC2Item ; Selected action SelActionMove (class $06)

C2Act3_1F:
    dw LookCrackedLamp ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeCrackedLamp ; Selected action SelActionTake (class $03)

C2Act3_20:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_21:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_22:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

; Loose CELL 23 retains the knife Look target; Take uses the shared pickup.
C2Act3_23:
    dw LookC2Knife ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_24:
    dw LookC2Knife ; Selected action SelActionLook (class $04)
    dw OpenC2Knife ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Item ; Selected action SelActionTake (class $04)
    dw CloseC2Knife ; Selected action SelActionClose (class $04)

C2Act3_25:
    dw LookC2Key2 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_26:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_27:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_28:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_29:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_2A:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_2B:
    dw LookC2Ammo ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_2C:
    dw LookJuiceCan ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeJuiceCan ; Selected action SelActionTake (class $03)

C2Act3_2D:
    dw LookC2Key3 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_2E:
    dw LookC2Duck ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_2F:
    dw LookSiegelDiary ; Selected action SelActionLook (class $04)
    dw OpenSiegelDiary ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Item ; Selected action SelActionTake (class $04)
    dw CloseSiegelDiary ; Selected action SelActionClose (class $04)

C2Act3_30:
    dw ReadSugarCard ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_31:
    dw LookPencil ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_32:
    dw LookC2Key4 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_33:
    dw LookTissue ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeTissue ; Selected action SelActionTake (class $03)

C2Act3_34:
    dw LookPillow ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakePillow ; Selected action SelActionTake (class $03)

C2Act3_35:
    dw LookPerfume ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakePerfume ; Selected action SelActionTake (class $03)

C2Act3_36:
    dw ReadSugarNews ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeSugarNews ; Selected action SelActionTake (class $03)

C2Act3_37:
    dw LookC2Dress ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_38:
    dw LookSugarClothes ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_39:
    dw ReadMcMNote ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_3A:
    dw LookMcMUniform ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_3B:
    dw LookDeposits ; Selected action SelActionLook (class $04)
    dw OpenDeposits ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Item ; Selected action SelActionTake (class $04)
    dw CloseDeposits ; Selected action SelActionClose (class $04)

C2Act3_3C:
    dw LookC2Key5 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_3D:
    dw LookC2Money ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_3E:
    dw LookBondLicense ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_3F:
    dw LookClaimTicket ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_40:
    dw LookSoap ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_41:
    dw LookC2Key6 ; Selected action SelActionLook (class $03)
    dw UseC2Key ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_42:
    dw LookMagnet ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeMagnet ; Selected action SelActionTake (class $03)

C2Act3_43:
    dw ReadFramePhoto ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeFramePhoto ; Selected action SelActionTake (class $03)

C2Act3_44:
    dw LookC2Ledger ; Selected action SelActionLook (class $04)
    dw OpenC2Ledger ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Item ; Selected action SelActionTake (class $04)
    dw CloseC2Ledger ; Selected action SelActionClose (class $04)

C2Act3_45:
    dw LookC2HatRack ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2HatRack ; Selected action SelActionTake (class $03)

C2Act3_46:
    dw LookPaperweight ; Selected action SelActionLook (class $06)
    dw ItemCannotOpen ; Selected action SelActionOpen (class $06)
    dw UseC2Item ; Selected action SelActionUse (class $06)
    dw PutC2Item ; Selected action SelActionPut (class $06)
    dw TakePaperweight ; Selected action SelActionTake (class $06)
    dw NoC2ItemEffect ; Selected action SelActionClose (class $06)
    dw SplitPaperweight ; Selected action SelActionHit (class $06)
    dw ItemNoAnswer ; Selected action SelActionTalk (class $06)
    dw RejectC2Item ; Selected action SelActionMove (class $06)

C2Act3_47:
    dw LookC2Dart ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Dart ; Selected action SelActionTake (class $03)

C2Act3_48:
    dw LookDartBase ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeDartBase ; Selected action SelActionTake (class $03)

C2Act3_49:
    dw LookC2Opener ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_4A:
    dw LookOldSandwich ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_4B:
    dw LookDeskMat ; Selected action SelActionLook (class $04)
    dw ItemCannotOpen ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeDeskMat ; Selected action SelActionTake (class $04)
    dw RejectC2Item ; Selected action SelActionClose (class $04)

C2Act3_4C:
    dw LookFramedPhoto ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_4D:
    dw ReadBondLetter ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_4E:
    dw ReadCompanyList ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

C2Act3_4F:
    dw LookC2Banana ; Selected action SelActionLook (class $04)
    dw PeelC2Banana ; Selected action SelActionOpen (class $04)
    dw UseC2Item ; Selected action SelActionUse (class $04)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Banana ; Selected action SelActionTake (class $04)
    dw RejectC2Item ; Selected action SelActionClose (class $04)

C2Act3_50:
    dw LookBlackBook ; Selected action SelActionLook (class $04)
    dw OpenBlackBook ; Selected action SelActionOpen (class $04)
    ; Pointer to $5981; split bytes retain the interior label.
    db LOW(UseC2Item) ; Selected action SelActionUse (class $04)
jr_007_590e:
    db HIGH(UseC2Item)
    dw PutC2Item ; Selected action SelActionPut (class $04)
    dw TakeC2Item ; Selected action SelActionTake (class $04)
    dw CloseBlackBook ; Selected action SelActionClose (class $04)

C2Act3_51:
    dw LookTag1 ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeTag1 ; Selected action SelActionTake (class $03)

C2Act3_52:
    dw LookTag2 ; Selected action SelActionLook (class $03)
    ; Pointer to $5981; split bytes retain the interior label.
    db LOW(UseC2Item) ; Selected action SelActionUse (class $03)
jr_007_5920:
    db HIGH(UseC2Item)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeTag2 ; Selected action SelActionTake (class $03)

C2Act3_53:
    dw LookC2Peel ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw TakeC2Item ; Selected action SelActionTake (class $03)

; COIN 54 has a cash-ten conversion entry, but its Look and Take pointers are silent exits.
C2Act3_54:
    dw ItemSilentAction ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw ItemSilentAction ; Selected action SelActionTake (class $03)

C2Act3_55:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_56:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_57:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_58:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_59:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_5A:
    dw LookC2AmmoAlt ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw PutC2Item ; Selected action SelActionPut (class $03)
    dw AmmoNotNeeded ; Selected action SelActionTake (class $03)

C2Act3_5B:
    dw ReadStogieRing ; Selected action SelActionLook (class $03)
    dw UseC2Item ; Selected action SelActionUse (class $03)
    dw UseC2Ring ; Selected action SelActionPut (class $03)
    dw TakeC2Ring2 ; Selected action SelActionTake (class $03)
; END MODULE c2_type3_refs.asm
INCLUDE "c2_type3_scripts.asm"
; BEGIN MODULE c2_type4_refs.asm
; Type 4 action rows retain their original pointer counts.

C2Type4Refs:
    dw C2Act4_00
    dw C2Act4_01
    dw C2Act4_02
    dw C2Act4_03
    dw C2Act4_04
    dw C2Act4_05
    dw C2Act4_06
    dw C2Act4_07
    dw C2Act4_08
    dw C2Act4_09
    dw C2Act4_0A
    dw C2Act4_0B
    dw C2Act4_0C
    dw C2Act4_0D
    dw C2Act4_0E
    dw C2Act4_0F
    dw C2Act4_10
    dw C2Act4_11
    dw C2Act4_12
    dw C2Act4_13
    dw C2Act4_14
    dw C2Act4_15
    dw C2Act4_16
    dw C2Act4_17

C2Act4_00:
    dw LookC2Trench ; Selected action SelActionLook (class $04)
    dw OpenC2Pocket ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Trench ; Selected action SelActionTake (class $04)
    dw CloseC2Pocket ; Selected action SelActionClose (class $04)

C2Act4_01:
    dw LookC2Pants ; Selected action SelActionLook (class $04)
    dw OpenC2Pocket ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pants ; Selected action SelActionTake (class $04)
    dw CloseC2Pocket ; Selected action SelActionClose (class $04)

C2Act4_02:
    dw LookC2Wallet1 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_03:
    dw ReadC2News1 ; Selected action SelActionLook (class $04)
    dw OpenC2News1 ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_04:
    dw LookC2Suitcase ; Selected action SelActionLook (class $04)
    dw OpenC2Suitcase ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Suitcase ; Selected action SelActionTake (class $04)
    dw CloseC2Suitcase ; Selected action SelActionClose (class $04)

C2Act4_05:
    dw LookC2Laundry2 ; Selected action SelActionLook (class $04)
    dw OpenC2Laundry2 ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_06:
    dw LookC2Envelope1 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_07:
    dw LookC2Envelope2 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_08:
    dw LookC2Coat ; Selected action SelActionLook (class $04)
    dw OpenC2Coat ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Coat ; Selected action SelActionTake (class $04)
    dw CloseC2Pocket ; Selected action SelActionClose (class $04)

C2Act4_09:
    dw LookC2Gun ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_0A:
    dw LookC2Lamp ; Selected action SelActionLook (class $03)
    dw UsePackOnTarget ; Selected action SelActionUse (class $03)
    dw UseC2Pack ; Selected action SelActionPut (class $03)
    dw TakeC2Lamp ; Selected action SelActionTake (class $03)

C2Act4_0B:
    dw LookC2Drawer ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Drawer ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_0C:
    dw LookC2Box1 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_0D:
    dw LookC2Trench ; Selected action SelActionLook (class $04)
    dw LookC2Trench ; Selected action SelActionOpen (class $04)
    dw LookC2Trench ; Selected action SelActionUse (class $04)
    dw LookC2Trench ; Selected action SelActionPut (class $04)
    dw LookC2Trench ; Selected action SelActionTake (class $04)
    dw LookC2Trench ; Selected action SelActionClose (class $04)

C2Act4_0E:
    dw LookMoldyBox ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeMoldyBox ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_0F:
    dw LookC2Trench ; Selected action SelActionLook (class $04)
    dw LookC2Trench ; Selected action SelActionOpen (class $04)
    dw LookC2Trench ; Selected action SelActionUse (class $04)
    dw LookC2Trench ; Selected action SelActionPut (class $04)
    dw LookC2Trench ; Selected action SelActionTake (class $04)
    dw LookC2Trench ; Selected action SelActionClose (class $04)

C2Act4_10:
    dw LookC2Vacuum ; Selected action SelActionLook (class $04)
    dw OpenC2Vacuum ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_11:
    dw LookC2VacBag ; Selected action SelActionLook (class $04)
    dw OpenC2VacBag ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw NoC2PackEffect ; Selected action SelActionClose (class $04)

C2Act4_12:
    dw LookC2Envelope3 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_13:
    dw LookC2Box2 ; Selected action SelActionLook (class $04)
    dw OpenC2Box2 ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Box2 ; Selected action SelActionTake (class $04)
    dw CloseC2Box2 ; Selected action SelActionClose (class $04)

C2Act4_14:
    dw LookC2Wallet2 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_15:
    dw LookC2SoapBox ; Selected action SelActionLook (class $04)
    dw OpenC2SoapBox ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2SoapBox ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_16:
    dw LookC2Box3 ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)

C2Act4_17:
    dw LookC2PaperBag ; Selected action SelActionLook (class $04)
    dw OpenC2Pack ; Selected action SelActionOpen (class $04)
    dw UsePackOnTarget ; Selected action SelActionUse (class $04)
    dw UseC2Pack ; Selected action SelActionPut (class $04)
    dw TakeC2Pack ; Selected action SelActionTake (class $04)
    dw CloseC2Pack ; Selected action SelActionClose (class $04)
; END MODULE c2_type4_refs.asm
INCLUDE "c2_type4_scripts.asm"

Bank7Pad:
    ds $016d, $00
Jump_007_7066:
    ds $0300, $00
Jump_007_7366:
    ds $0300, $00
Jump_007_7666:
    ds $0300, $00
Jump_007_7966:
    ds $01e6, $00
Call_007_7b4c:
    ds $0222, $00
Call_007_7d6e:
    ds $00c1, $00
Jump_007_7e2f:
    ds $0137, $00
Jump_007_7f66:
    ds $009a, $00

; End of bank 7.
