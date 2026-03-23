describe("nvim-tree integration", function()
  local plugins = require("plugins.filetree")
  local tree = plugins[1]

  it("declares the expected tree toggles", function()
    local mapped = {}
    for _, key in ipairs(tree.keys or {}) do
      mapped[key[1]] = key[2]
    end

    assert.are.equal("<cmd>NvimTreeToggle<cr>", mapped["<leader>d"])
    assert.are.equal("<cmd>NvimTreeFindFile<cr>", mapped["<leader>f"])
  end)

  it("pins the nvim-tree dependency set", function()
    assert.are.equal("nvim-tree/nvim-tree.lua", tree[1])
    assert.are.equal("f37ebac81164e1445c499cdd6de86e6d8e5d57e4", tree.commit)
    assert.are.equal("nvim-tree/nvim-web-devicons", tree.dependencies[1][1])
  end)
end)
