vim.cmd([[
  syntax clear plantumlActivityThing
  syntax region plantumlActivityThing start=/(/ end=/)/ oneline contains=plantumlString
  syntax match plantumlC4Macro /\<\h\w*\ze(/
  highlight default link plantumlC4Macro Function
  syntax match plantumlTitleText /\%(^\s*title\s\+\)\@<=.*$/ contains=NONE
  highlight default link plantumlTitleText Title
]])
