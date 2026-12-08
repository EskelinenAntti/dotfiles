#!/bin/sh
grep -qxF 'source ~/.config/zsh/zshrc' ~/.zshrc 2>/dev/null || echo 'source ~/.config/zsh/zshrc' >> ~/.zshrc
