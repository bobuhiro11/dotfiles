" Policies:
"
" - Prioritize built-in functions, pure vimscript plug-ins, and other plug-ins
" - Remove unnecessary plugins.
" - Remove plugins for specific languages
" - Don't use neovim
" - Don't block user actions
"
" Vim:
" git clone https://github.com/vim/vim.git && cd vim
" ./configure --enable-luainterp --enable-pythoninterp --enable-python3interp
" make -j4
" sudo make install
"
" Node.js:
" curl -sL install-node.now.sh/lts | sudo bash
"
" vim-plug:
" curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
"
" rust-analyzer:
" git clone https://github.com/rust-analyzer/rust-analyzer.git
" cd rust-analyzer
" change members = ["crates/*"] in Cargo.toml
" cargo build
" sudo cp ./target/release/rust-analyzer /usr/local/bin/
"
" Font:
" brew tap homebrew/cask-fonts
" brew install font-hack-nerd-font --cask
"
" Ripgrep:
" curl -LO https://github.com/BurntSushi/ripgrep/releases/download/13.0.0/ripgrep-13.0.0-x86_64-unknown-linux-musl.tar.gz
" tar -zxvf ripgrep-13.0.0-x86_64-unknown-linux-musl.tar.gz
" mv ripgrep-13.0.0-x86_64-unknown-linux-musl/rg ~/bin/
"
if ! empty(glob('~/.vim/autoload/plug.vim'))
  call plug#begin()
  Plug 'airblade/vim-gitgutter'
  Plug 'prabirshrestha/asyncomplete-lsp.vim'
  Plug 'prabirshrestha/asyncomplete.vim'
  Plug 'cespare/vim-toml', {'branch': 'main'}
  Plug 'chase/vim-ansible-yaml'
  Plug 'junegunn/fzf', { 'dir': '~/.fzf', 'do': './install --all' }
  Plug 'junegunn/fzf.vim'
  Plug 'junegunn/vim-easy-align'
  Plug 'kchmck/vim-coffee-script'
  Plug 'lambdalisue/suda.vim'
  Plug 'sonph/onehalf', { 'rtp': 'vim' }
  if v:version >= 802 || has('nvim')
    Plug 'prabirshrestha/vim-lsp'
  endif
  Plug 'sunaku/tmux-navigate'
  Plug 'preservim/nerdtree', { 'on': 'NERDTreeToggle' }
  Plug 'tiagofumo/vim-nerdtree-syntax-highlight'
  Plug 'tpope/vim-commentary'
  Plug 'tpope/vim-fugitive'
  Plug 'rbong/vim-flog'
  Plug 'tpope/vim-repeat'
  " disable the commit below to regex in g:github_enterprise_urls:
  "   https://github.com/tpope/vim-rhubarb/commit/b4aad6d
  "   https://github.com/tpope/vim-rhubarb/issues/67
  Plug 'tpope/vim-rhubarb', {'commit': 'b4aad6d~'}
  Plug 'tpope/vim-sleuth'
  Plug 'tpope/vim-surround'
  Plug 'tpope/vim-unimpaired'
  Plug 'vim-airline/vim-airline'
  Plug 'vim-airline/vim-airline-themes'
  Plug 'vim-jp/vimdoc-ja'
  Plug 'github/copilot.vim', {'tag': 'v1.32.0'}
  Plug 'iamcco/markdown-preview.nvim', { 'do': { -> mkdp#util#install() }, 'for': ['markdown', 'vim-plug']}
  call plug#end()
endif
function s:is_plugged(name)
  return exists('g:plugs') && has_key(g:plugs, a:name) && isdirectory(g:plugs[a:name].dir)
endfunction
function! RipgrepFzf(query, fullscreen)
  let query = substitute(a:query, ' ', '.*', 'g')

  if executable('rg')
    let l:command_fmt = 'rg --text --no-binary --column --line-number --no-heading --color=always --ignore-case --colors "match:fg:0xe4,0x56,0x49" --colors "path:fg:0x38,0x3a,0x42" --colors "line:fg:0x38,0x3a,0x42" -g "!zz_generated.deepcopy.go" %s || true'
  else
    let l:command_fmt = 'GREP_COLORS="fn=:ln=:se=:" grep --color=always -irnIH --max-count=100 --exclude-dir=.svn --exclude-dir=.git --exclude=tags --exclude=tags.lock --exclude-dir=vendor %s ./ || true'
  endif
  let initial_command = printf(command_fmt, shellescape(query))
  let reload_command = printf(command_fmt, " $(echo {q} | sed 's/ /.*/g')")
  let spec = {'options': ['--phony', '--query', query, '--bind', 'change:reload:'.reload_command]}
  call fzf#vim#grep(initial_command, 1, fzf#vim#with_preview(spec), a:fullscreen)
