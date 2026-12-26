" claude_ansi.vim: pure black background, Claude Code "Dark mode (ANSI colors only)" style.
" Uses the terminal's 16 ANSI colors; hex values apply with termguicolors.

highlight clear
if exists('syntax_on')
  syntax reset
endif
set background=dark
let g:colors_name = 'claude_ansi'

"              name         cterm   gui (hex)
let s:c = {
      \ 'bg':      ['16',   '#000000'],
      \ 'bg1':     ['233',  '#121212'],
      \ 'bg2':     ['235',  '#262626'],
      \ 'bg3':     ['237',  '#3a3a3a'],
      \ 'fg':      ['15',   '#e6e6e6'],
      \ 'fg_dim':  ['7',    '#a8a8a8'],
      \ 'gray':    ['8',    '#6c6c6c'],
      \ 'claude':  ['173',  '#d77757'],
      \ 'red':     ['9',    '#ff6b6b'],
      \ 'green':   ['10',   '#8cd47e'],
      \ 'yellow':  ['11',   '#f0c674'],
      \ 'blue':    ['12',   '#7aa8ff'],
      \ 'magenta': ['13',   '#d7a0ff'],
      \ 'cyan':    ['14',   '#6fd3e0'],
      \ 'none':    ['NONE', 'NONE'],
      \ }

" Fallback for 8/16-color terminals
if !has('gui_running') && !(exists('&termguicolors') && &termguicolors)
      \ && str2nr(&t_Co) < 256
  let s:c.bg     = ['0', '#000000']
  let s:c.bg1    = ['0', '#121212']
  let s:c.bg2    = ['8', '#262626']
  let s:c.bg3    = ['8', '#3a3a3a']
  let s:c.claude = ['9', '#d77757']
endif

function! s:hi(group, fg, bg, ...) abort
  let l:attr = a:0 ? a:1 : 'NONE'
  let l:f = s:c[a:fg]
  let l:b = s:c[a:bg]
  execute printf('highlight %s ctermfg=%s ctermbg=%s guifg=%s guibg=%s cterm=%s gui=%s',
        \ a:group, l:f[0], l:b[0], l:f[1], l:b[1], l:attr, l:attr)
endfunction

" UI
call s:hi('Normal',       'fg',     'bg')
call s:hi('NonText',      'bg3',    'none')
call s:hi('EndOfBuffer',  'bg',     'none')
call s:hi('SpecialKey',   'bg3',    'none')
call s:hi('Whitespace',   'bg3',    'none')
call s:hi('LineNr',       'gray',   'bg')
call s:hi('CursorLineNr', 'claude', 'bg1',  'bold')
call s:hi('CursorLine',   'none',   'bg1')
call s:hi('CursorColumn', 'none',   'bg1')
call s:hi('ColorColumn',  'none',   'bg1')
call s:hi('SignColumn',   'gray',   'bg')
call s:hi('FoldColumn',   'gray',   'bg')
call s:hi('Folded',       'gray',   'bg1',  'italic')
call s:hi('VertSplit',    'bg3',    'bg')
call s:hi('Visual',       'none',   'bg3')
call s:hi('VisualNOS',    'none',   'bg3')
call s:hi('MatchParen',   'claude', 'none', 'bold,underline')
call s:hi('Search',       'bg',     'claude')
call s:hi('IncSearch',    'bg',     'yellow', 'bold')
call s:hi('CurSearch',    'bg',     'yellow', 'bold')

call s:hi('StatusLine',   'fg',     'bg2')
call s:hi('StatusLineNC', 'gray',   'bg1')
call s:hi('User1',        'bg',     'claude', 'bold')
call s:hi('User2',        'fg_dim', 'bg3')
call s:hi('TabLine',      'gray',   'bg1')
call s:hi('TabLineFill',  'none',   'bg')
call s:hi('TabLineSel',   'bg',     'claude', 'bold')
call s:hi('WildMenu',     'bg',     'claude', 'bold')

call s:hi('Pmenu',        'fg',     'bg2')
call s:hi('PmenuSel',     'bg',     'claude', 'bold')
call s:hi('PmenuSbar',    'none',   'bg2')
call s:hi('PmenuThumb',   'none',   'gray')

