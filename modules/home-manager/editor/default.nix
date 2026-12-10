{ config, pkgs, ... }:

{
  programs.vim = {
    enable = true;
    # TODO: start position to last quit
    extraConfig = ''
      set nu rnu
      set cursorcolumn
      set cursorline
      " set incsearch " this one is not as good
      set autoindent
      set shiftwidth=4 tabstop=4 expandtab
      set expandtab
      set smarttab
      set backspace=indent,eol,start
      set ruler
      set splitright
      set splitbelow
      set undofile
      set shortmess-=S
      set nowrap " disable text wrapping

      " Find file
      set path+=**
      set wildignore+=**/node_modules/**
      set hidden

      " Fold
      autocmd BufWinLeave * if &buftype == "" | silent! mkview | endif
      autocmd BufWinEnter * if &buftype == "" | silent! loadview | endif

      autocmd FileType netrw normal! 2j " moves netrw file explorer to first folder

      " Swapfile
      " set noswapfile
      " set shortmess=A

      " Increment characters
      " set nrformats+=alpha

      set hlsearch " `Ctrl-l` to clear highlighted search. vim-cool also auto clears

      highlight ColorColumn ctermbg=magenta
      call matchadd('ColorColumn', '\%81v', 100)

      highlight CursorColumn ctermbg=238
      highlight CursorLine cterm=NONE ctermbg=238

      " Bracket autocomplete
      inoremap { {}<Esc>ha
      inoremap ( ()<Esc>ha
      inoremap [ []<Esc>ha
      " inoremap " ""<Esc>ha
      " inoremap ` ``<Esc>ha
    '';

    plugins = with pkgs.vimPlugins; [
      vim-surround # cs[']["] & ys1w[]] / yss[)]
      vim-table-mode
      vim-cool
    ];
  };

  # TODO: telescope / class tree / file tree? / file navigation; vifm? / hierarchy view / context display
  programs.neovim = {
    enable = true;

    extraConfig = ''
      set nu rnu
    '';

    extraLuaConfig = ''
      require('orgmode').setup({
        org_agenda_files = '~/org/**/*',
        org_default_notes_file = '~/org/refile.org',
      })
    '';

    plugins = with pkgs.vimPlugins; [
      orgmode
    ];
  };

  programs.vscode = {
    enable = true;
    # mutableExtensionsDir = true;
    profiles = {
      default = {
        extensions = with pkgs.vscode-extensions; [
          mechatroner.rainbow-csv
          vscodevim.vim
          ms-python.python
        ];
      };
      nordic = {
        extensions = []
        ++ 
        pkgs.vscode-utils.extensionsFromVscodeMarketplace [
          {
            name = "nrf-connect";
            publisher = "nordic-semiconductor";
            version = "2026.4.1637";
            sha256 = "sha256-tL/CCb/uV6rCa70g/qJFHn8ybM3iowJUC4LWXOwkEwY=";
          }
        ];
      };
    };
  };

  # TODO: emacs
  # need to manually install doom emacs
  programs.emacs = {
    enable = true;

    extraPackages = epkgs: [
      epkgs.pdf-tools
      epkgs.envrc
    ];
  };

  xdg.configFile."doom" = {
    source = ./doom;
    force = true;
  };
  xdg.configFile."emacs/templates".source = ./emacs_templates;
  # xdg.configFile."emacs/templates".source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/path/to/emacs_templates";
}