endfunction
if has('nvim')
  set signcolumn=yes
elseif v:version >= 802
  set shortmess=cfilnxtToOS
  set completeopt=menuone,noselect,popup
  " set diffopt=internal,filler,algorithm:histogram,indent-heuristic
  set signcolumn=yes
elseif v:version >= 800
  set completeopt=menuone,noselect
end
" For true color support
" https://gist.github.com/andersevenrud/015e61af2fd264371032763d4ed965b6
if !has('gui_running') && &term =~ '^\%(screen\|tmux\|xterm\)' && v:version >= 802
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  let &t_ZH = "\e[3m"
  let &t_ZR = "\e[23m"
endif
set noshowmode
set helplang=ja
set ttimeoutlen=0
set viewoptions-=options
set background=light
set nobackup
set nowritebackup
set ambiwidth=single
set backspace=indent,eol,start
set cinkeys-=0#
set cmdheight=1
set updatetime=300
set nolist
set number
set norelativenumber
set wildmenu
set nocursorline
set nocursorcolumn
set encoding=utf-8
set expandtab
set fileencodings=utf8,ucs-bom,iso-2022-jp-3,iso-2022-jp,eucjp-ms,euc-jisx0213,euc-jp,sjis,cp932,utf-8
set foldmethod=marker
set hidden
set hlsearch
set ignorecase
set incsearch
set keywordprg=:help
if has('nvim')
  set laststatus=3
else
  set laststatus=2
end
set nopaste
set shellslash
set shiftwidth=2
set showmatch
set smartindent
set smarttab
set softtabstop=2
set tabstop=2
set whichwrap=b,s,h,l,<,>,[,]
"set grepprg=grep\ -rnIH\ --max-count=100\ --exclude-dir=.svn\ --exclude-dir=.git\ --exclude=tags\ --exclude=tags.lock\ --exclude-dir=vendor\ $*\ ./
set virtualedit=block
set nostartofline
set noswapfile
set nospell
set spelllang=en,cjk
set title
set titlestring=this-is-vim
set autoread
set confirm
set noautochdir
set guicursor=i:block
let g:github_enterprise_urls = ['[-_\.a-zA-Z0-9]\+']
let g:netrw_liststyle=3
let g:netrw_banner=0
let g:netrw_sizestyle='H'
let g:netrw_timefmt='%Y/%m/%d(%a) %H:%M:%S'
let g:netrw_preview=1
let g:lsp_fold_enabled = 0
let g:lsp_inlay_hints_enabled = 0
let g:lsp_format_sync_timeout = 1000
if s:is_plugged('vim-airline')
  let g:airline#extensions#lsp#enabled = 1
  let g:airline#extensions#whitespace#enabled = 0
  let g:airline#extensions#branch#enabled = 1
  let g:airline#extensions#wordcount#enabled = 0
  let g:airline_powerline_fonts = 1
  let g:airline_theme='onehalflight'
  let g:airline_section_z = airline#section#create_right(['colnr'])
