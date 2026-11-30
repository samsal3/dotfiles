" Vim color file
" Name:    freshcut-contrast
" Ported from the FreshCut Contrast TextMate theme by Dayle Rees (MIT).
"
" Colors are picked by environment:
"   - GUI or 'termguicolors': exact hex colors (gui*)
"   - 't_Co' >= 256:          nearest xterm-256 colors
"   - otherwise (16/8):       ANSI colors; the terminal's own background is kept
"                             (macOS/terminal/dark.terminal sets the matching palette)

set background=dark
highlight clear
if exists('syntax_on')
	syntax reset
endif
let g:colors_name = 'freshcut-contrast'

" Palette: [gui, 256-color, 16-color]
let s:p = {
	\ 'none':     ['NONE',    'NONE', 'NONE'],
	\ 'bg':       ['#000000', 16,     'NONE'],
	\ 'fg':       ['#F8F8F2', 255,    15],
	\ 'white':    ['#FFFFFF', 231,    15],
	\ 'black':    ['#000000', 16,     0],
	\ 'line':     ['#151515', 233,    0],
	\ 'menu':     ['#1C1C1C', 234,    8],
	\ 'subtle':   ['#262626', 235,    8],
	\ 'nontext':  ['#3B3A32', 237,    8],
	\ 'linenr':   ['#4E4E4E', 239,    8],
	\ 'comment':  ['#737B84', 243,    8],
	\ 'preproc':  ['#939DA8', 246,    7],
	\ 'keyword':  ['#C8D7E8', 188,    7],
	\ 'string':   ['#E9EE00', 226,    11],
	\ 'number':   ['#8FBE00', 106,    2],
	\ 'constant': ['#00A8C6', 38,     6],
	\ 'type':     ['#4ECDC4', 80,     14],
	\ 'function': ['#AEE239', 149,    10],
	\ 'select':   ['#008097', 30,     4],
	\ 'search':   ['#FFE792', 222,    11],
	\ 'red':      ['#E61F44', 161,    9],
	\ 'green':    ['#A7DA1E', 148,    10],
	\ 'orange':   ['#F7B83D', 215,    3],
	\ 'diffadd':  ['#1E2D00', 22,     2],
	\ 'diffchg':  ['#2D2600', 58,     3],
	\ 'difftext': ['#4D3A00', 94,     11],
	\ 'diffdel':  ['#2D0008', 52,     'NONE'],
	\ 'difffg':   ['NONE',    'NONE', 0],
\ }

let s:i = &t_Co >= 256 ? 1 : 2

" s:hi(group, fg, bg [, attr [, sp]])
function! s:hi(group, fg, bg, ...) abort
	let l:attr = a:0 >= 1 ? a:1 : 'NONE'
	let l:cmd = 'highlight ' . a:group
		\ . ' guifg=' . s:p[a:fg][0] . ' guibg=' . s:p[a:bg][0] . ' gui=' . l:attr
		\ . ' ctermfg=' . s:p[a:fg][s:i] . ' ctermbg=' . s:p[a:bg][s:i] . ' cterm=' . l:attr
	if a:0 >= 2
		let l:cmd .= ' guisp=' . s:p[a:2][0]
	endif
	execute l:cmd
endfunction

" -----------------------------------------------------------------------------
" Editor UI
" -----------------------------------------------------------------------------

call s:hi('Normal',       'fg',       'bg')
call s:hi('Cursor',       'black',    'fg')
call s:hi('lCursor',      'black',    'fg')
call s:hi('CursorIM',     'black',    'fg')
call s:hi('CursorLine',   'none',     'line')
call s:hi('CursorColumn', 'none',     'line')
call s:hi('ColorColumn',  'none',     'line')
call s:hi('CursorLineNr', 'keyword',  'line', 'bold')
call s:hi('LineNr',       'linenr',   'none')
call s:hi('SignColumn',   'comment',  'none')
call s:hi('FoldColumn',   'comment',  'none')
call s:hi('Folded',       'comment',  'line')
call s:hi('NonText',      'nontext',  'none')
call s:hi('EndOfBuffer',  'nontext',  'none')
call s:hi('SpecialKey',   'nontext',  'none')
call s:hi('Conceal',      'comment',  'none')

call s:hi('Visual',       'white',    'select')
call s:hi('VisualNOS',    'white',    'select')
call s:hi('Search',       'black',    'search')
call s:hi('IncSearch',    'black',    'type')
call s:hi('CurSearch',    'black',    'type')
call s:hi('MatchParen',   'type',     'none', 'bold,underline')
call s:hi('QuickFixLine', 'none',     'line', 'bold')

