; --- bj_session.asm ---

; Restore the saved scene before Rudy's parting message.
RunBlackjack:
    ld a, [wSceneId]
    ld [wBJSavedScene], a
    call FadeOut
    call HideTextWindow
    call BlankOam
    call ResetBJDeck
    call LoadBJTable
    call PlayBJRounds
    call FadeOut
    ld a, $ff
    ldh [hBgLoaded], a
    ldh [hObjLoaded], a
    ld a, [wBJSavedScene]
    ld [wSceneId], a
    call ReloadC2View
    ld a, [wBJExit]
    cp BJExitAfterHand
    ret nz

    ld a, $4e
    call ShowMsg3 ; Message Text18Message4A: ルーディーは こまったように / ささやいた。[PAGE] / 「・・・エース。 /  ボスが さっきから こっちを /  にらんでいるんだ。[PAGE] /  ひょっと...
    ret

; --- bj_map.asm ---

; Load the card graphics and table map with the LCD off.
LoadBJMap:
Call_029_6971:
    call RequestTimer
    call DisableLcd
    call LoadCardGfx
    ld a, UiMapIdBlackjackTable
    call ReadUiMap
    call StopTimer
    call RestoreLcd
    ret

; --- bj_rounds.asm ---

; Carry the previous bet into each round. The first proposal is the maximum.
PlayBJRounds:
Call_029_6986:
    xor a
    ld [wBJExit], a
    ld a, BJMaxBet
    ld [wBJBet], a

BJRoundResetDeck:
jr_029_698f:
    call ResetBJDeck

BJRoundCheck:
Jump_029_6992:
    ld a, [wChips]
    cp $00
    jr nz, BJRoundCheckDeck

    ld a, BJTextNoChips
    call ShowBJText
    ld a, $8c
    call WaitTicks
    jp BJRoundExit

; Choose the dealing mode before checking whether to reshuffle.
BJRoundCheckDeck:
jr_029_69a6:
    call SetBJBias
    ld a, [wBJLeft]
    cp BJMinCardsForRound
    jr nc, BJRoundPlayHand

    ld a, BJTextShuffle
    call ShowBJText
    ld a, JpBJTextShuffleLine2
    call ShowBJText
    ld a, $27
    call PlayAudio
    ld a, $8c
    call WaitTicks
    call ShowBJPause
    jr BJRoundResetDeck

; Reveal only the second player card before betting. The dealer keeps the first card face down.
BJRoundPlayHand:
jr_029_69c9:
    call ShowBJChips
    call ClearBJHands
    call DealBJFirst4
    ld a, BJPlayerSecondSlot
    call ShowBJHandCard
    call ChooseBJBet
    ld a, BJDealerSecondSlot
    call ShowBJHandCard
    ld a, BJPlayerFirstSlot
    call ShowBJHandCard
    call ShowBJPause
    call PlayBJPlayer
    ld a, $3c
    call WaitTicks
    call PlayBJDealer
    call ShowBJPause
    ld a, [wBJExit]
    cp BJExitAfterHand
    ret z

    ld a, BJTextChips
    call ShowBJText
    call ShowBJChips
    ld a, BJTextPlayAgain
    call ShowBJText
    ld a, $00
    ld [wBJChoice], a
    ld a, $10
    ld [wBJResult], a
    call ChooseBJAction
    call SubmitOam
    ld a, [wBJChoice]
    cp $00
    jr nz, BJRoundFinishPrompt

    call LoadBJTable
    jp BJRoundCheck

BJRoundFinishPrompt:
jr_029_6a25:
    call SubmitOam
    call ShowBJPause
    ld a, BJTextLeave
    call ShowBJText
    ld a, $3c
    call WaitTicks

BJRoundExit:
Jump_029_6a35:
    ret

; --- bj_pause.asm ---

; Clear the prompt with three single-row writes.
ShowBJPause:
Call_029_6a36:
    ld a, JpListMarkBJClear
    ld [wListMark], a
    ld a, $00
    ld [wTextX], a
    ld a, $0d
    ld [wTextY], a
    call ShowListText
    call SubmitMapQueue
    ld a, $00
    ld [wTextX], a
    ld a, $0f
    ld [wTextY], a
    call ShowListText
    call SubmitMapQueue
    ld a, $00
    ld [wTextX], a
    ld a, $11
    ld [wTextY], a
    call ShowListText
    call SubmitMapQueue
    ld a, $1e
    call WaitTicks
    ret

; --- bj_first.asm ---

; Walk BJFirstSlots backwards. Draw the back in each empty slot before storing its card.
DealBJFirst4:
Call_029_6a71:
    ld d, a
    ld a, $03
    ldh [hBJLoop], a
    ld a, $00
    ldh [hBJLoop+1], a
    ld a, d

