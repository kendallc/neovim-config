describe("whitespace.strip_trailing", function()
  it("removes trailing spaces without changing the visible content", function()
    local buf = vim.api.nvim_create_buf(true, true)
    vim.api.nvim_set_current_buf(buf)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "hello   ", "world\t\t", "clean" })
    vim.api.nvim_win_set_cursor(0, { 2, 3 })

    require("util.whitespace").strip_trailing()

    assert.are.same({ "hello", "world", "clean" }, vim.api.nvim_buf_get_lines(buf, 0, -1, false))
    assert.are.same({ 2, 3 }, vim.api.nvim_win_get_cursor(0))
  end)

  it("leaves already clean text unchanged", function()
    local buf = vim.api.nvim_create_buf(true, true)
    vim.api.nvim_set_current_buf(buf)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "hello", "world" })

    require("util.whitespace").strip_trailing()

    assert.are.same({ "hello", "world" }, vim.api.nvim_buf_get_lines(buf, 0, -1, false))
  end)
end)
