-- Print the which-key entries of the Neovim configuration, one per line:
-- group, key and description, separated by tabs. Nothing else is loaded.
--
-- nvim -l nvim-keys.lua FOLDER

local groups, keys = {}, {}
package.loaded["which-key"] = {
  setup = function() end,
  add = function(spec)
    for _, entry in ipairs(type(spec[1]) == "table" and spec or { spec }) do
      if entry.group then
        groups[entry[1]] = entry.group
      elseif entry.mode ~= "x" then
        table.insert(keys, entry)
      end
    end
  end,
}
dofile(arg[1] .. "/lua/eevos/plugins/whichkey.lua")

local lines = {}
for _, entry in ipairs(keys) do
  local rest = entry[1]:gsub("^<leader>", "")
  local group = groups["<leader>" .. rest:sub(1, 1)]
  if #rest == 1 then
    group = nil
  end
  table.insert(lines, table.concat({ group or "", "Space " .. rest:gsub("(.)", "%1 "):sub(1, -2), entry.desc }, "\t"))
end
table.sort(lines, function(a, b)
  return a:lower() .. a < b:lower() .. b
end)
io.stdout:write(table.concat(lines, "\n"), "\n")
