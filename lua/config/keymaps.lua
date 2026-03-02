-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Inverts number and symbols
local Nomodes = { "n", "v", "o" }
local symbols = { "&", "é", '"', "'", "(", "-", "è", "_", "ç", "à" }
for i, symbol in ipairs(symbols) do
  local num = tostring(i % 10)
  vim.keymap.set(Nomodes, symbol, num, { desc = "Chiffre " .. num })
end

local shifted_symbols = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0" }
local symbols = { "&", "é", '"', "'", "(", "-", "è", "_", "ç", "à" }
for i, num in ipairs(shifted_symbols) do
  vim.keymap.set({ "n", "v", "o" }, num, symbols[i], { desc = "Symbole " .. symbols[i] })
end

vim.keymap.set("n", "<CR>", "<Cmd>call append(line('.') - 1, repeat([''], v:count1))<CR>")
