# Evenfall

**Leave today here.**

Evenfall is a voice-first evening journal for iPhone. The idea is simple. Say what’s on your mind, choose what you want to remember tomorrow, and put your phone down.

[Roadmap](https://github.com/odonckers/evenfall/issues/1) · [Contributing](CONTRIBUTING.md) · [Report an issue](https://github.com/odonckers/evenfall/issues/new)

## A night with Evenfall

> I’m glad I took that walk. Maybe I’ll start running again. Remind me to bring the library book back. I’m looking forward to lunch with Sam.

**Tonight**, speak as long as you like. Review suggestions alongside the words they came from. Edit anything, skip any prompt, and choose what comes back in the morning. A hard day can stay a hard day.

**Tomorrow**, the library book is on your list if you confirmed it. Lunch with Sam is there if you chose to look forward to it. Running stays a passing thought.

## Try the preview

The current build lets you step through three evening prompts, skip ahead and close the day. It doesn’t record audio, save entries or schedule reminders. Voice capture and the morning handoff are on the [roadmap](https://github.com/odonckers/evenfall/issues/1).

You’ll need a Mac with Xcode 26 or later and an iPhone simulator running iOS 26 or later.

```sh
git clone https://github.com/odonckers/evenfall.git
cd evenfall
open Evenfall.xcodeproj
```

Select the **Evenfall** scheme, choose an iPhone simulator and press **⌘R**. No signing team, API keys or project generator are needed for the simulator.

## Design commitments

- **Private by default.** Process reflections on the device. Keep audio only by choice. Ask before sharing an item or creating a reminder.
- **A way to finish.** Let people close the day without filling in every prompt or protecting a streak.
- **Useful without AI.** Keep a manual path available when speech recognition or the on-device model is unavailable.
- **Free for everyone.** No paid features or ads. Any future tips are voluntary.

## Get involved

A good first contribution is a made-up reflection that’s easy to misread. What should Evenfall suggest? What should it leave alone? See [Contributing](CONTRIBUTING.md) for how to share a test case, report a bug or propose a change.

## License

Evenfall is free software licensed under the [GNU General Public License, version 3 only](LICENSE) (`GPL-3.0-only`).