endif
let g:suda_smart_edit = 1
let g:mkdp_echo_preview_url = 1
let g:vim_markdown_folding_style_pythonic = 1
let g:vim_markdown_new_list_item_indent = 2
let g:vim_markdown_frontmatter = 1
let g:NERDTreeShowHidden = 1
let g:mapleader = ' '
let g:UltiSnipsExpandTrigger='<c-e>'
let g:NERDTreeChDirMode = 0
let g:asyncomplete_popup_delay = 10
let g:asyncomplete_auto_completeopt = 0
let g:EasyMotion_do_mapping = 0
let g:EasyMotion_smartcase = 1
let g:fugitive_summary_format = "%cs || %s %d || %<(20,trunc)%an"
let g:fzf_layout = { 'down': '~20%' }
let g:fzf_preview_window = []
let $FZF_DEFAULT_OPTS = $FZF_DEFAULT_OPTS . ' --bind ctrl-q:select-all+accept'
let g:copilot_filetypes = { '*': v:true }
let g:tmuxcomplete#asyncomplete_source_options = {
      \ 'name':      'tmuxcomplete',
      \ 'whitelist': ['*'],
      \ 'blacklist': ['text'],
      \ 'config': {
      \     'splitmode':      'words',
      \     'filter_prefix':   1,
      \     'show_incomplete': 1,
      \     'sort_candidates': 0,
      \     'scrollback':      0,
      \     'truncate':        0
      \     }
      \ }
nnoremap <leader>. :source $HOME/.vimrc<CR>
nnoremap <C-p> :Files<CR>
nnoremap <C-l> :History<CR>
nnoremap <C-@> :CD<CR>
nnoremap <Leader>p :Git pr 
nnoremap <Leader>s :call ToggleGit('Git show')<CR>
nnoremap <Leader>g :call ToggleGit('Git')<CR>
nnoremap <Leader>l :call ToggleGit('Git log')<CR>
nnoremap <Leader>d :call ToggleGit('Git diff HEAD')<CR>
nnoremap <Leader>b :GBrowse \| GBrowse!<CR>
vnoremap <Leader>b :GBrowse \| GBrowse!<CR>
nnoremap <silent> <C-k> :bnext<CR>
nnoremap <silent> <C-s> :bprevious<CR>
nnoremap <silent> <expr> <c-g> ':RG ' . expand("<cword>") . '<CR>'
nnoremap <Leader>f :NERDTreeToggle<CR>
inoremap <silent> <c-a> <home>
inoremap <silent> <c-e> <end>
inoremap <silent> <c-f> <right>
inoremap <silent> <c-b> <left>
inoremap <silent> <c-k> <c-o>D
noremap  <c-c> <esc>
noremap! <c-c> <esc>
cnoremap <C-a> <Home>
cnoremap <C-e> <End>
cnoremap <C-b> <Left>
cnoremap <C-f> <Right>
cnoremap <C-k> <C-e><C-u>
nnoremap <S-Tab> <<
inoremap <S-Tab> <C-d>
nnoremap n /<CR>
nnoremap N ?<CR>
map q <nop>
nmap s <Plug>(easymotion-overwin-f2)
nnoremap <silent> K :call <SID>show_documentation()<CR>
syntax enable
filetype plugin indent on
highlight Directory guifg=#FF0000 ctermfg=lightblue ctermbg=black guibg=black
highlight VertSplit guibg=NONE cterm=NONE
highlight SpecialKey ctermfg=darkgray guifg=darkgray ctermbg=black guibg=black
highlight clear SpellBad
highlight SpellBad cterm=underline
highlight clear SpellCap
highlight SpellCap cterm=underline,bold
scriptencoding utf-8
command! Pbcopy silent %w !pbcopy
command! -nargs=* -bang RG call RipgrepFzf(<q-args>, <bang>0)
command! -nargs=* -complete=dir CD call fzf#run(fzf#wrap({'source': 'find ~ -maxdepth 3 -type d', 'sink': 'cd'}))
if s:is_plugged('onehalf')
  colorscheme onehalflight
  set termguicolors
