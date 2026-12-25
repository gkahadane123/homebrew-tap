# Magpie, through Homebrew

[Magpie](https://gkahadane123.github.io/magpie/) is a clipboard manager for the Mac that lives in the notch. It needs
macOS 14 or later and Apple silicon.

```
brew install --cask gkahadane123/tap/magpie-clipboard
```

The first time, Homebrew asks whether to trust this source: press `y` for yes. Then open
Magpie from Applications.

| To | Type this |
|---|---|
| Get a new version | `brew upgrade gkahadane123/tap/magpie-clipboard` |
| Remove it, and keep your clips | `brew uninstall magpie-clipboard` |
| Remove it, and put your clips in the Bin as well | `brew uninstall --zap magpie-clipboard` |

Worth knowing:

- **For a new version, use the long name.** With it, Homebrew looks right away. With
  `magpie-clipboard` alone it looks once a day, and until then says that you have the latest.
- **It is `magpie-clipboard`, not `magpie`.** That one is somebody else's app, and the two
  can't be in one folder.
- **"There is already an App at '/Applications/Magpie.app'"** mostly means that you have
  Magpie from the website. Put it in the Bin and run the command again. Your clips stay,
  because they are kept somewhere else.
- **Apple has not checked Magpie.** macOS stops such an app the first time, because of the
  mark that every download gets. This recipe takes the mark off, so Magpie opens right away.
  Homebrew compares the file with the checksum in the recipe before it installs anything. If
  you would rather have macOS ask, take the `.dmg` from [the website](https://gkahadane123.github.io/magpie/) instead.
