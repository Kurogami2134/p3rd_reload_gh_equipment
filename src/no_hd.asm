.psp

.relativeinclude on

PATCH_ADD       equ 0x08B2494C
RELOAD_GH       equ 0x09C8D860
BOX_CLOSE_HOOK  equ 0x09C9CA70
BOX_CLOSE_CONT  equ 0x09C9C61C
CURR_EQUIPMENT  equ 0x09B49234
ROOM_EQUIPMENT  equ 0x08A29294
ONLINE          equ 0x08A2991C

DISABLE_EQ_HOOK equ 0x09CEAC6C
DISABLE_EQ_CONT equ 0x09D2CAF4
ONLINE_QUEST    equ 0x08A2939B

.createfile "../bin/psp.bin", 0

.include "main.asm"

.close