BJDealFirstSlot:
jr_029_6a7b:
    ld bc, BJFirstSlots
    ldh a, [hBJLoop]
    ld l, a
    ldh a, [hBJLoop+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    call ShowBJHandCard
    ld bc, BJFirstSlots
    ldh a, [hBJLoop]
    ld l, a
    ldh a, [hBJLoop+1]
    ld h, a
    add hl, bc
    ld a, [hl]
    ldh [hBJSlot], a
    call DealBJRandom
    ld a, $20
    call WaitTicks
    ldh a, [hBJLoop]
    dec a
    ldh [hBJLoop], a
    bit 7, a
    jr z, BJDealFirstSlot

    ret

BJFirstSlots:
    db BJPlayerSecondSlot, BJPlayerFirstSlot, BJDealerSecondSlot, BJDealerFirstSlot

; --- bj_sum.asm ---

; Start with each ace worth 11. Scan all six slots, counting only occupied ones.
SumBJHand:
Call_029_6aac:
    xor a
    ld [wBJTotal], a
    ld [wBJAces], a
    ld [wBJCount], a
    ld de, BJHandSize - 1

BJSumNextSlot:
jr_029_6ab9:
    ld a, [wBJHandPtr]
    ld l, a
    ld a, [wBJHandPtr+1]
    ld h, a
    add hl, de
    ld a, [hl]
    cp $00
    jr z, BJSumCardFace

    push af
    ld a, [wBJCount]
    inc a
    ld [wBJCount], a
    pop af

; Card zero contributes no points.
BJSumCardFace:
jr_029_6ad0:
    ld l, a
    ld h, $00
    ld bc, BJCardFaces
    add hl, bc
    ld a, [hl]
    and BJPointsMask
    cp BJAcePoints
    jr nz, BJSumAddFace

    push af
    ld a, [wBJAces]
    inc a
    ld [wBJAces], a
    pop af

BJSumAddFace:
jr_029_6ae7:
    ld hl, wBJTotal
    add [hl]
    ld [hl], a
    dec de
    bit 7, d
    jr z, BJSumNextSlot

; Check again after each ace reduction so a soft 21 gets the same marker.
BJSumCheckTwentyOne:
jr_029_6af1:
    cp BJTargetScore
    jr nz, BJSumReduceAces

    ld a, [wBJCount]
    cp $02
    jr nz, BJSumLongTwentyOne

    ld a, BJScoreNatural
    ld [wBJTotal], a
    ret

BJSumLongTwentyOne:
jr_029_6b02:
    ld a, BJScoreLong21
    ld [wBJTotal], a
    ret

; Count one ace as 1 instead of 11, then test the new total.
BJSumReduceAces:
jr_029_6b08:
    cp BJTargetScore + 1
    jr c, BJSumStoreTotal

    ld a, [wBJAces]
    cp $00
    jr z, BJSumBust

    ld a, [wBJAces]
    dec a
    ld [wBJAces], a
    ld a, [wBJTotal]
    sub BJAceReduction
    ld [wBJTotal], a
    jr BJSumCheckTwentyOne

BJSumBust:
jr_029_6b24:
    xor a

BJSumStoreTotal:
jr_029_6b25:
    ld [wBJTotal], a
    ret

; --- bj_bet.asm ---

; Save the balance in wBJFunds. The chip display doubles as the bet selector.
ChooseBJBet:
Call_029_6b29:
    ld a, [wChips]
    ld [wBJFunds], a
    xor a
    call ShowBJText
    ld a, [wBJBet]
    ld hl, wChips
    cp [hl]
    jr nc, BJBetDrawAmount

    ld [wChips], a

BJBetDrawAmount:
jr_029_6b3f:
    ld a, $00
    ld [wTextX], a
    ld a, $0f
    ld [wTextY], a
    ld a, C2ListMarkBJBet
    ld [wListMark], a
    call ShowListText
    call SubmitMapQueue

; Right and down raise the bet. A confirms before any direction takes effect.
BJBetPollInput:
jr_029_6b54:
    call NextRandom
    call PollJoy
    ld a, [wJoyPress]
    and PADF_A | PADF_LEFT | PADF_RIGHT | PADF_UP | PADF_DOWN
    jr z, BJBetPollInput

    bit PADB_A, a
    jr nz, BJBetConfirm

    and PADF_DOWN | PADF_RIGHT
    jr z, BJBetDecrease

    ld a, [wChips]
    cp BJMaxBet
    jr z, BJBetPollInput

    ld hl, wBJFunds
    cp [hl]
    jr z, BJBetPollInput

    ld a, [wChips]
    inc a
    ld [wChips], a
    jr BJBetDrawAmount

BJBetDecrease:
jr_029_6b7f:
    ld a, [wChips]
    cp BJMinBet
    jr z, BJBetPollInput

    ld a, [wChips]
    dec a
    ld [wChips], a
    jr BJBetDrawAmount

; Replace the displayed bet with the balance after the wager.
BJBetConfirm:
jr_029_6b8f:
    ld a, $00
    ld [wTextX], a
    ld a, $11
    ld [wTextY], a
    ld a, C2ListMarkBJBet
    ld [wListMark], a
    call ShowListText
    call SubmitMapQueue
    ld a, BJTextBetConfirmed
    call ShowBJText
    ld a, [wChips]
    ld [wBJBet], a
    ld a, [wBJFunds]
    ld hl, wBJBet
    sub [hl]
    ld [wChips], a
    ld a, $1e
    call WaitTicks
    jp ShowBJChips

; --- bj_dealer.asm ---

; A player natural wins before the dealer reveals a card, even if both hands are natural.
PlayBJDealer:
Call_029_6bc1:
    ld a, [wBJPlayer]
    cp BJScoreNatural
    jr nz, BJDealerCheckPlayerZero

BJPlayerWin:
Jump_029_6bc8:
jr_029_6bc8:
    ld a, BJResultWin
    jp PayBJResult

BJDealerCheckPlayerZero:
jr_029_6bcd:
    cp BJScoreBust
    jr nz, BJDealerReveal

BJPlayerLose:
Jump_029_6bd1:
jr_029_6bd1:
    ld a, BJResultLoss
    jp PayBJResult

; A = 0 selects the hidden first card, then the dealer hand.
BJDealerReveal:
jr_029_6bd6:
    xor a
    call ShowBJHandCard
    xor a
    call ScoreBJHand
    ld [wBJDealer], a

; At 17 or more, compare scores immediately. Below 17, a lead can still end the hand.
BJDealerTurnLoop:
jr_029_6be1:
    ld a, $20
    call WaitTicks
    ld a, [wBJDealer]
    cp BJDealerStandMin
    jr nc, BJDealerCompareFinal

    ld a, [wBJDealer]
    ld hl, wBJPlayer
    cp [hl]
    jr nz, BJDealerCheckLead

    ld a, [wBJBias]
    cp BJBiasRandom
    jr nz, BJDealerDealBiased

; In random mode a tie below 17 also loses. Comparing the mode with zero clears carry.
BJDealerCheckLead:
jr_029_6bfd:
    jr nc, BJPlayerLose

    ld a, [wBJBias]
    cp BJBiasRandom
    jr z, BJDealerDealRandom

; Only one side uses DealBJNear21. The other gets DealBJBelow.
BJDealerDealBiased:
jr_029_6c06:
    ld a, [wBJDealer]
    ld [wBJTarget], a
    ld a, [wBJNextD]
    ldh [hBJSlot], a
    ld a, [wBJBias]
    cp BJBiasDealerNear21
    jr nz, BJDealerDealBelow

    call DealBJNear21
    jr BJDealerShowNewCard

BJDealerDealBelow:
jr_029_6c1d:
    call DealBJBelow
    jr BJDealerShowNewCard

BJDealerDealRandom:
jr_029_6c22:
    ld a, [wBJNextD]
    ldh [hBJSlot], a
    call DealBJRandom

BJDealerShowNewCard:
jr_029_6c2a:
    ld a, [wBJNextD]
    call ShowBJHandCard
    xor a
    call ScoreBJHand
    ld [wBJDealer], a
    cp BJScoreBust
    jr z, BJPlayerWin

    cp BJScoreNatural
    jr z, BJPlayerLose

    bit BJScoreSpecialBit, a
    jr nz, BJDealerCompareFinal

    ld a, [wBJNextD]
    inc a
    ld [wBJNextD], a
    cp BJPlayerFirstSlot
    jr nz, BJDealerTurnLoop

; Keep the encoded scores for the comparison so a natural outranks a longer 21.
BJDealerCompareFinal:
jr_029_6c4e:
    ld a, [wBJDealer]
    ld hl, wBJPlayer
    cp [hl]
    jr z, BJDealerTie

    jp nc, BJPlayerLose

    jp BJPlayerWin

; Fall through with BJResultTie.
BJDealerTie:
jr_029_6c5d:
    xor a

; --- bj_result.asm ---

; Return the stake on a tie. A win pays twice the bet, or four times for a natural.
PayBJResult:
Jump_029_6c5e:
    ld [wBJResult], a
    ; Tie, loss and win occupy consecutive text entries. Only a win changes the cue.
    add BJTextResultBase
    call ShowBJText
    ld a, [wBJResult]
    and $02
    add $24
    call PlayAudio
    ld a, $20
    call WaitTicks
    xor a
    ld [wBJPayout], a
    ld a, [wBJResult]
    cp BJResultTie
    jr z, BJResultReturnBet

    cp BJResultLoss
    jr z, BJResultPayChips

    ld a, [wBJBet]
    add a
    ld [wBJPayout], a
    ld a, [wBJPlayer]
    cp BJScoreNatural
    jr nz, BJResultPayChips

    ld a, [wBJPayout]
    add a
    ld [wBJPayout], a
    jr BJResultPayChips

BJResultReturnBet:
jr_029_6c9b:
    ld a, [wBJBet]
    ld [wBJPayout], a

BJResultPayChips:
jr_029_6ca1:
    jp PayBJChips

; --- bj_player.asm ---

; An opening 21 skips the prompt. After each hit, stop on a bust, a 21 or the sixth card.
PlayBJPlayer:
Call_029_6ca4:
    ld a, $01
    call ScoreBJHand
    ld [wBJPlayer], a
    cp BJScoreBust
    jr z, BJPlayerChooseAction

    bit BJScoreSpecialBit, a
    ret nz

BJPlayerChooseAction:
jr_029_6cb3:
    ld a, BJTextHitOrStand
    call ShowBJText
    xor a
    ld [wBJChoice], a
    ld [wBJResult], a
    call ChooseBJAction
    ld a, [wBJChoice]
    cp $00
    jr nz, BJPlayerStand

    ld a, [wBJBias]
    cp BJBiasRandom
    jr z, BJPlayerDealRandom

    ld a, [wBJPlayer]
    ld [wBJTarget], a
    ld a, [wBJNextP]
    ldh [hBJSlot], a
    ld a, [wBJBias]
    cp BJBiasDealerNear21
    jr nz, BJPlayerDealNear21

    call DealBJBelow
    jr BJPlayerShowNewCard

BJPlayerDealNear21:
jr_029_6ce7:
    call DealBJNear21
    jr BJPlayerShowNewCard

BJPlayerDealRandom:
jr_029_6cec:
    ld a, [wBJNextP]
    ldh [hBJSlot], a
    call DealBJRandom

BJPlayerShowNewCard:
jr_029_6cf4:
    ld a, [wBJNextP]
    call ShowBJHandCard
    call SubmitOam
    call ShowBJPause
    ld a, $01
    call ScoreBJHand
    ld [wBJPlayer], a
    cp BJScoreBust
    jr z, BJPlayerDone

    bit BJScoreSpecialBit, a
    jr nz, BJPlayerDone

    ld a, [wBJNextP]
    inc a
    ld [wBJNextP], a
    cp BJHandSlotCount
    jr nz, BJPlayerChooseAction

BJPlayerDone:
jr_029_6d1b:
    ret

BJPlayerStand:
jr_029_6d1c:
    call SubmitOam
    call ShowBJPause
    ret

; --- bj_action.asm ---

; Hit/stand and replay share this cursor. wBJChoice holds the horizontal offset.
ChooseBJAction:
Call_029_6d23:
jr_029_6d23:
    ld a, [wBJChoice]
    add $70
    ld [wCursorX], a
    ld a, $7d
    ld [wCursorY], a
    call DrawBankCursor
    call SubmitOam

BJActionPollInput:
jr_029_6d36:
    call NextRandom
    call PollJoy
    ld a, [wJoyPress]
    and PADF_LEFT | PADF_RIGHT | PADF_A
    jr z, BJActionPollInput

    bit PADB_A, a
    jr nz, BJActionConfirm

    and PADF_LEFT
    jr z, BJActionSelectStand

    ld a, $19
    call PlayAudio
    xor a
    ld [wBJChoice], a
    jr ChooseBJAction

BJActionSelectStand:
jr_029_6d56:
    ld a, $19
    call PlayAudio
    ld a, $1c
    ld [wBJChoice], a
    jr ChooseBJAction

BJActionConfirm:
jr_029_6d62:
    ld a, $19
    call PlayAudio
    ret

; --- bj_card.asm ---

; Slot A holds a card ID. ID zero draws a card back.
ShowBJHandCard:
Call_029_6d68:
    ld [wBJSlot], a
    ld l, a
    ld h, $00
    ld bc, wBJCards
    add hl, bc
    ld a, [hl]
    ld [wBJCard], a
    ld l, a
    ld h, $00
    ld bc, BJCardFaces
    add hl, bc
    ld a, [hl]
    ld [wBJFace], a
    ld a, $25
    call PlayAudio
    call DrawBJCard
    ret

; --- bj_deal.asm ---

; Reject zero and IDs outside the deck. StoreBJCard retries duplicates.
DealBJRandom:
Call_029_6d8a:
Jump_029_6d8a:
jr_029_6d8a:
    call NextRandom
    ldh a, [hRandByte]
    cp $00
    jr z, DealBJRandom

    cp BJPlayableCardLimit
    jr nc, DealBJRandom

    ld [wBJDraw], a
    ld [wBJBitId], a
    ldh a, [hBJLoop]
    ld [wBJCard], a
    ldh a, [hBJSlot]
    ld [wBJFace], a

; Card IDs start at 1. Subtract one before indexing the bitmap, most significant bit first.
StoreBJCard:
Jump_029_6da7:
    ld a, [wBJBitId]
    dec a
    ld [wBJBitId], a
    srl a
    srl a
    srl a
    ldh [hBJByte], a
    ld a, [wBJBitId]
    and $07
    ldh [hBJBit], a
    ldh a, [hBJByte]
    ld l, a
    ld h, $00
    ld bc, wBJUsed
    add hl, bc
    ld a, [hl]
    push af
    ldh a, [hBJBit]
    ld l, a
    ld h, $00
    ld bc, BJMasks
    add hl, bc
    pop af
    and [hl]
    jr z, BJStoreUnusedCard

    ld a, [wBJCard]
    ldh [hBJLoop], a
    ld a, [wBJFace]
    ldh [hBJSlot], a
    jr DealBJRandom

; Mark and store the card. Callers decide when to reveal it.
BJStoreUnusedCard:
jr_029_6de1:
    ldh a, [hBJByte]
    ld l, a
    ld h, $00
    ld bc, wBJUsed
    add hl, bc
    ld a, [hl]
    push hl
    push af
    ldh a, [hBJBit]
    ld l, a
    ld h, $00
    ld bc, BJMasks
    add hl, bc
    pop af
    or [hl]
    pop hl
    ld [hl], a
    ld a, [wBJCard]
    ldh [hBJLoop], a
    ld a, [wBJFace]
    ldh [hBJSlot], a
    ld l, a
    ld h, $00
    ld bc, wBJCards
    add hl, bc
    ld a, [wBJDraw]
    ld [hl], a
    ld a, [wBJLeft]
    dec a
    ld [wBJLeft], a
    jp ShowBJLeft

BJMasks:
    db $80, $40, $20, $10, $08, $04, $02, $01

; --- bj_target_deal.asm ---

; Search for the gap to 21 only when a single card can fill it.
DealBJNear21:
    ldh a, [hBJLoop]
    ld [wBJCard], a
    ldh a, [hBJSlot]
    ld [wBJFace], a
    ld a, BJTargetScore

BJNear21ComputeGap:
jr_029_6e2d:
    ld hl, wBJTarget
    sub [hl]
    ld [hl], a
    jr z, BJNear21RandomFallback

    cp BJAcePoints + 1
    jr nc, BJNear21RandomFallback

; Only bit 7 signals failure here. A zero candidate still reaches StoreBJCard.
BJTargetPickRank:
jr_029_6e38:
    call PickBJRank
    bit 7, a
    jr nz, BJNear21RandomFallback

    ld [wBJDraw], a
    ld [wBJBitId], a
    jp StoreBJCard

BJNear21RandomFallback:
jr_029_6e48:
    ld a, [wBJCard]
    ldh [hBJLoop], a
    ld a, [wBJFace]
    ldh [hBJSlot], a
    jp DealBJRandom

; With fewer than nine points to 21, request a ten. Otherwise use the gap between hands.
DealBJBelow:
Call_029_6e55:
    ldh a, [hBJLoop]
    ld [wBJCard], a
    ldh a, [hBJSlot]
    ld [wBJFace], a
    ld a, BJTargetScore
    ld hl, wBJTarget
    sub [hl]
    ld [hl], a
    cp $09
    jr nc, BJBelowUseScoreGap

    ld a, BJTenPoints
    ld [wBJTarget], a
    jr BJTargetPickRank

; Player minus dealer minus one can exceed 11. Only zero and negative bytes fail.
BJBelowUseScoreGap:
jr_029_6e71:
    ld a, [wBJPlayer]
    ld hl, wBJDealer
    sub [hl]
    dec a
    ld [wBJTarget], a
    cp $00
    jr z, BJBelowRandomFallback

    bit 7, a
    jr z, BJTargetPickRank

BJBelowRandomFallback:
jr_029_6e84:
    ld a, [wBJCard]
    ldh [hBJLoop], a
    ld a, [wBJFace]
    ldh [hBJSlot], a
    jp DealBJRandom

; --- bj_rank.asm ---

; Handle all ten-point ranks together. An ace can also be found as the lowest rank.
PickBJRank:
Call_029_6e91:
    ld a, [wBJTarget]
    cp BJTenPoints
    jp z, PickBJTen

    cp BJAcePoints
    jr z, BJScanAceGroup

; Try lower ranks until one has an unused suit. Return $ff if none do.
ScanBJRanks:
Jump_029_6e9d:
jr_029_6e9d:
    ld a, [wBJTarget]
    dec a
    ld [wBJTarget], a
    bit 7, a
    jr z, BJScanRankGroup

    ld a, $ff
    ret

; Each bitmap byte covers two ranks. Select the high or low four bits.
BJScanRankGroup:
jr_029_6eab:
    srl a
    ldh [hBJByte], a
    ld a, [wBJTarget]
    and $01
    ldh [hBJHalf], a
    ldh a, [hBJByte]
    ld l, a
    ld h, $00
    ld bc, wBJUsed
    add hl, bc
    ld a, [hl]
    ld [wBJScan], a
    push af
    ldh a, [hBJHalf]
    ld l, a
    ld h, $00
    ld bc, BJHalfMasks
    add hl, bc
    pop af
    and [hl]
    cp [hl]
    jr z, ScanBJRanks

    ld a, [wBJTarget]
    and $01
    jr z, BJScanRankBase

    ldh a, [hBJByte]
    ld l, a
    ld h, $00
    ld bc, wBJUsed
    add hl, bc
    ld a, [hl]
    add a
    add a
    add a
    add a
    ld [wBJScan], a

; The rank table stores the starting ID minus one.
BJScanRankBase:
jr_029_6eea:
    ld a, [wBJTarget]
    ldh [hBJRank], a
    ld l, a
    ld h, $00
    ld bc, BJRankBases
    add hl, bc
    ld a, [hl]
    ld [wBJScanId], a

; Advance past used suits. StoreBJCard rechecks the resulting ID.
BJScanRankBit:
jr_029_6efa:
    ld a, [wBJScanId]
    inc a
    ld [wBJScanId], a
    ld a, [wBJScan]
    sla a
    ld [wBJScan], a
    jr c, BJScanRankBit

    ld a, [wBJScanId]
    ret

; Try the four aces first, then search ten-point cards.
BJScanAceGroup:
jr_029_6f0f:
    xor a
    ld [wBJScanId], a
    ld a, [wBJUsed]
    ld [wBJScan], a
    and $f0
    cp $f0
    jr nz, BJScanRankBit

    ld a, [wBJTarget]
    dec a
    ld [wBJTarget], a

; IDs 37 through 52 span the bottom half of byte 4 and the playable bits in bytes 5 and 6.
PickBJTen:
Jump_029_6f26:
    ld a, $24
    ld [wBJScan], a
    ld a, $04
    ldh [hBJByte], a
    ldh [hBJBit], a

BJScanTenCard:
jr_029_6f31:
    ld a, [wBJScan]
    inc a
    ld [wBJScan], a
    ldh a, [hBJByte]
    ld l, a
    ld h, $00
    ld bc, wBJUsed
    add hl, bc
    ld a, [hl]
    push af
    ldh a, [hBJBit]
    ld l, a
    ld h, $00
    ld bc, BJMasks
    add hl, bc
    pop af
    and [hl]
    jr z, BJScanTenFound

    ldh a, [hBJBit]
    inc a
    ldh [hBJBit], a
    cp $08
    jr nz, BJScanTenCard

    xor a
    ldh [hBJBit], a
    ldh a, [hBJByte]
    inc a
    ldh [hBJByte], a
    cp BJUsedBitmapBytes
    jr nz, BJScanTenCard

    ld a, [wBJTarget]
    dec a
    ld [wBJTarget], a
    jp ScanBJRanks

BJScanTenFound:
jr_029_6f6f:
    ld a, [wBJScan]
    ret

; --- bj_rank_tbl.asm ---

BJHalfMasks:
    db $f0, $0f

; Index 5 probes IDs 21..24 but uses base $12, yielding IDs 19..22.
; Large DealBJBelow targets can index past this table into SetBJBias.
BJRankBases:
    db $00, $04, $08, $0c, $10, $12, $18, $1c, $20

; --- bj_bias.asm ---

; High cash or chips give the dealer the near-21 draw. Rudy can also end the session.
SetBJBias:
    ld a, [wC2Cash+1]
    cp HIGH(BJHighCash)
    jr nc, BJBiasHighFunds

    ld a, [wChips]
    cp BJHighChips
    jr c, BJBiasLowFunds

; If Rudy recognizes Ace, finish this hand but skip the replay prompt.
BJBiasHighFunds:
jr_029_6f8c:
    ld a, C2RudyKnows
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, BJBiasSetOne

    ld a, BJExitAfterHand
    ld [wBJExit], a

BJBiasSetOne:
jr_029_6f9d:
    ld a, BJBiasDealerNear21
    jr BJBiasStoreMode

; Below both thresholds, recognition gives Ace the near-21 draw. Otherwise deal at random.
BJBiasLowFunds:
jr_029_6fa1:
    ld a, C2RudyKnows
    call ReadObjFlag
    ld a, [wStateResult]
    and $01
    jr z, BJBiasStoreMode

    ld a, BJBiasPlayerNear21

BJBiasStoreMode:
jr_029_6faf:
    ld [wBJBias], a
    ret

; --- bj_reset.asm ---

; Clear both hands and reserve their first two slots for the opening deal.
ClearBJHands:
Call_029_6fb3:
    xor a
    ld [wBJDealer], a
    ld [wBJPlayer], a
    ld c, BJLastHandSlot
    ld hl, wBJCards

BJClearHandSlots:
jr_029_6fbf:
    ld [hl+], a
    dec c
    bit 7, c
    jr z, BJClearHandSlots

    ld a, BJDealerFirstExtraSlot
    ld [wBJNextD], a
    ld a, BJPlayerFirstExtraSlot
    ld [wBJNextP], a
    ret

; The loop clears bytes 0..5. In the last byte, mark the four unused bits as taken.
ResetBJDeck:
Call_029_6fd0:
    xor a
    ld c, BJUsedBitmapBytes - 2
    ld hl, wBJUsed

BJClearUsedCardBytes:
jr_029_6fd6:
    ld [hl+], a
    dec c
    bit 7, c
    jr z, BJClearUsedCardBytes

    ld a, BJUnusedCardBits
    ld [wBJUsed + BJUsedBitmapBytes - 1], a
    ld a, BJPlayableCardLimit - 1
    ld [wBJLeft], a
    ret

; --- bj_score.asm ---

; A = 0 for the dealer, 1 for Ace. Return the encoded score after drawing the result.
ScoreBJHand:
Call_029_6fe7:
    push af
    cp $00
    jr nz, BJScorePlayerHand

    ld a, LOW(wBJCards + BJDealerFirstSlot)
    ld [wBJHandPtr], a
    ld a, HIGH(wBJCards + BJDealerFirstSlot)
    ld [wBJHandPtr+1], a
    jr BJScoreSumHand

BJScorePlayerHand:
jr_029_6ff8:
    ld a, LOW(wBJCards + BJPlayerFirstSlot)
    ld [wBJHandPtr], a
    ld a, HIGH(wBJCards + BJPlayerFirstSlot)
    ld [wBJHandPtr+1], a

BJScoreSumHand:
jr_029_7002:
    call SumBJHand
    ld a, [wBJTotal]
    bit BJScoreSpecialBit, a
    jr z, BJScoreCheckBust

    cp BJScoreNatural
    jr nz, BJScoreShowTotal

    ; The saved hand selector picks the dealer or player message in each pair.
    pop af
    or BJTextNaturalBase
    call ShowBJText
    ld a, [wBJTotal]
    ret

BJScoreCheckBust:
jr_029_701a:
    cp BJScoreBust
    jr nz, BJScoreShowTotal

    pop af
    or BJTextBustBase
    call ShowBJText
    ld a, [wBJTotal]
    ret

; Reuse the ace counter to save the score. Display $95 as 21, then restore the marker.
BJScoreShowTotal:
jr_029_7028:
    ld [wBJAces], a
    and BJScoreDisplayMask
    ld [wBJTotal], a
    pop af
    xor a
    ld [wTextX], a
    ld a, $0d
    ld [wTextY], a
    ld a, C2ListMarkBJScore
    ld [wListMark], a
    call ShowListText
    call SubmitMapQueue
    ld a, [wBJAces]
    ld [wBJTotal], a
    ret

; --- bj_ui.asm ---

; Queue the two-tile deck counter, replacing a leading zero with a blank.
ShowBJLeft:
Call_029_704c:
Jump_029_704c:
    ld a, [wBJLeft]
    call SplitBJDigits
    ld a, $02
    ld [wBJRect], a
    ld a, $01
    ld [wBJRect+1], a
    ld a, [wBJDigits]
    cp $00
    jr nz, BJLeftNonzeroTens

    ld a, BJCounterBlank
    jr BJLeftWriteDigits

BJLeftNonzeroTens:
jr_029_7067:
    or BJCounterDigitBase

; wBJRect holds the dimensions immediately before the two digit tiles.
BJLeftWriteDigits:
jr_029_7069:
    ld [wBJDigits], a
    ld a, [wBJDigits+1]
    or BJCounterDigitBase
    ld [wBJDigits+1], a
    ld l, LOW(wBJRect)
    ld h, HIGH(wBJRect)
    ld bc, _SCRN0 + 17
    call QueueTileRect
    call SubmitMapQueue
    ret

; Store the tens and ones of A in wBJDigits.
SplitBJDigits:
Call_029_7082:
    ld [wBJDigits+1], a
    xor a
    ld [wBJDigits], a

BJSplitDigitsLoop:
jr_029_7089:
    ld a, [wBJDigits+1]
    cp $0a
    jr c, BJSplitDigitsDone

    ld a, [wBJDigits+1]
    sub $0a
    ld [wBJDigits+1], a
    ld a, [wBJDigits]
    inc a
    ld [wBJDigits], a
    jr BJSplitDigitsLoop

BJSplitDigitsDone:
jr_029_70a1:
    ret

; At the balance cap, return before subtracting the last chip from wBJPayout.
PayBJChips:
Jump_029_70a2:
    ld a, BJTextChips
    call ShowBJText
    ld a, [wBJPayout]
    cp $00
    jr z, BJPayNothing

BJPayNextChip:
jr_029_70ae:
    ld a, [wChips]
    inc a
    ld [wChips], a
    call ShowBJChips
    ld a, $23
    call PlayAudio
    ld a, $08
    call WaitTicks
    ld a, [wChips]
    cp ChipBalanceMax
    jr z, BJPayDelay

    ld a, [wBJPayout]
    dec a
    ld [wBJPayout], a
    jr nz, BJPayNextChip

BJPayDelay:
jr_029_70d2:
    ld a, $28
    call WaitTicks
    ret

BJPayNothing:
jr_029_70d8:
    call ShowBJChips
    ld a, $3c
    call WaitTicks
    ret

; Reuse the inventory label for the chip balance.
ShowBJChips:
Call_029_70e1:
Jump_029_70e1:
    ld a, $0c
    ld [wTextX], a
    ld a, $0d
    ld [wTextY], a
    ld a, C2ListNameChips
    ld [wListName], a
    ld a, C2ListMarkChips
    ld [wListMark], a
    call ShowListText
    call SubmitMapQueue
    ret

; Show the chip balance only when there are enough cards and chips to start a round.
LoadBJTable:
Call_029_70fc:
    call FadeOut
    call LoadBJMap
    ld a, BJTextDealer
    call ShowBJText
    ld a, BJTextPlayer
    call ShowBJText
    call ShowBJLeft
    ld a, [wChips]
    cp $00
    jr z, BJTableFadeIn

    ld a, [wBJLeft]
    cp BJMinCardsForRound
    jr c, BJTableFadeIn

    ld a, BJTextChips
    call ShowBJText
    call ShowBJChips

BJTableFadeIn:
jr_029_7125:
    call FadeIn
    ret

; A selects both a coordinate pair and a Case II list entry. Preserve BC and DE.
ShowBJText:
Call_029_7129:
    push de
    push bc
    push af
    add BJTextBase
    ld [wListMark], a
    pop af
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, BJTextCoords
    add hl, bc
    ld a, [hl+]
    ld [wTextX], a
    ld a, [hl]
    ld [wTextY], a
    call ShowListText
    call SubmitMapQueue
    pop bc
    pop de
    ret

; The slot determines the map destination. The card ID selects a prefixed rectangle.
DrawBJCard:
Call_029_714b:
    ld a, [wBJSlot]
    ld l, a
    ld h, $00
    add hl, hl
    ld bc, BJCardDests
    add hl, bc
    ld a, [hl+]
    ld b, [hl]
    ld c, a
    ld a, [wBJCard]
    ld l, a
    ld h, $00
    add hl, hl
    ld de, BJCardPtrs
    add hl, de
    ld a, [hl+]
    ld h, [hl]
    ld l, a
    inc hl
    call QueueMapRect
    call SubmitMapQueue
    ret

; --- bj_ui_tbl.asm ---

; Top left of each card, in hand slot order.
BJCardDests:
    dw BJDealerMapStart
    dw BJDealerMapStart + 1 * BJCardWidth
    dw BJDealerMapStart + 2 * BJCardWidth
    dw BJDealerMapStart + 3 * BJCardWidth
    dw BJDealerMapStart + 4 * BJCardWidth
    dw BJDealerMapStart + 5 * BJCardWidth

    dw BJPlayerMapStart
    dw BJPlayerMapStart + 1 * BJCardWidth
    dw BJPlayerMapStart + 2 * BJCardWidth
    dw BJPlayerMapStart + 3 * BJCardWidth
    dw BJPlayerMapStart + 4 * BJCardWidth
    dw BJPlayerMapStart + 5 * BJCardWidth

BJTextCoords:
    db $00, $0d ; text $00: bet prompt
    db $04, $11 ; text $01: bet confirmation
    db $00, $0f ; text $02: player action prompt
    db $00, $0f ; text $03: replay prompt
    db $00, $0d ; text $04: leave table
    db $00, $0d ; text $05
    db $00, $0d ; text $06: dealer blackjack
    db $00, $0d ; text $07: player blackjack
    db $00, $0d ; text $08: dealer bust
    db $00, $0d ; text $09: player bust
    db $00, $0f ; text $0a: tie
    db $00, $0f ; text $0b: loss
    db $00, $0f ; text $0c: win
    db $00, $0d ; text $0d: reshuffle
    db $00, $0f ; text $0e: second shuffle line (JP)
    db $00, $0d ; text $0f: no chips
    db $00, $01 ; text $10: dealer label
    db $00, $06 ; text $11: player label
    db $08, $00 ; text $12
    db $01, $01 ; text $13
    db $01, $01 ; text $14
    db $0c, $0d ; text $15: chips label

BJCardFaces:
    db $00 ; ID 0: empty slot
    db $0b, $1b, $2b, $3b ; IDs 1..4: 11 points before ace adjustment
    db $02, $12, $22, $32 ; IDs 5..8: 2 points
    db $03, $13, $23, $33 ; IDs 9..12: 3 points
    db $04, $14, $24, $34 ; IDs 13..16: 4 points
    db $05, $15, $25, $35 ; IDs 17..20: 5 points
    db $06, $16, $26, $36 ; IDs 21..24: 6 points
    db $07, $17, $27, $37 ; IDs 25..28: 7 points
    db $08, $18, $28, $38 ; IDs 29..32: 8 points
    db $09, $19, $29, $39 ; IDs 33..36: 9 points
    db $0a, $1a, $2a, $3a ; IDs 37..40: 10 points
    db $0a, $1a ; IDs 41..42: 10 points
jr_029_71de:
    db $2a, $3a ; IDs 43..44: 10 points
    db $0a, $1a, $2a, $3a ; IDs 45..48: 10 points
    db $0a, $1a, $2a, $3a ; IDs 49..52: 10 points
