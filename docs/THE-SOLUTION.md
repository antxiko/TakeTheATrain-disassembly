# The solution

Won on **day 51**, with 54,130 in money, **with the keys alone**. It was played by a program of ours, which tries each trip on a copy of the machine and, if it sees a crash coming, waits.

![the whole game](imagenes/partida.gif)

*(One picture every six hours of the game.)*

The track it laid, in red:

[![the track](imagenes/mapa_solucion_en_peq.png)](imagenes/mapa_solucion_en.png)

## Step 1. Rails without end

**It comes first, on day 0 itself.** What there is only gives you 75 rails.

Make a loop by the depot for train 4, with a station. Each lap leaves 25 rails, for ever.

![the freight loop](imagenes/trazado_mercancias_en.png)

![train 4](imagenes/mercancias.gif)

**It has to be a loop.** If the train comes and goes on the same track, it takes away the rails it has just left.

## Step 2. Money

Make an oval between the two southern towns, with two stations. Put the four passenger trains on it, **about three hours apart** so that they do not catch up.

[![the oval](imagenes/trazado_ovalo_en_peq.png)](imagenes/trazado_ovalo_en.png)

![the four trains](imagenes/ovalo.gif)

On the night of day 5, with **D**, tell trains 0 to 3 to turn when they reach the point. The A-Train goes straight on to the north.

## Step 3. Northwards

From day 6 to 33. Each trip, 25 rails: go down for them, come up and lay them.

**Go through the hidden places** in [THE MAP](THE-MAP.html).

## Step 4. The town in the way

Day 39. Make a loop with a station at the town on row 32. At night, tell train 0 to leave the oval and go up there.

It arrives on day 44, and **the field that blocked the way disappears**.

## Step 5. The president

Day 45. Take the track to row 11, in front of the country house. The game finishes it by itself.

**Move the A-Train out of the way on a branch.** Check that no point sends the president elsewhere.

On day 51, at 23:30, the train arrives.

## The accounts of the game

![day by day](imagenes/cuentas_en.png)
