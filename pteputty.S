# pteputty (c) 2026 Emma / InvoxiPlayGames
# https://github.com/InvoxiPlayGames/pteputty

# pagetable entry to poke the pagetable's own PTE into
# address 0x8F040000 = (0x0F040000 >> 14) = 0x3C10
.set PAGETABLE_OFFSET, 0x3C10

#
# pteputty()
# Maps the image pagetable as read-write to kernel space.
#
.globl pteputty
pteputty:
    # stack save
    std     %r30, -0x10(%r1)
    std     %r31, -0x8(%r1)
    stdu    %r1, -0x20(%r1)

    # check the HV version to determine where the image page table is
    lhz     %r0, 0x2(0)
    cmpwi   %r0, 13000
    blt     old_pte
    #b      new_pte
    
new_pte: # >= 13110
    # new pagetable address (0x01F50000, whitening 0x68, protected+encrypted)
    li      %r31, 0x168
    rldicr  %r31, %r31, 32, 31
    oris    %r31, %r31, 0x01F5
    b       set_pte

old_pte: # <= 12625
    # old pagetable address (0x00020000, whitening 0x04, protected+encrypted)
    li      %r31, 0x104
    rldicr  %r31, %r31, 32, 31
    oris    %r31, %r31, 0x0002
    #b      set_pte

set_pte:
    # PTE = (real mode address >> 10) & 0xFFFFFFE0
    rldicr  %r30, %r31, 54, 58
    # PTE Valid, NoExecute, Guarded, [Read-Write]
    ori     %r30, %r30, 0xE
    # poke the PTE into the pagetable
    stw     %r30, PAGETABLE_OFFSET(%r31)

finish:
    # stack restore
    addi    %r1, %r1, 0x20
    ld      %r30, -0x10(%r1)
    ld      %r31, -0x8(%r1)
    blr
