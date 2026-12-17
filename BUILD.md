# Building a DAEMICOM

A draft: nobody has yet seen these steps through on the console itself. The program builds for it; its screen and
touch have not been checked on the device. These steps put the shared Raspberry Pi program on the console's small screen. The
DAEMICOM's own interface for the TV is still to come.

## The parts

| Part | What |
|---|---|
| The computer | a Raspberry Pi 5, starting from an SSD |
| Its screen | the generic "3.5inch RPi Display" that sits on the Pi's pins (LCD35 or MPI3501): 480x320, an ILI9486 with XPT2046 touch |
| Sound | a speaker, and a USB microphone for talking with your daemon |
| A controller, if you like | any USB or Bluetooth game controller |

## Before you start

1. Put **Raspberry Pi OS (64-bit) with its desktop** on the SSD. In Raspberry Pi Imager, set a name for the Pi and a
   user, and turn SSH on.
2. Start the Pi on your network, and check that `ssh <user>@<its name>` works from your computer.
3. On your computer you need `git`, `ssh` and `rsync`. macOS and Linux both work.

## Setting it up

From this folder, on your computer:

```sh
./setup.sh <user>@<its name>
```

It fetches [daemons-companion](https://github.com/CodeMusic/daemons-companion) beside this folder if it is not there yet,
then copies the program's source to the Pi and builds it there. The first build takes a few minutes. If the Pi asks for a
password for `sudo`, it stops and prints what to type on the Pi. When it is done, restart the Pi:

```sh
sudo reboot
```

It changes these things on the Pi: two lines in `config.txt` that turn the small screen on, a rule that lets DAEMONS set
the screen's brightness, and a service that starts DAEMONS at boot.

## What you should see

- DAEMONS starts by itself on the small screen. The Pi's normal desktop stays on its HDMI ports.
- **A tap** is ENTER, **a hold** is ESC (from the game, back to HOME), and **a swipe** is an arrow.
- A game controller works as soon as it is plugged in or paired.

## If something is off

- **The small screen stays dark, or is turned the wrong way.** Look for this line in `/boot/firmware/config.txt`:
  `dtoverlay=piscreen,speed=16000000,rotate=90`. Change `rotate` to turn it.
- **Taps land in the wrong place.** Write one line in `~/.config/daemons/touch.conf` on the Pi, then restart it. The numbers
  are `minX maxX minY maxY swapXY invX invY`, for example:

  ```
  200 3900 300 3800 1 1 0
  ```

The fuller notes, for this and every other Pi board, are in the companion's
[PIBOARDS.md](https://github.com/CodeMusic/daemons-companion/blob/main/docs/PIBOARDS.md).