call s:hi('Title',        'claude', 'none', 'bold')
call s:hi('Directory',    'blue',   'none', 'bold')
call s:hi('ModeMsg',      'claude', 'none', 'bold')
call s:hi('MoreMsg',      'green',  'none')
call s:hi('Question',     'green',  'none')
call s:hi('ErrorMsg',     'red',    'none', 'bold')
call s:hi('WarningMsg',   'yellow', 'none')
call s:hi('QuickFixLine', 'none',   'bg2')
call s:hi('Conceal',      'gray',   'none')

call s:hi('DiffAdd',      'green',  'bg1')
call s:hi('DiffDelete',   'red',    'bg1')
call s:hi('DiffChange',   'yellow', 'bg1')
call s:hi('DiffText',     'yellow', 'bg3',  'bold')

call s:hi('SpellBad',     'red',    'none', 'undercurl')
call s:hi('SpellCap',     'yellow', 'none', 'undercurl')
call s:hi('SpellRare',    'magenta','none', 'undercurl')
call s:hi('SpellLocal',   'cyan',   'none', 'undercurl')

" Syntax
call s:hi('Comment',      'gray',    'none', 'italic')

call s:hi('Constant',     'magenta', 'none')
call s:hi('String',       'green',   'none')
call s:hi('Character',    'green',   'none')
call s:hi('Number',       'magenta', 'none')
call s:hi('Boolean',      'magenta', 'none', 'bold')
call s:hi('Float',        'magenta', 'none')

call s:hi('Identifier',   'fg',      'none')
call s:hi('Function',     'yellow',  'none')

call s:hi('Statement',    'blue',    'none')
call s:hi('Conditional',  'blue',    'none')
call s:hi('Repeat',       'blue',    'none')
call s:hi('Label',        'blue',    'none')
call s:hi('Keyword',      'blue',    'none')
call s:hi('Exception',    'blue',    'none')
call s:hi('Operator',     'fg_dim',  'none')

call s:hi('PreProc',      'claude',  'none')
call s:hi('Include',      'claude',  'none')
call s:hi('Define',       'claude',  'none')
call s:hi('Macro',        'claude',  'none')
call s:hi('PreCondit',    'claude',  'none')

call s:hi('Type',         'cyan',    'none')
call s:hi('StorageClass', 'blue',    'none')
call s:hi('Structure',    'cyan',    'none')
call s:hi('Typedef',      'cyan',    'none')

call s:hi('Special',      'claude',  'none')
call s:hi('SpecialChar',  'claude',  'none')
call s:hi('Tag',          'claude',  'none')
call s:hi('Delimiter',    'fg_dim',  'none')
call s:hi('SpecialComment','gray',   'none', 'bold,italic')
call s:hi('Debug',        'red',     'none')

call s:hi('Underlined',   'blue',    'none', 'underline')
call s:hi('Ignore',       'bg3',     'none')
call s:hi('Error',        'red',     'none', 'bold,underline')
call s:hi('Todo',         'bg',      'claude', 'bold')

" Language tweaks
highlight! link diffAdded         DiffAdd
highlight! link diffRemoved       DiffDelete
highlight! link diffChanged       DiffChange
highlight! link diffLine          Title
highlight! link gitcommitSummary  Title

highlight! link htmlTag           Delimiter
highlight! link htmlEndTag        Delimiter
highlight! link htmlTagName       Statement
highlight! link htmlArg           Type
highlight! link xmlTag            Delimiter
highlight! link xmlTagName        Statement
highlight! link xmlAttrib         Type

highlight! link markdownH1        Title
highlight! link markdownH2        Title
highlight! link markdownHeadingDelimiter Title
highlight! link markdownCode      String
highlight! link markdownCodeBlock String
highlight! link markdownUrl       Underlined
call s:hi('markdownBold',   'fg', 'none', 'bold')
call s:hi('markdownItalic', 'fg', 'none', 'italic')

highlight! link pythonBuiltin     Function
highlight! link pythonDecorator   PreProc
highlight! link pythonDecoratorName PreProc
highlight! link jsFunction        Keyword
highlight! link javaScriptFunction Keyword
highlight! link shDeref           Special
highlight! link shVariable        Identifier
highlight! link vimCommand        Statement
highlight! link vimFuncName       Function
highlight! link netrwDir          Directory
highlight! link netrwClassify     Delimiter

delfunction s:hi
unlet s:c
