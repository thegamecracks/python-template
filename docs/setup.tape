# Render with: vhs docs/setup.tape
Output docs/setup.gif

Require bash
Require git
Require prek
Require uv

Set Shell "bash"
Set FontFamily "Cascadia Code"
Set FontSize 22
Set Width 1200
Set Height 640
Set Theme "Catppuccin Mocha"
Set Padding 20
Set TypingSpeed 50ms
Set WindowBar Colorful
Set BorderRadius 8
Set MarginFill "#1e1e2e"
Set Margin 32
Set WaitTimeout 60s

Hide
Type "export PS1='$ '" Enter
Type "export UV_LINK_MODE=copy" Enter
Type "rm -rf /tmp/python-template && cd /tmp" Enter
Type "clear" Enter
Show

Sleep 1s
Type "git clone --quiet https://github.com/thegamecracks/python-template.git"
Sleep 1s
Enter
Wait+Screen /(?m)^\$\s*$/
Sleep 1s

Type "cd python-template"
Sleep 1s
Enter
Sleep 1s

Type `uv run python -c "import python_template; print(python_template.hello())"`
Sleep 1s
Enter
Wait+Screen /Hello, thegamecracks!/
Sleep 1s

Type "uv run pytest"
Sleep 1s
Enter
Wait+Screen /3 passed/
Sleep 1s

Type "prek install"
Sleep 1s
Enter
Wait+Screen /Installed Git hook at/
Sleep 1s

Type "prek run --all-files"
Sleep 1s
Enter
Wait+Screen /(?s)ty.*Passed/
Sleep 2s
