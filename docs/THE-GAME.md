# The game

*Gorby no Pipeline Daisakusen* ("Gorby's great pipeline operation") is a falling-pieces game: pairs of pipe
pieces drop into a well, and the water that comes in on the right has to find its way to an outlet on the
left. Every pipe that gets through sends the pipeline one step further on the map, from Japan to Moscow.

Everything on this page comes from the code (m01, the only program module) and was checked by running the
game in our emulator (tools/maquina.py). The GIFs are games played by a bot of ours (tools/bot.py) in that
emulator.

## From the title to the well

The credits, the title (music 1) and the record table. On the table the cursors choose the starting
**level, 1, 3, 5 or 7**, and space or SHIFT starts the game (m01:42C0). Untouched, the table goes back to the title after 1,200 frames
(20 seconds): there is no demo.

<img src="imagenes/arranque.gif" alt="Credits and title" width="512">
<img src="imagenes/records.png" alt="The record table" width="512">

## The well

Ten columns and fourteen rows of 12 x 12 cells (m01:57C1). On the right wall are the **water taps** (9), on the
left wall the **outlets** (0x0A); which rows have them depends on the stage (two bytes per stage, one bit per
row). The score box, with STAGE, LEVEL, PIPES and SCORE, is on the left, with the girl with the flags under it.

<img src="imagenes/get_ready.png" alt="GET READY" width="512">

The pieces (m01:58F5), from page 3 of the video memory: four bends and two straights, the block (7) that pipes
leave behind, the wall and the two kinds of mouth; the bottom row is the same with water in it.

<img src="imagenes/casillas.png" alt="The cells of the well" width="308">

## The pairs

The next pair waits in the box at the top (object 7). The pair comes in at the top, slowing down for 60 frames,
and falls at the speed of the stage plus that of the level. Space or SHIFT turns it 90 degrees if there is room,
left and right move it 12 points (and repeat every 3 frames after 8), down drops it fast. Once it touches
ground it can still be moved for 30 frames; if only one half touches, that half stays and the other keeps
falling on its own.

The pairs come from a table of 128 (m01:56F6), picked at random. **The first 96 have only bends**; the
straights only appear in the last 32, so one pair in four has a straight in it.

If the entry column is blocked when a new pair arrives, the game is over (m01:5E91).

<img src="imagenes/partida.gif" alt="A game, played by our bot" width="512">

## The water

The water (object 2, m01:59E6) starts from the **lowest tap** on the right and goes left. Every time the board
changes it runs as far as it can: each piece has a table of connections (m01:5AED) that says, for each
direction the water comes in from, which way it leaves. Each filled cell turns blue, with a sound, every 6
frames. If the water reaches a piece it cannot go through, it drains from the whole board and tries again from
the **next tap up**; when there are no taps left, the game is over.

When the water reaches an outlet on the left, **the pipe is done** (m01:5B8F):

- it counts the pieces of the pipe and marks everything that sits on top of its upward-facing sections;
- it empties every row below the pipe's lowest point, counting the cells and the blocks it removes;
- the pipe disappears, whatever was marked turns into **blocks** (7), and everything falls.

PIPES goes down by one. When it reaches 0, STAGE CLEAR: the girl dances (music 0x0C) and the map comes up.

<img src="imagenes/fase_hecha.gif" alt="The last pipe of a stage and the map" width="512">

## The score

For each pipe (m01:636B):

    (pieces - 1) x 10  +  emptied cells x pieces  +  blocks x pieces x 5

and that is added not once but **(level - 1) x 9 + stage** times: the further on, the more every pipe is worth.
The score is eight BCD digits and stops at 99,999,999. The box shows it with **a 0 after it** that no code
draws (it is part of the background): on screen every score is ten times the one in memory.

## The three special pieces

Every 20 pairs (and 2 more each time: 20, 22, 24...) the box holds a special piece instead of a pair, the
three in turn (m01:5695):

- **0x0C, the lift** (drawing 0x2F): falls as one cell; if it lands right on the tip of the water, the whole
  board rises four rows and four rows of blocks come in from below, taps and water included (m01:69C3). If
  anything is pushed out of the top, the game is over.
- **0x0F, the drill** (drawing 0x33, two cells): falls and turns like a pair; when it lands it goes down
  erasing the cells it passes through, four rows lying down or to the bottom standing up.
- **0x13, the row eraser** (drawing 0x31): if it lands on the tip of the water, its two halves open out to the
  walls and the pieces of that row are erased, and they score as a pipe of one piece.

Specials are not left in the well: when they are done, the next pair comes.

## Stages and levels

Nine stages per level. Each stage has its own speed, its taps and outlets, and its own music (2 to 10); each
level (m01:41D6) adds speed and sets how many pipes each stage asks for:

| Level | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| Pipes per stage | 2 | 2 | 2 | 3 | 3 | 3 | 4 | 4 | 4 | 5 |
| Extra speed | 0 | 8 | 8 | 16 | 16 | 24 | 32 | 40 | 40 | 48 |

There is no level 11: see [Curiosities](CURIOSITIES.html).

## The map

After each stage the map of Asia comes up and the pipeline is drawn one section at a time: 40 sections of 8 x 8
in all (6, 4, 8, 5, 2, 3, 4, 2 and 6 per stage), from the east to Moscow (m01:6461, list m01:6561). After the
ninth, the fireworks: two objects 0x17 for 480 frames, and the next level from stage 1.

<img src="imagenes/final.gif" alt="The end of a level" width="512">

## The visitors

At 100,000, 1,000,000 and 5,000,000 points (on screen) someone crosses the screen from right to left, once per game each, with
its message (m01:5EF1); while one is crossing, the girl with the flags waves four times as fast. They give no
points. Above 9,999,990 no more come.

<img src="imagenes/visita_1.gif" alt="The first visitor" width="512">
<img src="imagenes/visita_2.gif" alt="The second visitor, the balloon" width="512">
<img src="imagenes/visita_3.gif" alt="The third visitor" width="512">

## Pause and game over

STOP pauses: the sprites go and COFFEE BREAK appears; STOP again carries on (m01:4E81).

<img src="imagenes/pausa.gif" alt="COFFEE BREAK" width="512">

GAME OVER plays music 0x0D for up to 600 frames (or until a button). Then, if the score or the stage-level
reaches the table, NAME ENTRY: three letters with the cursors and the button.

<img src="imagenes/game_over.gif" alt="GAME OVER" width="512">
