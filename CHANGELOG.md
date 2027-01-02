# Changelog

## [0.2.0](https://github.com/unfunco/dotfiles/compare/v0.1.0...v0.2.0) (2027-01-02)


### 🎉 New features

* Add envpipe and please to the Brewfile ([#22](https://github.com/unfunco/dotfiles/issues/22)) ([6871f05](https://github.com/unfunco/dotfiles/commit/6871f05fa647e15f2d2aad230fad8af66f9b915f))
* Add the shell history backup script ([#25](https://github.com/unfunco/dotfiles/issues/25)) ([af19ccd](https://github.com/unfunco/dotfiles/commit/af19ccd2569046c034236ccf3008397e136cac0a))
* Carry over settings from the old dotfiles copy ([#24](https://github.com/unfunco/dotfiles/issues/24)) ([07aec18](https://github.com/unfunco/dotfiles/commit/07aec1865bc628eae4c4e274972968640ffca9c6))
* Configure repository creation defaults ([#7](https://github.com/unfunco/dotfiles/issues/7)) ([fbe2471](https://github.com/unfunco/dotfiles/commit/fbe2471b18ebad8d01ba87a1193690861fe9e30f))
* Edit the Zsh command line in Neovim with Ctrl-X Ctrl-E ([#40](https://github.com/unfunco/dotfiles/issues/40)) ([74e4f12](https://github.com/unfunco/dotfiles/commit/74e4f127120350b6ae583ac3922e87a87eaec3d8))
* Enable Ghostty SSH integration ([#12](https://github.com/unfunco/dotfiles/issues/12)) ([3e46320](https://github.com/unfunco/dotfiles/commit/3e4632021a29b77e3fca9161ceb954d3514f9427))
* Install and link everything with make install ([#23](https://github.com/unfunco/dotfiles/issues/23)) ([09003e8](https://github.com/unfunco/dotfiles/commit/09003e87ab1a3f0ec8a990466f864ae36c19a781))
* Jump to familiar directories with Zoxide ([#36](https://github.com/unfunco/dotfiles/issues/36)) ([b09916e](https://github.com/unfunco/dotfiles/commit/b09916e2aa39d786b88ec654a75ea688d4e6d865))
* Keep undo history between Vim and Neovim sessions ([#42](https://github.com/unfunco/dotfiles/issues/42)) ([499edc6](https://github.com/unfunco/dotfiles/commit/499edc6c299c3a763831a04b8f261eac28b7ae14))
* Keep Vim searches centred and visual selections reusable ([#44](https://github.com/unfunco/dotfiles/issues/44)) ([f3f3536](https://github.com/unfunco/dotfiles/commit/f3f35360532f29e8f117b7431203a2b3df257d6a))
* Navigate ripgrep results with Vim's quickfix list ([#43](https://github.com/unfunco/dotfiles/issues/43)) ([a93c2af](https://github.com/unfunco/dotfiles/commit/a93c2af143e66cda21688fe71af2d704e4ed1ec5))
* Search archived Zsh commands with Ctrl-X Ctrl-R ([#39](https://github.com/unfunco/dotfiles/issues/39)) ([ee0aa80](https://github.com/unfunco/dotfiles/commit/ee0aa804b06dae0cc1c54de74d005cfc043b809c))
* Set up a new Mac with one command ([#26](https://github.com/unfunco/dotfiles/issues/26)) ([7666fdf](https://github.com/unfunco/dotfiles/commit/7666fdfcf1973259684cd8019ea9c6b5155a0b78))
* Share Vim configuration with Neovim ([#11](https://github.com/unfunco/dotfiles/issues/11)) ([fac5157](https://github.com/unfunco/dotfiles/commit/fac5157d7e9cc846602914cead5adb55ec669c76))
* Suggest commands from Zsh history as you type ([#37](https://github.com/unfunco/dotfiles/issues/37)) ([a8e614a](https://github.com/unfunco/dotfiles/commit/a8e614a391edb3c9e73845536301cd26f713f512))
* Use fzf in Zsh, Vim and Neovim ([#41](https://github.com/unfunco/dotfiles/issues/41)) ([80d948d](https://github.com/unfunco/dotfiles/commit/80d948d880f5ce814ea0016111051a631cda538d))
* Use P-384 for GitHub SSH and Git signing on Plankton ([#27](https://github.com/unfunco/dotfiles/issues/27)) ([a242b8a](https://github.com/unfunco/dotfiles/commit/a242b8a0d436dbfc7b8882c7a10516b17ab5cba6))


### 🐛 Bug fixes

* Export each .env assignment separately ([#31](https://github.com/unfunco/dotfiles/issues/31)) ([63530ec](https://github.com/unfunco/dotfiles/commit/63530eca9b06b54bc4457b19bb4f37e3d5eebd6b))
* Keep other terminals' history when the day changes ([#29](https://github.com/unfunco/dotfiles/issues/29)) ([1a413af](https://github.com/unfunco/dotfiles/commit/1a413af2b4f68433ed96ba3bf73002959e82cf06))
* Pass arguments to the gh rc alias ([ea92e0b](https://github.com/unfunco/dotfiles/commit/ea92e0b1d19161c32000083e8aa004af67703f9b))
* Restore keyword lookup with K in Vim and Neovim ([#32](https://github.com/unfunco/dotfiles/issues/32)) ([0fd173d](https://github.com/unfunco/dotfiles/commit/0fd173dac6992ac97266ffb0386b1984a95a924c))


### ⚡ Performance improvements

* Format the history date once per prompt in Zsh ([#30](https://github.com/unfunco/dotfiles/issues/30)) ([fb122df](https://github.com/unfunco/dotfiles/commit/fb122dfcd610830c361381d05efe0042d6dfd934))
* Reuse the Homebrew prefix for syntax highlighting ([#34](https://github.com/unfunco/dotfiles/issues/34)) ([33b7166](https://github.com/unfunco/dotfiles/commit/33b7166fd542bc72dfd246c00a3edcf166d13518))
* Use Homebrew's kubectl completions in Zsh ([#33](https://github.com/unfunco/dotfiles/issues/33)) ([46fcfcf](https://github.com/unfunco/dotfiles/commit/46fcfcf336d62dae83d1b855303728c1f10c2e5c))


### 📚 Documentation

* Replace the manual setup steps with one command ([#28](https://github.com/unfunco/dotfiles/issues/28)) ([8fa1c96](https://github.com/unfunco/dotfiles/commit/8fa1c96301a3cea33cf8028302136431d0131c20))


### ⚙️ Continuous integration

* Add PR labelling and Dependabot ([#14](https://github.com/unfunco/dotfiles/issues/14)) ([27e11be](https://github.com/unfunco/dotfiles/commit/27e11befefac13472adab6ac318ca6a3d1d5aabf))
* Label PRs on pull_request instead of pull_request_target ([#18](https://github.com/unfunco/dotfiles/issues/18)) ([2df157f](https://github.com/unfunco/dotfiles/commit/2df157f849bb490e179fadd026bfbeb975498694))
* Standardise Dependabot configuration ([#21](https://github.com/unfunco/dotfiles/issues/21)) ([50409e3](https://github.com/unfunco/dotfiles/commit/50409e333384bd6b9708402ed7b7ba6e26ecc6f5))


### 🧹 Miscellaneous

* Add options to gh/config.yaml ([ea28764](https://github.com/unfunco/dotfiles/commit/ea2876428f10d4430ec95595872bec97e683bbc5))
* Adopt Meta v0.4.1 workflows ([#16](https://github.com/unfunco/dotfiles/issues/16)) ([685ea0f](https://github.com/unfunco/dotfiles/commit/685ea0f3421c81f07866b63f430bdd1dd28576b1))
* Bump actions/checkout from 6.0.2 to 7.0.1 ([#15](https://github.com/unfunco/dotfiles/issues/15)) ([4b89631](https://github.com/unfunco/dotfiles/commit/4b89631b75e4ba9a73bd45033cb48eae139447f4))
* Lock GitHub Actions workflow dependencies ([#13](https://github.com/unfunco/dotfiles/issues/13)) ([2ac99f4](https://github.com/unfunco/dotfiles/commit/2ac99f414358715ec6f3ca911fe8d48e2695ecee))
* Standardise changelog emoji sections ([#17](https://github.com/unfunco/dotfiles/issues/17)) ([bdf0936](https://github.com/unfunco/dotfiles/commit/bdf093649b82145c08a4eb716772f917741e261e))
* Update meta workflow to v0.3.0 ([#10](https://github.com/unfunco/dotfiles/issues/10)) ([aa7c555](https://github.com/unfunco/dotfiles/commit/aa7c555d960083e16ae5574698e3733187aca058))
* Upgrade unfunco/meta workflows to v0.4.2 ([#20](https://github.com/unfunco/dotfiles/issues/20)) ([c685601](https://github.com/unfunco/dotfiles/commit/c68560158ae0eb4802b56c3ade710629b0676d61))
* Use reusable release workflow ([#9](https://github.com/unfunco/dotfiles/issues/9)) ([3f73428](https://github.com/unfunco/dotfiles/commit/3f734284ee1ba5a004caa6c18aaaa30d9f73356f))

## 0.1.0 (2026-09-13)


### ⚠ BREAKING CHANGES

* Replace Apache-2.0 with the MIT License

### 💡 New features

* Add a ghostty configuration ([0e60f17](https://github.com/unfunco/dotfiles/commit/0e60f17cf347541f6de6c3a80f921aa6da7bc3cd))
* Add a GitHub CLI config ([f8ee7f2](https://github.com/unfunco/dotfiles/commit/f8ee7f2f1ada97479fc1f6cfca55211a5056a4a2))
* Add a GitHub repository creation alias ([#6](https://github.com/unfunco/dotfiles/issues/6)) ([bffe5e4](https://github.com/unfunco/dotfiles/commit/bffe5e47d4601208c1a81a6bf715ce2558df8c02))
* Add a tmux config ([bbd5844](https://github.com/unfunco/dotfiles/commit/bbd5844ef680e5487504ea9de4092b5543acab24))
* Add an automated release workflow ([d314e3c](https://github.com/unfunco/dotfiles/commit/d314e3c124eaeed3bee906cca151082bd6cdfbcc))
* Add an initial Makefile and install target ([a1a5b4b](https://github.com/unfunco/dotfiles/commit/a1a5b4bdefcb546ef70efd3814dc6d26686f31de))
* Add an SSH config ([75e815b](https://github.com/unfunco/dotfiles/commit/75e815bed24617e8d02b35dd72709dd613952214))
* Add basic SSH config ([6386bac](https://github.com/unfunco/dotfiles/commit/6386bacf6f0c230ae1b714214dd8b6bd8e0e00b9))
* Add fonts to the Brewfile ([b3ccada](https://github.com/unfunco/dotfiles/commit/b3ccadad68c97f114541c7e2586998f2321b50d9))
* Add JetBrains Mono Nerd Font to the Brewfile ([86d653a](https://github.com/unfunco/dotfiles/commit/86d653a9921941a5c7b1cb0e8fd3087aedb1eadd))
* Add main .zshrc configuration ([f28041a](https://github.com/unfunco/dotfiles/commit/f28041a70f723b91a53fc0e20156971589cc042f))
* Add support libs for the Makefile ([f580f86](https://github.com/unfunco/dotfiles/commit/f580f86d9b4d8c76dd0b6d6fc974fe9a342127bb))
* Always write to the correct history file ([#4](https://github.com/unfunco/dotfiles/issues/4)) ([a250635](https://github.com/unfunco/dotfiles/commit/a2506358f5bce5aa0bb7147704690eebd60b661a))
* Run shellcheck on PRs and pushes to main ([def0107](https://github.com/unfunco/dotfiles/commit/def01077860c8ef1f95f8d1d97dfe8bb6856acc2))
* Support multiple SSH signing keys in Git ([6914453](https://github.com/unfunco/dotfiles/commit/69144536243a5bb026216c4e49f18633ed0a02e1))


### 🐛 Bug fixes

* Preserve history in date based directories ([02b74b9](https://github.com/unfunco/dotfiles/commit/02b74b91fafbf21557750d386f5f4e658c433a09))
* Remove cursor line from Vim configuration ([d666904](https://github.com/unfunco/dotfiles/commit/d666904f5db464593560219112792b31909c726d))
* Update branch name in the CI workflow ([95c79db](https://github.com/unfunco/dotfiles/commit/95c79dbeeb56dc1757d17f32d0f05babd82e4faa))


### 🧹 Miscellaneous

* Add a git configuration for IAG ([10c2f91](https://github.com/unfunco/dotfiles/commit/10c2f91c521ed816115f3d81b9cd65abaa7ea3bc))
* Add a gitconfig for GitHub ([6451a72](https://github.com/unfunco/dotfiles/commit/6451a721ebbea2d7a516089a3adcd269f189d679))
* Add actionlint and yamllint to Brewfile ([82ecbd8](https://github.com/unfunco/dotfiles/commit/82ecbd812a3c965c874f05abcafd7b1312bd593c))
* Add AI tools to the Brewfile ([f635c45](https://github.com/unfunco/dotfiles/commit/f635c4543d18bfde2fce78891ef34f3963da210d))
* Add DO_NOT_TRACK to telemetry config ([0133808](https://github.com/unfunco/dotfiles/commit/0133808a0effb58a515fb3fe37d2e711fa6274f1))
* Add GitHub and VLC to the Brewfile ([5c04525](https://github.com/unfunco/dotfiles/commit/5c0452570d3380e7c9c2d89bb20ba2c55b3fb144))
* Add rg to Brewfile ([3ef0200](https://github.com/unfunco/dotfiles/commit/3ef0200a72827f450237aabc574c553c3fd02b5d))
* Add SPDX copyright headers ([8068ff9](https://github.com/unfunco/dotfiles/commit/8068ff98212d8182e73d513dcf17c0b6e52a9029))
* Add the Slack cask to the Brewfile ([053ba1e](https://github.com/unfunco/dotfiles/commit/053ba1ea4ee447bb580ebed9fefdad49afa10680))
* Bring the Brewfile up to date ([db1798a](https://github.com/unfunco/dotfiles/commit/db1798a440c0dff6370f505f479f0c1cd31c453a))
* Cleanup old git configurations ([d79c3f5](https://github.com/unfunco/dotfiles/commit/d79c3f5c2f2c1e4b1934c474a5f23e113fbabc0b))
* Configure the Ghostty icon ([7800669](https://github.com/unfunco/dotfiles/commit/7800669070d1520a904847247bf12d0bb7ec029d))
* Disable telemetry ([5e0d271](https://github.com/unfunco/dotfiles/commit/5e0d2718252a741a58b44fa1426ee974aa9eddbf))
* Move dotfiles to default directory ([3155cff](https://github.com/unfunco/dotfiles/commit/3155cff5a3283b50e05c262f61dce9edebac4ba6))
* Pin GitHub Actions ([#5](https://github.com/unfunco/dotfiles/issues/5)) ([4485732](https://github.com/unfunco/dotfiles/commit/448573296c7f950e8e37a6ffe04d0b519708e7cd))
* Remove claude-code from Brewfile ([63a4a04](https://github.com/unfunco/dotfiles/commit/63a4a04dcb947c9dd403df799e9fb7cf93970c60))
* Remove HOMEBREW_NO_GOOGLE_ANALYTICS export ([6faac15](https://github.com/unfunco/dotfiles/commit/6faac1532931e458a47ec5f234e77dc0ce75ca1d))
* Replace Apache-2.0 with the MIT License ([004885e](https://github.com/unfunco/dotfiles/commit/004885e59e5bbf5a8356fc4b7896d357ba99d651))
* Update l alias in zshrc ([ad5dff6](https://github.com/unfunco/dotfiles/commit/ad5dff678c9b934cd6185caf5fce9a67fcf4ce0e))
* Update signing keys for Git ([619ad73](https://github.com/unfunco/dotfiles/commit/619ad7350d3526a4f3b2c7887e67408bd6b9b3b6))
* Update the Brewfile ([5c78903](https://github.com/unfunco/dotfiles/commit/5c789030ea2e36dec429ee33e5bd91a6d307752e))
* Use neovim as the $EDITOR default ([54d81d5](https://github.com/unfunco/dotfiles/commit/54d81d5a3f42b99ac2112a050f7a5b95e4dd7450))
