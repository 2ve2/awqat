<h1 align="center">Awqat · أوقات</h1>

<p align="center">
  <img src="docs/banner.png" alt="Awqat: the bar widget, the panel, and the desktop widget, all counting down to tomorrow's Fajr, next to the Arabic title أوقات" />
</p>

Prayer times for [Noctalia](https://noctalia.dev): a bar widget with a live
countdown, a desktop widget, a panel with today's times and the Hijri date, and
reminders before each prayer. The calculation method follows your location
automatically.

<div dir="rtl">

أوقات الصلاة لـ Noctalia: عدّاد للصلاة القادمة في الشريط، وويدجت لسطح المكتب،
ولوحة بأوقات اليوم والتاريخ الهجري، وتذكير قبل كل صلاة. طريقة الحساب تتحدد
تلقائياً حسب موقعك.

</div>

| Panel | Desktop widget |
| --- | --- |
| <img src="docs/panel.png" alt="The panel under the bar: the prayer times with Fajr next, the time until it, the Hijri date, and the Umm Al-Qura method" width="420" /> | <img src="docs/desktop.png" alt="Desktop widget with the time until Fajr and the day's times" width="300" /> |

See [awqat/README.md](awqat/README.md) for entries, settings, and IPC.

## Install

This repository is a Noctalia plugin source. Add it, then enable the plugin:

```sh
noctalia msg plugins source add awqat git https://github.com/2ve2/awqat
noctalia msg plugins enable 2ve2/awqat
```

Then add **Awqat** to a bar section, or to the desktop in the desktop widgets
editor. Requires Noctalia v5.0.1 or newer (plugin API 26).

## Develop

The dev shell (`nix develop`, or direnv) provides `just`, `luau`, `luau-lsp`,
and `stylua`. Link the plugin into Noctalia's local plugin directory; edits to
`.luau` files hot-reload:

```sh
ln -s "$PWD/awqat" ~/.local/share/noctalia/plugins/awqat
noctalia msg plugins enable 2ve2/awqat
just check
```

## License

[MIT](LICENSE)