endif
function! ToggleGit(command) abort
  let l:before = winnr('$')
  execute 'botright vertical' a:command

  let l:after = winnr('$')
  let l:new_winnr = l:after > l:before ? winnr() : -1

  for l:winnr in range(1, winnr('$'))
    if l:winnr == l:new_winnr
      continue
    endif
    if !empty(getwinvar(l:winnr, 'fugitive_status'))
      exe l:winnr 'close'
    elseif getwinvar(l:winnr, '&filetype') ==# 'git' || getwinvar(l:winnr, '&filetype') ==# 'gitcommit'
      exe l:winnr 'close'
    endif
  endfor
endfunction
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  elseif exists(':LspHover') == 2 && exists('*lsp#get_allowed_servers') && !empty(lsp#get_allowed_servers())
    execute 'LspHover'
  else
    execute '!' . &keywordprg . ' ' . expand('<cword>')
  endif
endfunction

if s:is_plugged('asyncomplete.vim')
  inoremap <silent><expr> <cr> pumvisible() ? asyncomplete#close_popup() . "\<CR>" : "\<C-g>u\<CR>"
  inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ CheckBackspace() ? "\<Tab>" :
      \ asyncomplete#force_refresh()
  inoremap <expr><S-TAB> pumvisible() ? "\<C-p>" : "\<C-h>"
endif

command! -nargs=0 Format call <SID>format_document()
command! -nargs=0 OR call <SID>organize_imports()

function! s:format_document() abort
  if exists(':LspDocumentFormatSync') == 2 && exists('*lsp#get_allowed_servers') && !empty(lsp#get_allowed_servers())
    execute 'LspDocumentFormatSync'
  else
    echo 'LSP format is not available'
  endif
endfunction

function! s:organize_imports() abort
  if exists('*lsp#ui#vim#code_action#do') && exists('*lsp#get_allowed_servers') && !empty(lsp#get_allowed_servers())
    call lsp#ui#vim#code_action#do({
          \ 'sync': v:true,
          \ 'query': 'source.organizeImports',
          \ })
  else
    echo 'LSP organize imports is not available'
  endif
endfunction

function! s:on_lsp_buffer_enabled() abort
  setlocal omnifunc=lsp#complete
  setlocal signcolumn=yes
  if exists('+tagfunc')
    setlocal tagfunc=lsp#tagfunc
  endif
  nmap <silent><buffer> gd <Plug>(lsp-definition)
  nmap <silent><buffer> gr <Plug>(lsp-references)
  nmap <silent><buffer> gi <Plug>(lsp-implementation)
  nmap <silent><buffer> gt <Plug>(lsp-type-definition)
  nmap <silent><buffer> <leader>rn <Plug>(lsp-rename)
  nmap <silent><buffer> [g <Plug>(lsp-previous-diagnostic)
  nmap <silent><buffer> ]g <Plug>(lsp-next-diagnostic)
endfunction

function! s:register_lsp_servers() abort
  if executable('gopls')
    " go install golang.org/x/tools/gopls@latest
    call lsp#register_server({
          \ 'name': 'gopls',
          \ 'cmd': {server_info->['gopls']},
          \ 'allowlist': ['go'],
          \ })
  endif

  if executable('pyright-langserver')
    " npm install -g pyright
    call lsp#register_server({
          \ 'name': 'pyright',
          \ 'cmd': {server_info->['pyright-langserver', '--stdio']},
          \ 'allowlist': ['python'],
          \ })
  endif

  if executable('vim-language-server')
    " npm install -g vim-language-server
    call lsp#register_server({
          \ 'name': 'vim-language-server',
          \ 'cmd': {server_info->['vim-language-server', '--stdio']},
          \ 'allowlist': ['vim'],
          \ })
  endif

  if executable('bash-language-server')
    " npm install -g bash-language-server
    call lsp#register_server({
          \ 'name': 'bash-language-server',
          \ 'cmd': {server_info->['bash-language-server', 'start']},
          \ 'allowlist': ['sh'],
          \ })
  endif

  if executable('yaml-language-server')
    " npm install -g yaml-language-server
    call lsp#register_server({
          \ 'name': 'yaml-language-server',
          \ 'cmd': {server_info->['yaml-language-server', '--stdio']},
          \ 'allowlist': ['yaml'],
          \ })
  endif

  if executable('rust-analyzer')
    " Install rust-analyzer manually and ensure it is in $PATH.
    call lsp#register_server({
          \ 'name': 'rust-analyzer',
          \ 'cmd': {server_info->['rust-analyzer']},
          \ 'allowlist': ['rust'],
          \ })
  endif
