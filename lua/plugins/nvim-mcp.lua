return {
  -- nvim-mcp (Rust MCP server + companion Lua plugin). The build installs
  -- the server binary from this same checkout so the plugin and server
  -- stay in sync; the socket naming scheme must match on both sides.
  'linw1995/nvim-mcp',
  lazy = false,
  build = 'cargo install --path .',
  config = function()
    -- Git spawns throwaway Neovim instances to edit commit, merge and
    -- rebase messages. Skip setup so exactly one socket exists per repo.
    local transient = false
    for _, arg in ipairs(vim.fn.argv()) do
      if
        arg:match('COMMIT_EDITMSG$')
        or arg:match('MERGE_MSG$')
        or arg:match('git%-rebase%-todo$')
        or arg:match('TAG_EDITMSG$')
      then
        transient = true
      end
    end

    if not transient then
      require('nvim-mcp').setup({})
    end
  end,
}
