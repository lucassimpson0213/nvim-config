 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#0c1a31',
    base01 = '#142b52',
    base02 = '#12274a',
    base03 = '#606670',
    base04 = '#afb1b6',
    base05 = '#f2f2f3',
    base06 = '#f2f2f3',
    base07 = '#f2f2f3',
    base08 = '#fd4663',
    base09 = '#a95ad8',
    base0A = '#6b5ad8',
    base0B = '#6795e4',
    base0C = '#ca96e9',
    base0D = '#93b3ec',
    base0E = '#a196e9',
    base0F = '#c5bef4',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f2f2f3',          bg = '#0c1a31' })
  hi('TelescopeBorder',         { fg = '#606670',             bg = '#0c1a31' })
  hi('TelescopePromptNormal',   { fg = '#f2f2f3',          bg = '#0c1a31' })
  hi('TelescopePromptBorder',   { fg = '#606670',             bg = '#0c1a31' })
  hi('TelescopePromptPrefix',   { fg = '#6795e4',             bg = '#0c1a31' })
  hi('TelescopePromptCounter',  { fg = '#afb1b6',  bg = '#0c1a31' })
  hi('TelescopePromptTitle',    { fg = '#0c1a31',             bg = '#6795e4' })
  hi('TelescopePreviewTitle',   { fg = '#0c1a31',             bg = '#6b5ad8' })
  hi('TelescopeResultsTitle',   { fg = '#0c1a31',             bg = '#a95ad8' })
  hi('TelescopeSelection',      { fg = '#f2f2f3',          bg = '#12274a' })
  hi('TelescopeSelectionCaret', { fg = '#6795e4',             bg = '#12274a' })
  hi('TelescopeMatching',       { fg = '#6795e4',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f2f2f3',          bg = '#0c1a31' })
  hi('MiniPickBorder',         { fg = '#606670',             bg = '#0c1a31' })
  hi('MiniPickPrompt',   { fg = '#f2f2f3',          bg = '#0c1a31' })
  hi('MiniPickPromptPrefix',   { fg = '#6795e4',             bg = '#0c1a31' })
  hi('MiniPickBorderText',    { fg = '#0c1a31',             bg = '#6795e4' })
  hi('MiniPickMatchCurrent',      { fg = '#f2f2f3',          bg = '#12274a' })
  hi('MiniPickPromptCaret', { fg = '#6795e4',             bg = '#12274a' })
  hi('MiniPickMatchRanges',       { fg = '#6795e4',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
