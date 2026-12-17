# daemons-DAEMICOM -- working agreement

The DAEMICOM's home (the user, 2026-12-16): a Raspberry Pi device with a **TV interface of its own, very different from the
companion's**, and the handhelds with screens that work with it, in `daemon-familiars/`. Sessions are rooted in DAEMONS, which links this repository as `daemicom/`; its `CLAUDE.md` governs.

- **Design first** (C-811): nothing is written in `console/` or `daemon-familiars/` until the user has seen the design. It also
  settles whether the shared Raspberry Pi program leaves the companion.
- **Until then the Pi boards run the companion's shared program** (`firmware/pizero/`, with `src/boards/daemicom.cpp` and
  `tools/boards/daemicom.sh`). Do not copy it here: two copies would drift. `setup.sh` calls its installer.
- **The books are copies.** Change them in DAEMONS `docs/`, then `./sync.sh --write`.
- **BUILD.md** says only what is true of the device. When something is seen working on it, take the draft note off.
- Public: nothing personal, no key, nothing of Nintendo's. DAEMONS is said DAY-mons; the frightening word is never written.
- Its tickets are the companion's `C-` ids, and DAEMONS' `T-` ids for the books.
