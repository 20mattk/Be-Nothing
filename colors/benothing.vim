" File:        ~/.vim/colors/benothing.vim
" Author:      Matt Karenbauer
" Repository:  https://github.com/20mattk/Be-Nothing
" Description: Inspired by album art colors of "Be Nothing." by Boston Manor.
" Last Change: 2026-12-27


" === COLORS ================================================================ "
let s:none_hex='NONE'
let s:none_256='NONE'

let s:black_hex='#1c1c1c'
let s:black_256='234'

let s:white_hex='#ffffff'
let s:white_256='231'

let s:gray_hex='#808080'
let s:gray_256='244'

let s:accent_hex='#ceeaed'
let s:accent_256='195'

let s:red_hex='#ff5f00'
let s:red_256='202'


" === HELPER FUNCTION ======================================================= "
function! s:hi(group, fg, bg, style = 'NONE') abort
  execute 'highlight' a:group
        \ 'gui=' . a:style 'cterm=' . a:style
        \ 'guifg=' . s:{a:fg}_hex 'ctermfg=' . s:{a:fg}_256
        \ 'guibg=' . s:{a:bg}_hex 'ctermbg=' . s:{a:bg}_256
endfunction


" === THEME SETTINGS ======================================================== "
set background=dark
highlight clear
let g:colors_name="benothing"


" === UNCATEGORIZED ========================================================= "

" Normal: default text and background
"   n/a
" SpeicalKey: view special characters like tabs, endline, etc.
"   :set list, :set nolist
" NonText: view special characters like tabs, endline, etc.
"   :set list, :set nolist
" Directory: folder names, directory listings
"   :Explore
" Conceal: hide or replace text marked as concealable
"   setlocal conceallevel=[0|1|2]
" QuickFixLine: the currently-selected item in the quick fix window
"   :copen

call s:hi('Normal', 'white', 'black')
call s:hi('SpecialKey', 'gray', 'black')
call s:hi('NonText', 'gray', 'none')
call s:hi('Directory', 'white', 'none')
call s:hi('Conceal', 'gray', 'none')
call s:hi('QuickFixLine', 'black', 'accent')

" === CURSOR AND GUIDES ===================================================== "
" Cursor: the cursor
"   n/a
" CursorColumn: a vertical column that moves with the cursor
"   :set cursorcolumn
" CursorLine: a horizontal line that moves with the cursor
"   :set cursorline, :set cursorlineopt=both
" ColorColumn: vertical ruler column guide
"   :set colorcolumn=80

call s:hi('Cursor', 'black', 'accent')
call s:hi('CursorColumn', 'black', 'accent')
call s:hi('CursorLine', 'black', 'accent')
call s:hi('ColorColumn', 'none', 'gray')


" === SEARCHING ============================================================= "
" Search: all typing search matches
"   :set hlsearch, :set nohlsearch
" IncSearch: live search match while typing
"   :set incsearch
" CurSearch: match current under cursor
"   search, then n
" MatchParen: highlighting the opposite matching bracket/paren/brace
"   %

call s:hi('Search', 'black', 'accent')
call s:hi('IncSearch', 'black', 'accent')
call s:hi('CurSearch', 'black', 'accent')
call s:hi('MatchParen', 'black', 'gray')


" === MESSAGES ============================================================== "
" MoreMsg: '-- More --' paging prompt
"   n/a
" ModeMsg: mode indicator/notice
"   n/a
" ErrorMsg: error messages
"   :asdf
" Question: text of 'press ENTER' prompts
"   :highlight, go to end
" WarningMsg: warning messages
"   search past last match

call s:hi('MoreMsg', 'accent', 'none')
call s:hi('ModeMsg', 'accent', 'none')
call s:hi('ErrorMsg', 'red', 'none')
call s:hi('Question', 'accent', 'none')
call s:hi('WarningMsg', 'red', 'none')


" === LINE NUMBERS ========================================================== "
" LineNr: line numbers
"   :set number
" CursorLineNr: current line number cursor is on
"   :set number cursorline
" LineNrAbove: line numbers above cursor
"   :set relativenumber
" LineNrBelow: line numbers below cursor
"   :set relativenumber
" EndOfBuffer: ~ lines after the end of the file
"   n/a

