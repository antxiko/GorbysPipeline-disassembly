# Curiosities

Everything on this page was read in the code and then made to happen in our emulator (tools/maquina.py,
tools/secretos.py), or measured on the disk.

## The water that vanishes going down

The tip of the water is a sprite, and its drawing depends on which way the water is going: m01:5A53 copies a
line of the sprite store (block 8) into patterns 24-27, a different line for each direction (table m01:5A65:
0xDB up, 0xDA right, **0xDF down**, 0xD9 left). **Line 0xDF is empty on the disk.** So while the water flows
downwards, its tip is not shown.

To see it, our emulator places three pieces next to the lowest tap in stage 1: one that turns the water up, one
that turns it left and one that turns it down. For the first second the tip is there, next to the tap; once the
water turns down, it is gone (patterns 0x7300-0x737F are all zero).

<img src="imagenes/grifo_abajo.gif" alt="The water tip disappears when the water goes down" width="512">

## After level 9 and after level 10

At the end of each level m01:6525 adds 1 to the level, with no limit and in binary. But LEVEL is drawn as two
BCD digits (m01:6279): **level 10 (0x0A) comes out as two drawings that are not digits**, the ones in the font
after the 9. Level 10 can be reached: start at 7 and clear three levels.

And the level table (m01:41D6) has 10 entries. **Level 11 reads the code that follows it**: the speed comes out as
213 and each stage asks for **150 pipes**; level 12, speed 135 and 50 pipes. Below, levels 9, 10, 11 and 12, each
put in place just before the game reads the table:

<a class="amplia" href="imagenes/niveles.png"><img src="imagenes/niveles.png" alt="LEVEL and PIPES for levels 9 to 12" width="1024"></a>

## A balloon frame nobody sees

The second visitor, the balloon, has two drawings (0x2B and 0x2C) for its animation. Both use sprite 0xEA, and in
16 x 16 mode the video chip ignores the two low bits: it draws 0xE8. Pattern 0xEC, which the game copies in with
the balloon's other patterns and which has 13 points drawn, is never shown.

## The letter Z

The signs in the middle of the well (GET READY, COFFEE BREAK, GAME OVER, STAGE CLEAR) are drawn with a table that
turns each character into a letter of the font (m01:4DA7). The font has a Z (letter 0x19), but the table sends Z
to 0xFF, a space. No sign has a Z, so it never shows.

## F1

The keyboard routine (m01:4886) reads F1 and keeps it in bit 6, next to space, SHIFT and STOP. Nobody looks at it:
everything that reads the keys uses the masks 0x0F, 0x30, 0x80, 0x02 and 0x0C. F1 only goes into the random
number generator (m01:4935), like every other key.

## The factory records

The table that the game copies to 0xC81F when it starts (m01:43DE): 500,000, 400,000, 300,000, 200,000 and
100,000 points, by **AKB, TAK, MUU, MOO and NOP**. The stage-level table has the same five the other way round.
MOO is how Compile's producer, Moo Niitani, signs in the credits of Puyo Puyo.

## The development disk

The disk has no file system, but sectors 14-17 still hold **the list of files of the disk it was made from**,
one entry of 32 bytes per block (sis:1A20): GOL.COM (the program), SDDAT.DAT (the music), GMM.CND, TIT.CND,
MAP.CND, RE.CND, GMBG.CND, GMOBJA.CND and TIMB.CND (the seven graphics blocks). The size of each entry is exactly
what its block holds. Each entry also has two 32-bit numbers that, read as seconds since 1970, are **1991 dates**:
the first from 28 February (TIT and MAP) to 29 March (GOL.COM); the second, 12 March 1991 between 14:14:15 and
14:14:44 for blocks 2 to 9, about four seconds each, and 29 March for GOL.COM.

At the end of the program block, 0x6A40-0x6BFF, there are 448 bytes of **PC (x86) code** that nobody reads:
whatever was in that memory when the block was written.

## What is never used

- Three sounds the game never asks for: **0x0B** (a tune), **0x0E** and **0x0F** (which points to 0x0E): 607 bytes
  of music. They can be heard on [the music page](THE-MUSIC.html).
- The table of chip instruments at 0x8014-0x80DB: the engine never reads it.
- Two routines for the special pieces that are not in the table of object types (m01:672C and m01:6876): no pointer
  to them anywhere in the module. They let a landed special be moved for a while, like a pair.
- Four routines of the sound engine that nobody calls: pause, carry on, fade up and start without percussion
  (m01:4A65, 4AD2, 4AE7, 4AFD).

## Shared with Puyo Puyo

The two games come from Compile in 1991, and it shows on the disk. The boot sector is the same except for the
8-byte name (PIPELINE). The resident program, the loader that reads the disk by sectors and the sound engine,
is **byte for byte the same as Puyo Puyo's** for 7,849 bytes (0x0100-0x1FA8). The game itself is not: of its
routines only six short ones are also in Puyo Puyo.