endfunction

augroup MyLsp
  autocmd!
  autocmd User lsp_setup call s:register_lsp_servers()
  autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END

augroup MyAutoCmd
  autocmd!
  "	hard	tab	
  "　Zenkaku　Space　
  " spaces at EOL 
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * highlight TAB ctermbg=237 guibg=#f0f0f0
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * highlight WhitespaceEOL ctermbg=red guibg=red
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * highlight ZenkakuSpace ctermbg=red guibg=red
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * highlight! link SignColumn LineNr
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * call matchadd('ZenkakuSpace', '　')
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * call matchadd('TAB', '\t')
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * call matchadd('WhitespaceEOL', '\s\+$')
  autocmd VimEnter,WinEnter,ColorScheme,Syntax * call matchadd('Todo', '\(TODO\|NOTE\|XXX\|FIXME\):')
  autocmd BufRead,BufNewFile .git/COMMIT_EDITMSG,COMMIT_EDITMSG setlocal buflisted viminfo=
  autocmd BufRead,BufNewFile .vimrc setlocal buflisted
  autocmd InsertEnter,WinEnter,CursorHold * checktime
  autocmd FileType python     setlocal shiftwidth=4 tabstop=4 softtabstop=4 expandtab
  autocmd FileType make       setlocal shiftwidth=4 tabstop=4 softtabstop=4 noexpandtab
  autocmd FileType go         setlocal shiftwidth=4 tabstop=4 softtabstop=4 noexpandtab
  autocmd FileType c          setlocal shiftwidth=8 tabstop=8 softtabstop=8 noexpandtab
  autocmd FileType rst,mail,yaml,markdown   setlocal colorcolumn=79
  autocmd FileType yaml,json  setlocal cursorline cursorcolumn
  autocmd BufWritePost * if expand('%') != '' && &buftype !~ 'nofile' | silent! call mkdir($HOME . "/.vim", "p") | mkview | endif
  autocmd BufRead * if expand('%') != '' && &buftype !~ 'nofile' | silent loadview | endif
augroup END

if !has('nvim') && has('job') && empty($TMUX)
      \ && !empty($HERDR_PANE_ID) && !empty($HERDR_SOCKET_PATH)
  function! s:HerdrNavigate(window, direction) abort
    if winnr(a:window) != winnr()
      execute 'wincmd ' . a:window
      return
    endif
    call job_start(['/bin/sh', expand('~/bin/navigate.sh'), 'edge',
          \ a:direction, $HERDR_PANE_ID],
          \ {'in_io': 'null', 'out_io': 'null', 'err_io': 'null'})
  endfunction

  " Reserved for injected Herdr keys, scoped to Vim in a Herdr pane.
  for [s:key, s:window, s:direction] in [
        \ ['F9', 'h', 'left'], ['F10', 'j', 'down'],
        \ ['F11', 'k', 'up'], ['F12', 'l', 'right']]
    for s:mode in ['n', 'i', 'x', 't']
      execute s:mode . 'noremap <silent> <' . s:key . '> <Cmd>call <SID>HerdrNavigate('
            \ . string(s:window) . ', ' . string(s:direction) . ')<CR>'
    endfor
  endfor
  unlet s:key s:window s:direction s:mode
endif

if filereadable(expand('~/.vimrc.local'))
  source ~/.vimrc.local
endif
