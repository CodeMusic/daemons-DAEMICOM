# daemon-familiars

A familiar is a controller with its own screen and computer. This folder is for what the familiars run and how they work
with the DAEMICOM. Nothing is written here yet: it is designed with the console's own program (C-811).

What is already decided (C-568):

- **Joined to a DAEMICOM**, a familiar is the second screen and the controller. Its buttons play the game on the TV, while its
  own screen shows the companion and the save's pages.
- **Walking away takes the game with it**, and coming back rejoins.
- **On its own**, it is still a whole device.

| The first familiars | Screen |
|---|---|
| Waveshare GamePi20 | 2 inches, 320x240 |
| Waveshare Game HAT | 3.5 inches, 480x320 |
| M5Stack Cardputer Zero | 320x170, with a keyboard |

Today they run the shared Raspberry Pi program in
[daemons-companion](https://github.com/CodeMusic/daemons-companion/tree/main/firmware/pizero). The story of the familiars is
[THE BOOK OF FAMILIARS](../books/book-of-familiars.md).