call s:hi('StatusLine',       'fg',      'subtle', 'bold')
call s:hi('StatusLineNC',     'comment', 'line')
call s:hi('StatusLineTerm',   'fg',      'subtle', 'bold')
call s:hi('StatusLineTermNC', 'comment', 'line')
call s:hi('VertSplit',        'subtle',  'none')
call s:hi('TabLine',          'comment', 'line')
call s:hi('TabLineFill',      'none',    'line')
call s:hi('TabLineSel',       'fg',      'bg', 'bold')
call s:hi('WildMenu',         'white',   'select', 'bold')
call s:hi('ToolbarLine',      'none',    'line')
call s:hi('ToolbarButton',    'fg',      'subtle', 'bold')

call s:hi('Pmenu',        'fg',       'menu')
call s:hi('PmenuSel',     'white',    'select', 'bold')
call s:hi('PmenuSbar',    'none',     'subtle')
call s:hi('PmenuThumb',   'none',     'comment')

call s:hi('Directory',    'constant', 'none')
call s:hi('Title',        'constant', 'none', 'bold')
call s:hi('ErrorMsg',     'red',      'none', 'bold')
call s:hi('WarningMsg',   'orange',   'none', 'bold')
call s:hi('ModeMsg',      'keyword',  'none', 'bold')
call s:hi('MoreMsg',      'function', 'none', 'bold')
call s:hi('Question',     'function', 'none', 'bold')

call s:hi('DiffAdd',      'difffg',   'diffadd')
call s:hi('DiffChange',   'difffg',   'diffchg')
call s:hi('DiffText',     'difffg',   'difftext', 'bold')
call s:hi('DiffDelete',   'red',      'diffdel')

call s:hi('SpellBad',     'none',     'none', 'undercurl', 'red')
call s:hi('SpellCap',     'none',     'none', 'undercurl', 'constant')
call s:hi('SpellRare',    'none',     'none', 'undercurl', 'type')
call s:hi('SpellLocal',   'none',     'none', 'undercurl', 'function')

" -----------------------------------------------------------------------------
" Syntax
" -----------------------------------------------------------------------------

call s:hi('Comment',        'comment',  'none')
call s:hi('SpecialComment', 'comment',  'none', 'bold')
call s:hi('Todo',           'search',   'none', 'bold')

call s:hi('Constant',       'constant', 'none')
call s:hi('Boolean',        'constant', 'none')
call s:hi('Character',      'constant', 'none')
call s:hi('String',         'string',   'none')
call s:hi('Number',         'number',   'none')
call s:hi('Float',          'number',   'none')

call s:hi('Identifier',     'fg',       'none')
call s:hi('Function',       'function', 'none')

call s:hi('Statement',      'keyword',  'none')
call s:hi('Conditional',    'keyword',  'none')
call s:hi('Repeat',         'keyword',  'none')
call s:hi('Label',          'keyword',  'none')
call s:hi('Operator',       'keyword',  'none')
call s:hi('Keyword',        'keyword',  'none')
call s:hi('Exception',      'keyword',  'none')

call s:hi('PreProc',        'preproc',  'none')
call s:hi('Include',        'preproc',  'none')
call s:hi('Define',         'preproc',  'none')
call s:hi('Macro',          'preproc',  'none')
call s:hi('PreCondit',      'preproc',  'none')

call s:hi('Type',           'type',     'none')
call s:hi('StorageClass',   'constant', 'none')
call s:hi('Structure',      'type',     'none')
call s:hi('Typedef',        'type',     'none')

call s:hi('Special',        'type',     'none')
call s:hi('SpecialChar',    'constant', 'none')
call s:hi('Tag',            'type',     'none')
call s:hi('Delimiter',      'fg',       'none')
call s:hi('Debug',          'orange',   'none')

call s:hi('Underlined',     'type',     'none', 'underline')
call s:hi('Ignore',         'nontext',  'none')
call s:hi('Error',          'white',    'constant')

" Diff / git output
call s:hi('diffAdded',      'green',    'none')
call s:hi('diffRemoved',    'red',      'none')
call s:hi('diffChanged',    'orange',   'none')
call s:hi('diffFile',       'comment',  'none', 'bold')
call s:hi('diffLine',       'constant', 'none')

" Markdown
call s:hi('markdownHeadingDelimiter', 'keyword',  'none')
call s:hi('markdownCode',             'string',   'none')
call s:hi('markdownCodeBlock',        'constant', 'none')
call s:hi('markdownUrl',              'type',     'none', 'underline')

" -----------------------------------------------------------------------------
" :terminal colors (used with GUI or 'termguicolors')
" -----------------------------------------------------------------------------

let g:terminal_ansi_colors = [
	\ '#000000', '#E61F44', '#8FBE00', '#F7B83D',
	\ '#008097', '#939DA8', '#00A8C6', '#C8D7E8',
	\ '#737B84', '#E61F44', '#AEE239', '#E9EE00',
	\ '#00A8C6', '#939DA8', '#4ECDC4', '#F8F8F2',
\ ]

delfunction s:hi
unlet s:p s:i
