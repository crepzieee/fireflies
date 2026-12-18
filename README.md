# Fireflies

Say what's on your mind, or type it, and five fireflies sort it into jars.

### [Try it live → crepzieee.github.io/fireflies](https://crepzieee.github.io/fireflies/)

![Fireflies sorting "dentist on Tuesday, email Sam about the slides, buy new headphones, an idea for a firefly game": each piece is highlighted, pulled out of the sentence and carried to a jar](media/sorting.png)

You say one messy sentence: *"okay so dentist on Tuesday, I need to email Sam about the slides, buy new headphones, and an idea for a firefly game"*. The fireflies split it into four things, and you watch them do it. Each one gets highlighted in the sentence, pulled out, flown to the right jar and typed onto a card:

- **Dentist** lands in *Coming up* with a date, a countdown and a heads-up the evening before
- **Email Sam** lands in *To do* with a short draft email you can copy
- **New headphones** lands in *Shopping*
- **Firefly game** lands in *Ideas* with a first next step

Change your mind out loud ("never mind, the dentist is Thursday at 4") and they cross out the old date and write the new one. Put something in the wrong jar and you see them pull the card back out and refile it.

![The desk after sorting: jars with cards, an "up next" countdown, and a log of which firefly did what](media/desk.png)

## The crew

| | Does |
| --- | --- |
| **Pip, Lumi, Juno, Nova, Moss** | The fireflies. They read what you said, score it against every jar, and carry each piece to the best one. The activity log shows who filed what and the match score. |
| **Silk** | A spider, animated with procedural inverse kinematics (legs plant and step on their own). She finds duplicates, ties related cards together with silk threads, wraps finished ones, and has her own desk: "eat the dentist", "swap milk and eggs", "move headphones to To do". Everything she does can be undone. |
| **Ink** | An octopus who works in the Files tab: renames, edits and simple shape drawings on request. |

## How it works

- **One file.** `index.html` is the whole app: HTML, CSS and about 4,000 lines of plain JavaScript. No framework, no build step, no dependencies.
- **No AI, no server, no API key.** Sorting is rule-based: the sentence is split on list structure ("and", commas, "also"), each piece is scored against each jar by keywords and whether it has a date, and dates are parsed from things like "Tuesday at 4", "next week", "by Friday". It's honest about this: the log says "local rules" and shows the scores.
- **Voice** uses the browser's built-in Web Speech API. The live transcript is typed into the bar letter by letter, the wave under it is drawn from your own words and your mic level (Web Audio, read locally), and nothing is sent until you hit Send or say "send it".
- **Saved locally.** Your jars live in `localStorage`. Nothing leaves your computer except the audio Chrome/Edge send to their own speech service while you're talking.
- **Check docs** tab: drop in a `.txt` or `.md` file and the fireflies flag numbers that disagree, long sentences, claims with no source, and passages that match each other.

## Run it

Live: <https://crepzieee.github.io/fireflies/>. Use Chrome or Edge for voice (Firefox and Brave don't ship a speech recognizer). Typing works everywhere.

Offline on Windows: double-click `start.bat`. It serves the folder on `localhost` with a tiny PowerShell server (`serve.ps1`) and opens your browser, because Chrome blocks the microphone on pages opened straight from a file.

## Limits

- The sorting is rules, not understanding. Unusual phrasing can land in the wrong jar (that's what drag-to-fix and "move X to Y" are for).
- English only.
- Speech recognition quality is whatever your browser gives you.
- The document checks find patterns, not truth. A number matching the source doesn't make it right.

## License

MIT
