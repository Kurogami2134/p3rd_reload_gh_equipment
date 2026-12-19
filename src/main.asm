;  Reload GH After Equipment Change

.word 1 ;  Main Block
.word main_block_end - main_block
.ascii "BXRL"
main_block:
.func main
    lb      at, ONLINE
    beq     at, zero, @normal_ret
    nop

; compare equipment with rooms
    li      s0, ROOM_EQUIPMENT
    li      s1, CURR_EQUIPMENT + 2
    
    lb      s2, 0x5A(s0)
    lb      s3, -1(s1)
    bne     s2, s3, @reload_room
    nop

    lb      s2, 6*0xA(s0)
    lb      s3, 1*0xC(s1)
    bne     s2, s3, @reload_room
    nop
    lb      s2, 5*0xA(s0)
    lb      s3, 0*0xC(s1)
    bne     s2, s3, @reload_room
    addiu   s1, 0xC*2
    li      s4, 4
@@loop:
    lb      s2, 0x0(s0)
    lb      s3, 0x0(s1)
    bne     s2, s3, @reload_room
    addiu   s0, s0, 0xA
    addiu   s1, s1, 0xC
    bne     s4, zero, @@loop
    addiu   s4, s4, -1

@normal_ret:
    j       BOX_CLOSE_CONT
    nop

@reload_room:
    li      s0, PATCH_ADD
    li      s1, RELOAD_GH
    b       @normal_ret
    sw      s1, 0x0(s0)
.endfunc

.func disable_eq_on_quest
    lb      at, ONLINE_QUEST
    slti    at, at, 3
    beql    at, zero, @@disable
    li      a1, 1
@@disable:
    j       DISABLE_EQ_CONT
    nop
.endfunc
main_block_end:

.word 2 ;  Hook Block
.word BOX_CLOSE_HOOK
.halfword main - main_block
.byte 0x8
.byte 0

.word 2 ;  Hook Block
.word DISABLE_EQ_HOOK
.halfword disable_eq_on_quest - main_block
.byte 0xC
.byte 0
