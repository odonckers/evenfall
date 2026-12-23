# Contributing to Evenfall

We welcome bug reports, accessibility feedback, copy edits, test cases and code. Start with the [roadmap](https://github.com/odonckers/evenfall/issues/1) and [open issues](https://github.com/odonckers/evenfall/issues). For a new feature or a change to how Evenfall handles private data, open an issue first so we can agree on the behavior. Small fixes can go straight to a pull request.

## Keep examples fictional

Everything in a public issue, pull request or CI log is public. Use invented names, dates and reflections. Check screenshots, recordings, logs and test attachments for personal details before uploading them. Never include someone’s journal, health data, credentials or signing files.

Here’s a useful test case you can share without writing code.

| Input | Expected behavior |
| --- | --- |
| “I thought about buying tickets, but decided against it.” | No reminder suggestion. |
| “Remind me to check the train times.” | Offer the exact request for review. Schedule nothing until confirmed. |

For a bug, include the steps, expected and actual results, and the commit you tested. For device-specific issues, include the iPhone model, iOS version, language and whether you used a simulator. A short fictional example is usually more useful than a full log.

## Make a change

1. Fork [evenfall](https://github.com/odonckers/evenfall/fork) and clone your fork.
2. Create a branch from the latest `main` with `git switch -c your-change`.
3. Keep the change focused on one behavior. Include a regression test when fixing a bug.
4. Review `git diff` and run `git diff --check`. Commit the files you intended to change and push your branch to your fork.
5. Open a pull request against `odonckers/evenfall:main`. Link the issue or milestone, explain what changes for the person using the app, and describe what you tested and what you couldn’t verify.

## Build and test

Follow the [preview setup](README.md#try-the-preview) using your fork. The Xcode project and shared scheme are checked in. Keep local signing changes and Xcode user settings out of your PR.

Press **⌘U** in Xcode to run both the Swift Testing unit tests and the XCTest UI tests. To run the same suites from the repository root, use an installed simulator.

```sh
xcodebuild test -project Evenfall.xcodeproj -scheme Evenfall \
  -destination 'platform=iOS Simulator,name=iPhone 17,OS=latest' \
  -parallel-testing-enabled NO
```

If that device is unavailable, list destinations with `xcodebuild -project Evenfall.xcodeproj -scheme Evenfall -showdestinations` and substitute a listed iPhone name and OS version. For documentation-only changes, check the rendered Markdown and links.

## Review a change

- Can someone skip the prompt, decline permission or correct a suggestion?
- Does anything new leave the device, appear on the lock screen or remain after deletion?
- For UI changes, try VoiceOver, large Dynamic Type and Reduce Motion. Include screenshots with fictional content when they help explain the change.
- For speech and model changes, distinguish simulated results from physical-device tests. Record the locale and whether assets were already installed when testing offline.

## License

Contributions are made under the same [GPL-3.0-only license](LICENSE) as Evenfall. Only submit work you have the right to contribute under those terms.
