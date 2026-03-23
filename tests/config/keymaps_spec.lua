local function find_keymap(mode, lhs)
  for _, map in ipairs(vim.api.nvim_get_keymap(mode)) do
    if map.lhs == lhs then
      return map
    end
  end
end

local function map_rhs(mode, lhs)
  local rhs = vim.fn.maparg(lhs, mode, false, true).rhs
  if rhs == "" then
    return nil
  end
  return rhs
end

local function find_keymap_by_desc(mode, desc)
  for _, map in ipairs(vim.api.nvim_get_keymap(mode)) do
    if map.desc == desc then
      return map
    end
  end
end

describe("core keymaps", function()
  it("sets comma as the leader", function()
    assert.are.equal(",", vim.g.mapleader)
    assert.are.equal(",", vim.g.maplocalleader)
  end)

  it("maps the expected navigation and editing shortcuts", function()
    assert.are.equal("<C-w>h", map_rhs("n", "<C-h>"))
    assert.are.equal("<C-w>j", map_rhs("n", "<C-j>"))
    assert.are.equal("<C-w>k", map_rhs("n", "<C-k>"))
    assert.are.equal("<C-w>l", map_rhs("n", "<C-l>"))
    assert.are.equal("<Esc>", map_rhs("i", "jj"))
    assert.are.equal('"_dP', map_rhs("x", "p"))
    assert.are.equal("%!sudo tee > /dev/null %", map_rhs("c", "w!!"))
  end)

  it("registers the core leader actions", function()
    assert.is_not_nil(find_keymap_by_desc("n", "Strip trailing whitespace"))
    assert.is_not_nil(find_keymap_by_desc("n", "Reload Neovim config"))
  end)
end)