call s:hi('LineNr', 'gray', 'none')
call s:hi('CursorLineNr', 'accent', 'none', 'bold')
call s:hi('LineNrAbove', 'gray', 'none')
call s:hi('LineNrBelow', 'gray', 'none')
call s:hi('EndOfBuffer', 'gray', 'none')


" === SIGNING =============================================================== "
" SignColumn: color of the sign column
"   :set signcolumn=yes
" CursorLineSign: color of the sign column only at the cursor line
"   :set signcolumn=yes cursorline

call s:hi('SignColumn', 'accent', 'black')
call s:hi('CursorLineSign', 'accent', 'black')


" === FOLDING =============================================================== "
" FoldColumn: color of the fold column
"   :set foldcolumn=2
" CursorLineFold: color of the fold column only at the cursor line
"   :set foldcolumn=2 cursorline
" Folded: the single line containing the collapsed code
"   zf, zd

call s:hi('FoldColumn', 'accent', 'black')
call s:hi('CursorLineFold', 'accent', 'black')
call s:hi('Folded', 'black', 'accent')


" === STATUS LINES AND SPLITS =============================================== "
" StatusLine: active window bottom status bar
"   :set laststatus=[0|1|2]
" StatusLineNC: inactive window bottom status bar
"   :set laststatus=[0|1|2], :split
" StatusLineTerm: active terminal window bottom status bar
"   :term
" StatusLineTermNC: inactive terminal window bottom status bar
"   :term
" VertSplit: vertical window divider
"   :vsplit

call s:hi('StatusLine', 'black', 'accent')
call s:hi('StatusLineNC', 'black', 'gray')
call s:hi('StatusLineTerm', 'black', 'accent')
call s:hi('StatusLineTermNC', 'black', 'gray')
call s:hi('VertSplit', 'accent', 'accent')


" === VISUAL MODE =========================================================== "
" Visual: selected text
"   v, SHIFT+v, CONTROL+v
" VisualNOS: appears in GVim on X11 when you select text
"   v, SHIFT+v, CONTROL+v

call s:hi('Visual', 'black', 'accent')
call s:hi('VisualNOS', 'black', 'accent')


" === MENUS ================================================================= "
" WildMenu: command completion choice that's currently selected
"   :set wildmenu, wildoptions=, :color, Tab
" Pmenu: pop-up completion menu
"   CONTROL+n (in Insert mode)
" PmenuSel: selected pop-up menu item
"   CONTROL+N/P in the menu
" PmenuKind: pop-up menu item type
"   CONTROL+N/P in the menu
" PmenuKindSel: selected pop-up menu item type
"   CONTROL+N/P in the menu
" PmenuExtra: pop-up menu item extra text
"   CONTROL+N/P in the menu
" PmenuExtraSel: selected pop-up menu item extra text
"   CONTROL+N/P in the menu
" PmenuSbar: pop-up menu scrollbar track
"   :set pumheight=3
" PmenuThumb: pop-up menu scrollbar indicator
"   :set pumheight=3

call s:hi('WildMenu', 'accent', 'black')
call s:hi('Pmenu', 'black', 'gray')
call s:hi('PmenuSel', 'white', 'gray')
call s:hi('PmenuKind', 'black', 'gray')
call s:hi('PmenuKindSel', 'white', 'gray')
call s:hi('PmenuExtra', 'black', 'gray')
call s:hi('PmenuExtraSel', 'white', 'gray')
call s:hi('PmenuSbar', 'none', 'gray')
call s:hi('PmenuThumb', 'none', 'white')


" === ERRORS AND SPELLING =================================================== "
" Error: syntax errors
"   n/a
" Spellbad: misspelled words
"   :set spell
" SpellCap: capitalization errors
"   'Hi. there'
" SpellRare: rare words
"   n/a
" SpellLocal: regional spellings
"   :set spelllang=en_us

