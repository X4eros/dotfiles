 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#111317',
    base01 = '#1e2024',
    base02 = '#282a2e',
    base03 = '#8d919b',
    base04 = '#c3c6d2',
    base05 = '#e2e2e8',
    base06 = '#e2e2e8',
    base07 = '#e2e2e8',
    base08 = '#ffb4ab',
    base09 = '#f3b0f5',
    base0A = '#b9c7e5',
    base0B = '#aac7ff',
    base0C = '#f3b0f5',
    base0D = '#aac7ff',
    base0E = '#b9c7e5',
    base0F = '#d6e3ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e2e2e8',          bg = '#111317' })
  hi('TelescopeBorder',         { fg = '#8d919b',             bg = '#111317' })
  hi('TelescopePromptNormal',   { fg = '#e2e2e8',          bg = '#111317' })
  hi('TelescopePromptBorder',   { fg = '#8d919b',             bg = '#111317' })
  hi('TelescopePromptPrefix',   { fg = '#aac7ff',             bg = '#111317' })
  hi('TelescopePromptCounter',  { fg = '#c3c6d2',  bg = '#111317' })
  hi('TelescopePromptTitle',    { fg = '#111317',             bg = '#aac7ff' })
  hi('TelescopePreviewTitle',   { fg = '#111317',             bg = '#b9c7e5' })
  hi('TelescopeResultsTitle',   { fg = '#111317',             bg = '#f3b0f5' })
  hi('TelescopeSelection',      { fg = '#e2e2e8',          bg = '#282a2e' })
  hi('TelescopeSelectionCaret', { fg = '#aac7ff',             bg = '#282a2e' })
  hi('TelescopeMatching',       { fg = '#aac7ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e2e2e8',          bg = '#111317' })
  hi('MiniPickBorder',         { fg = '#8d919b',             bg = '#111317' })
  hi('MiniPickPrompt',   { fg = '#e2e2e8',          bg = '#111317' })
  hi('MiniPickPromptPrefix',   { fg = '#aac7ff',             bg = '#111317' })
  hi('MiniPickBorderText',    { fg = '#111317',             bg = '#aac7ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e2e2e8',          bg = '#282a2e' })
  hi('MiniPickPromptCaret', { fg = '#aac7ff',             bg = '#282a2e' })
  hi('MiniPickMatchRanges',       { fg = '#aac7ff',             bold = true })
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
