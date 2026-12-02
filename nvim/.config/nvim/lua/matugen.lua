 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#101419',
    base01 = '#1c2026',
    base02 = '#272a30',
    base03 = '#8b919e',
    base04 = '#c0c7d4',
    base05 = '#e0e2ea',
    base06 = '#e0e2ea',
    base07 = '#e0e2ea',
    base08 = '#ffb4ab',
    base09 = '#f0b0ff',
    base0A = '#adc8f2',
    base0B = '#a4c8ff',
    base0C = '#f0b0ff',
    base0D = '#a4c8ff',
    base0E = '#adc8f2',
    base0F = '#d4e3ff',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#e0e2ea',          bg = '#101419' })
  hi('TelescopeBorder',         { fg = '#8b919e',             bg = '#101419' })
  hi('TelescopePromptNormal',   { fg = '#e0e2ea',          bg = '#101419' })
  hi('TelescopePromptBorder',   { fg = '#8b919e',             bg = '#101419' })
  hi('TelescopePromptPrefix',   { fg = '#a4c8ff',             bg = '#101419' })
  hi('TelescopePromptCounter',  { fg = '#c0c7d4',  bg = '#101419' })
  hi('TelescopePromptTitle',    { fg = '#101419',             bg = '#a4c8ff' })
  hi('TelescopePreviewTitle',   { fg = '#101419',             bg = '#adc8f2' })
  hi('TelescopeResultsTitle',   { fg = '#101419',             bg = '#f0b0ff' })
  hi('TelescopeSelection',      { fg = '#e0e2ea',          bg = '#272a30' })
  hi('TelescopeSelectionCaret', { fg = '#a4c8ff',             bg = '#272a30' })
  hi('TelescopeMatching',       { fg = '#a4c8ff',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#e0e2ea',          bg = '#101419' })
  hi('MiniPickBorder',         { fg = '#8b919e',             bg = '#101419' })
  hi('MiniPickPrompt',   { fg = '#e0e2ea',          bg = '#101419' })
  hi('MiniPickPromptPrefix',   { fg = '#a4c8ff',             bg = '#101419' })
  hi('MiniPickBorderText',    { fg = '#101419',             bg = '#a4c8ff' })
  hi('MiniPickMatchCurrent',      { fg = '#e0e2ea',          bg = '#272a30' })
  hi('MiniPickPromptCaret', { fg = '#a4c8ff',             bg = '#272a30' })
  hi('MiniPickMatchRanges',       { fg = '#a4c8ff',             bold = true })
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