call s:hi('Error', 'red', 'none')
call s:hi('SpellBad', 'red', 'none')
call s:hi('SpellCap', 'red', 'none')
call s:hi('SpellRare', 'red', 'none')
call s:hi('SpellLocal', 'red', 'none')


" === CODE SYNTAX =========================================================== "
" Comment
" Constant
" Statement
" Identifier
" Type
" PreProc
" Special
" Todo
" String
" Character
" Number
" Boolean
" Float
" Function
" Conditional
" Repeat
" Label
" Operator
" Keyword
" Exception
" Include
" Define
" Macro
" PreCondit
" StorageClass
" Structure
" Typedef
" Tag
" SpecialChar
" Delimiter
" SpecialComment
" Title
" Underlined
" Ignore

call s:hi('Comment', 'gray', 'none')
call s:hi('Constant', 'white', 'none')
call s:hi('Statement', 'white', 'none')
call s:hi('Identifier', 'white', 'none')
call s:hi('Type', 'white', 'none')
call s:hi('PreProc', 'white', 'none')
call s:hi('Special', 'white', 'none')
call s:hi('Todo', 'gray', 'none')
call s:hi('String', 'white', 'none')
call s:hi('Character', 'white', 'none')
call s:hi('Number', 'white', 'none')
call s:hi('Boolean', 'white', 'none')
call s:hi('Float', 'white', 'none')
call s:hi('Function', 'white', 'none')
call s:hi('Conditional', 'white', 'none')
call s:hi('Repeat', 'white', 'none')
call s:hi('Label', 'white', 'none')
call s:hi('Operator', 'white', 'none')
call s:hi('Keyword', 'white', 'none')
call s:hi('Exception', 'white', 'none')
call s:hi('Include', 'white', 'none')
call s:hi('Define', 'white', 'none')
call s:hi('Macro', 'white', 'none')
call s:hi('PreCondit', 'white', 'none')
call s:hi('StorageClass', 'white', 'none')
call s:hi('Structure', 'white', 'none')
call s:hi('Typedef', 'white', 'none')
call s:hi('Tag', 'white', 'none')
call s:hi('SpecialChar', 'white', 'none')
call s:hi('Delimiter', 'white', 'none')
call s:hi('SpecialComment', 'white', 'none')
call s:hi('Title', 'white', 'none')
call s:hi('Underlined', 'white', 'none')
call s:hi('Ignore', 'gray', 'none')


" === TABS ================================================================== "
" TabLine: color of inactive tabs
"   :tabnew
" TabLineSel: color of the active tab
"   :tabnew
" TabLineFill: empty tab bar background
"   :tabnew

call s:hi('TabLine', 'black', 'accent')
call s:hi('TabLineSel', 'accent', 'black')
call s:hi('TabLineFill', 'accent', 'accent')


" === GVIM TOOL BAR ========================================================= "
" ToolbarLine: gvim tool bar
"   n/a
" ToolbarButton: gvim tool bar button
"   n/a

call s:hi('ToolbarLine', 'black', 'accent')
call s:hi('ToolbarButton', 'black', 'accent')


" === DIFFS ================================================================= "
" DiffAdd: added lines
"   :diffsplit
" DiffChange: changed lines
"   :diffsplit
" DiffDelete: missing lines
"   :diffsplit
" DiffText: changed text
"   :diffsplit
" Added: added patch lines (+)
"   n/a
" Changed: changed patch lines (!)
"   n/a
" Removed: removed patch lines (-)
"   n/a
" Debug: debug statements
"   n/a

call s:hi('DiffAdd', 'white', 'none')
call s:hi('DiffChange', 'white', 'none')
call s:hi('DiffDelete', 'white', 'none')
call s:hi('DiffText', 'white', 'none')
call s:hi('Added', 'white', 'none')
call s:hi('Changed', 'white', 'none')
call s:hi('Removed', 'white', 'none')
call s:hi('Debug', 'white', 'none')


" === VIM SCRIPT COMMENTS =================================================== "
call s:hi('vimCommentTitle', 'gray', 'none')
call s:hi('vimCommentString', 'gray', 'none')
