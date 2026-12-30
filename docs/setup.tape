# Render with: vhs docs/setup.tape
Output docs/setup.gif

Require bash
Require git
Require prek
Require uv

Set Shell "bash"
Set FontFamily "Cascadia Code"
Set FontSize 24
Set Columns 79
Set Rows 20
Set Theme "Catppuccin Mocha"
Set Padding 20
Set TypingSpeed 50ms
Set WindowBar Colorful
Set BorderRadius 8
Set MarginFill "#1e1e2e"
Set Margin 20

Hide
Type@0ms "export PS1='$ '" Enter
Type@0ms "export UV_LINK_MODE=copy" Enter
Type@0ms "rm -rf /tmp/python-template && cd /tmp" Enter
Type@0ms "clear" Enter
Show

Sleep 1s
Type "git clone -q https://github.com/thegamecracks/python-template"
Sleep 1s
Enter
Wait /^\$$/
Sleep 1s

Type "cd python-template"
Sleep 1s
Enter
Sleep 1s

Type `uv run python -c "import python_template; print(python_template.hello())"`
Sleep 1s
Enter
Wait /^\$$/
Sleep 1s

Type "uv run pytest"
Sleep 1s
Enter
Wait /^\$$/
Sleep 1s

Type "prek install"
Sleep 1s
Enter
Wait /^\$$/
Sleep 1s

Type "prek run --all-files"
Sleep 1s
Enter
Wait /^\$$/
Sleep 3s
