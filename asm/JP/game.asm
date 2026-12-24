; Disassembly of "Deja Vu I & II - The Casebooks of Ace Harding (Japan).gbc"
; This file was created with:
; mgbdis v3.0 - Game Boy ROM disassembler by Matt Currie and contributors.
; https://github.com/mattcurrie/mgbdis

INCLUDE "hardware.inc"
INCLUDE "../scene.inc"

; Banks $00..$05 contain the engine, UI, case logic, audio and room lists.
INCLUDE "fixed.asm"
INCLUDE "ui.asm"
INCLUDE "case1.asm"
INCLUDE "case2.asm"
INCLUDE "audio.asm"
INCLUDE "room_lists.asm"

; Banks $06..$08 keep action pointers beside the scripts for each item type.
INCLUDE "c1_scripts.asm"
INCLUDE "c2_scripts0.asm"
INCLUDE "c2_scripts1.asm"

; Banks $09..$0b hold UI graphics and palettes.
INCLUDE "ui_data.asm"
INCLUDE "c1_pals.asm"
INCLUDE "c2_pals.asm"

; Text banks $0c..$18. Bank $11 is empty in JP and holds Case I text in US.
INCLUDE "text_0c.asm"
INCLUDE "text_0d.asm"
INCLUDE "text_0e.asm"
INCLUDE "text_0f.asm"
INCLUDE "text_10.asm"
INCLUDE "empty_11.asm"
INCLUDE "text_12.asm"
INCLUDE "text_13.asm"
INCLUDE "text_14.asm"
INCLUDE "text_15.asm"
INCLUDE "text_16.asm"
INCLUDE "text_17.asm"
INCLUDE "text_18.asm"

; Banks $19..$22 are zero-filled.
INCLUDE "empty_banks.asm"

; Banks $23..$28 contain scene maps.
INCLUDE "c1_map_0.asm"
INCLUDE "c1_map_1.asm"
INCLUDE "c1_map_2.asm"
INCLUDE "c1_map_3.asm"
INCLUDE "c2_map_0.asm"
INCLUDE "c2_map_1.asm"

; Bank $29 contains scene patches, map animation and blackjack.
INCLUDE "c2_extra.asm"

; Banks $2a..$3f contain graphics and credit resources.
INCLUDE "c2_gfx_0.asm"
INCLUDE "c2_gfx_1.asm"
INCLUDE "c2_gfx_2.asm"
INCLUDE "c2_gfx_3.asm"
INCLUDE "c2_gfx_4.asm"
INCLUDE "c2_gfx_5.asm"
INCLUDE "c2_gfx_6.asm"
INCLUDE "c2_gfx_7.asm"
INCLUDE "c2_gfx_8.asm"
INCLUDE "c1_gfx_0.asm"
INCLUDE "c1_gfx_1.asm"
INCLUDE "c1_gfx_2.asm"
INCLUDE "c1_gfx_3.asm"
INCLUDE "c1_gfx_4.asm"
INCLUDE "c1_gfx_5.asm"
INCLUDE "c1_gfx_6.asm"
INCLUDE "c1_gfx_7.asm"
INCLUDE "c1_gfx_8.asm"
INCLUDE "c1_gfx_9.asm"
INCLUDE "c1_gfx_a.asm"
INCLUDE "credit_res.asm"
INCLUDE "c1_gfx_c.asm"