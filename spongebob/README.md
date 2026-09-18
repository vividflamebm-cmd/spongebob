# TapLine

Flutter client for the TapLine water-quality checker. The app takes a reading
from the S1 probe and turns it into everyday calls: how long to shower, how much
shampoo to use, which products actually suit the water coming out of your tap.

## Screens

| Screen | Route | What it does |
| --- | --- | --- |
| Today's water | `features/home` | Grade ring, the four channels, today's best window, shelf preview |
| Usage plan | `features/plan` | Every routine retuned to the latest read, filtered by area |
| Shelf match | `features/shelf` | Products scored against the current water, with the top swap |
| Water trends | `features/trends` | Reads and hardness over the week, plus the meter log |
| Household | `features/household` | Account, cartridge life, devices, people, preferences |
| Live read | `features/capture` | Dark sampling screen: timer, waveform, channels locking in |
| Read result | `features/result` | Grade, the analyte breakdown, comparisons to last read and zone |
| Pair sensor | `features/setup` | Onboarding step 2: find the probe, pick a tap, calibrate |

The five tabs live in `navigation/root_shell.dart`; capture, result and setup
are pushed full-screen over it. The floating button starts a read from anywhere.

## Layout

```
lib/
  main.dart              entry point
  app.dart               MaterialApp + theme
  core/theme/            colors, type ramp, spacing, ThemeData
  models/                reading, analyte, channel, product, routine, trend, household
  data/                  demo fixtures standing in for the sensor and the matcher
  navigation/            tab shell, bottom bar, pushed routes
  shared/
    widgets/             cards, chips, gauges, bars, headers reused across features
    painters/            gauge, waveform, trend chart and hero scene painters
  features/<name>/       one screen per folder, with its own widgets/ subfolder
```

Everything is drawn with Flutter primitives — the hero images in the concept are
stood in for by `shared/painters/hero_scene_painter.dart`, so there are no image
assets and no third-party dependencies.

The readings, products and routines in `lib/data/` are fixtures. Swapping them
for a repository backed by the probe and the recommendation service is the one
seam the UI depends on.

## Running it

```sh
flutter pub get
flutter run
flutter test
```
