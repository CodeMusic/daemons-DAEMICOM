# The DAEMICOM

![The cover of THE DAEMICOM USER MANUAL: a small console with a lit screen](books/covers/daemicom.png)

*The DAEMICOM Interactive Computer, model DCM-001. "It's running even when you're not."*

The DAEMICOM is the console of [DAEMONS](https://github.com/CodeMusic/DAEMONS): a Raspberry Pi 5 that plugs into your TV,
with a small touch screen of its own where your daemon lives. The handhelds that join it, each with its own screen, are its
**familiars**. It is said DAY-mi-com, and DAEMONS is said DAY-mons.

**Where it stands (16 December 2026): the start.** The TV interface is not designed or written yet. Until it is, `setup.sh`
puts the program every Raspberry Pi board of DAEMONS shares on the console's small screen; that builds, but has not yet been
run on the console itself. Every word in the books is a draft, and they tell the whole idea, ahead of what is built.

## What is here

| | |
|---|---|
| [console/](console) | the DAEMICOM's own program, for the TV (to come) |
| [daemon-familiars/](daemon-familiars) | what the familiars run, and how they work with the DAEMICOM (to come) |
| [BUILD.md](BUILD.md) | the parts, how to set one up, and what to check first |
| `setup.sh` | puts DAEMONS on a DAEMICOM over your network |
| [books/](books) | its four books |
| `sync.sh` | keeps the books here the same as the ones the game is built from |

## The four books

Read them in this order: the other three are built on the first.

| Book | What it is | Listen |
|---|---|---|
| [THE LORE OF THE DAEMICOM](books/lore-of-the-daemicom.md) | the story of the mirror and the box, and what each of its words means | [MP3](https://github.com/CodeMusic/DAEMONS/blob/main/docs/books/audio/the-lore-of-the-daemicom.mp3) |
| [THE DAEMICOM USER MANUAL](books/daemicom-user-manual.md) | plugging it in, choosing, playing, and the way back | [MP3](https://github.com/CodeMusic/DAEMONS/blob/main/docs/books/audio/the-daemicom-user-manual.mp3) |
| [THE BOOK OF FAMILIARS](books/book-of-familiars.md) | the handhelds that walk away with your daemon and come home | [MP3](https://github.com/CodeMusic/DAEMONS/blob/main/docs/books/audio/the-book-of-familiars.mp3) |
| [THE BOOK OF TALISMANS](books/book-of-talismans.md) | controllers, keyboards and mice, and what each one is for | [MP3](https://github.com/CodeMusic/DAEMONS/blob/main/docs/books/audio/the-book-of-talismans.mp3) |

They are also in the game, beside the old console in the bedroom, and in the companion app's LIBRARY.

## Where the rest is

- **The shared Raspberry Pi program**, which the handhelds run today and the DAEMICOM borrows until it has its own, is in
  [daemons-companion](https://github.com/CodeMusic/daemons-companion/tree/main/firmware/pizero).
- **The game and the books' own text** are in [DAEMONS](https://github.com/CodeMusic/DAEMONS).

Nothing of Nintendo's is here. You bring your own copy of the game, and DAEMONS is made from it on the device.
