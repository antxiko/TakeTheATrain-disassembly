# The map

It is 26 squares wide by 254 high. On the screen you only see a piece. Here it is whole, cut into four strips: **the north on the left and the south on the right**.

[![the map](imagenes/mapa_tiras_en_peq.png)](imagenes/mapa_tiras_en.png)

The president's residence is at the very bottom, and the country house, at the top.

In one piece, at its own size:

[![the map, in one piece](imagenes/mapa_entero_peq.png)](imagenes/mapa_entero.png)

## Trap 1. The way is hidden

**There is no visible way through from south to north.** The forests close it.

But **ten squares painted as forest are not forest**. You can lay track across them. They are hidden by `camufla`, 0x5E52.

![the hidden passages](imagenes/pasos_escondidos_en.png)

They are in three places:

| Row | Column |
|---|---|
| 130 | 23 |
| 127 | 15 |
| 75 and 76 | 18 to 21 |

Rows are counted from the north and columns from the left. Without going through there is no way: we checked it with a program that tries them all.

As it goes through, the train disappears, as if in a tunnel:

![the tunnel](imagenes/tunel.gif)

## Trap 2. A field blocks the way

Near the end, on row 25, a town takes up the whole width. The only gap is **a farm field**, and track cannot cross fields.

The answer is to make **the town grow**. Put a station nearby and bring a passenger train to it from very far away. The field disappears:

![the town grows](imagenes/ciudad.gif)

![the loop at the town](imagenes/trazado_ciudad_en.png)

Why it works is in [THE SUMS](THE-SUMS.html).
