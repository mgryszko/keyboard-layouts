# Keyboard layouts with a § dead key

macOS keyboard layouts made with [Ukelele](https://software.sil.org/ukelele/).
On a Mac keyboard with a § key, press § and then a letter to get the accented letter.

## Layouts

### Polish Pro §

Based on Apple's Polish Pro.

| § then | a | c | e | l | n | o | s | x | z |
|--------|---|---|---|---|---|---|---|---|---|
| gives  | ą | ć | ę | ł | ń | ó | ś | ź | ż |

Shift or Caps Lock gives the capitals.

### Spanish Pro §

A copy of Polish Pro § with Spanish letters on the § dead key.
The Option layer still gives the Polish letters.

| § then | a | e | i | o | u | n | ! | ? |
|--------|---|---|---|---|---|---|---|---|
| gives  | á | é | í | ó | ú | ñ | ¡ | ¿ |

Shift or Caps Lock gives the capitals. ü is Option+u, then u.

### Both layouts

- § then § or § then Space gives §. § then any other key gives § and that key.
- § with Control, Option or Command sends §, so shortcuts such as Rectangle Pro's still work.

## Install

```sh
./install
```

Then log out and back in, and add the layout in System Settings, Keyboard, Input Sources.
Polish Pro § is listed under Polish, Spanish Pro § under Spanish.

After you change a layout or its icon, log out and back in.
If the old icon still shows, remove the layout from Input Sources and add it again.

## Icons

The menu-bar icons are built by `icons/make-icons.swift`:

```sh
swiftc -O icons/make-icons.swift -o /tmp/make-icons && /tmp/make-icons .
```

macOS draws a custom layout's icon as a 16×16 pt square, so it can't be as wide as Apple's text badges.
Without an icon file it draws an empty badge.
