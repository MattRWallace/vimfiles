My vim configuration.

Note: I've changed the core plugin set as some tools have lost maintenance support. Migration instructions are at the bottom.

First, clone this repository into your ~/.vim:

```
$ git clone https://github.com/MattRWallace/vimfiles.git ~/.vim

```

Readme:

The whole setup relies on the vim-plug plugin which installs and updates all your plugins. It installs itself automatically the first time vim starts, as long as curl is available.

The next required step is to link .vimrc from your home folder to the .vimrc inside this .vim folder:

```
$ ln -s ~/.vim/.vimrc ~/.vimrc

```

Finally you can install the plugins:

```
$ vim +PlugInstall +qall

```

To check for updates to any of the plugins, run:

```
$ vim +PlugUpdate +qall

```

Requirements:

Vim 8.2 or newer, built with +job, +channel and +timers (required by ALE). You can check with:

```
$ vim --version | grep -oE '[+-](job|channel|timers)'

```

Install these for the features you use:

```
fzf and ripgrep       file and text search
universal-ctags       tagbar
pyright and ruff      Python
intelephense          PHP (npm i -g intelephense), plus phpcs
clangd                C and C++
eslint and typescript JavaScript
OmniSharp             C#

```

Run :ALEInfo inside vim to see which linters and language servers are active for the current file.

Upgrading from the Vundle version:

The previous version of this configuration used Vundle, neocomplcache and syntastic. Those are gone. To upgrade an existing install:

```
$ cd ~/.vim
$ git pull
$ rm -rf ~/.vim/bundle
$ vim +PlugInstall +qall

```

Backup, swap and undo files now live in ~/.vim/backup, ~/.vim/swap and ~/.vim/undo (created automatically). Old *~ and .*.un~ files left next to your source files can be deleted.

Replaced plugins:

```
vundle                                   vim-plug
syntastic                                ale
neocomplcache / neocomplete / YCM        ale (completion and LSP)
python-mode, pythoncomplete              ale (pyright, ruff)
python.vim, python_match, vim-csharp,
PIV                                      vim-polyglot
ctrlp.vim, ack.vim                       fzf.vim, ripgrep
vim-powerline                            lightline.vim
gundo.vim                                undotree
nerdcommenter                            vim-commentary
vim-css-color                            ap/vim-css-color
closetag.vim                             vim-closetag
```

Key mappings that changed:

```
<C-p>        fuzzy find files (was ctrlp)
,r           recent files
,/           ripgrep search (was :Ack)
gd           go to definition
gr           find references
K            hover documentation
[d and ]d    previous and next diagnostic
<F9>         cycle sidebars: NERDTree, Tagbar, Undotree, closed
```