return {
  "dmtrKovalenko/fff.nvim",
  build = function()
    -- Download or build the binary (lazy.nvim will rebuild if needed)
    require("fff.download").download_or_build_binary()
  end,
  opts = {
    base_path = vim.fn.getcwd(),
    prompt = "🪿 ",
    max_threads = 4,
    lazy_sync = true, -- start syncing only when the picker is open
    layout = {
      height = 0.8,
      prompt_position = "bottom", -- or 'top'
      preview_position = "right", -- or 'left', 'right', 'top', 'bottom'
    },
    preview = {
      max_size = 10 * 1024 * 1024, -- 10MB max preview size
      max_lines = 8 * 1024, -- 8kb - fits ~100-200 lines
      binary_file_message = "Binary file (preview not available)",
      imagemagick_info_format_str = "%m: %wx%h, %[colorspace], %q-bit",
      line_numbers = false,
      wrap_lines = false,
      show_file_info = true,
      filetypes = {
        markdown = { wrap_lines = true },
        text = { wrap_lines = true },
      },
    },
    keymaps = {
      close = { "<Esc>", "<C-c>" },
      select = "<CR>",
      select_split = "<C-s>",
      select_vsplit = "<C-v>",
      select_tab = "<C-t>",
      move_up = { "<Up>", "<C-p>" },
      move_down = { "<Down>", "<C-n>" },
      preview_scroll_up = "<C-u>",
      preview_scroll_down = "<C-d>",
      toggle_debug = "<F2>",
    },
    hl = {
      border = "FloatBorder",
      matched = "IncSearch",
      title = "Title",
      prompt = "Question",
      debug = "Comment",
    },
    frecency = {
      enabled = true,
    },
    debug = {
      enabled = true, -- Enable debug mode to help optimize scoring
      show_scores = true, -- Show scoring information
      log_file = vim.fn.stdpath("log") .. "/fff.log",
    },
  },
  -- No need to lazy-load, FFF initializes itself lazily
  lazy = false,
  keys = {
    {
      "<leader>ff",
      function()
        require("fff").find_files()
      end,
      desc = "Find Files (FFF)",
    },
    {
      "<leader>fF",
      function()
        require("fff").find_in_git_root()
      end,
      desc = "Find Files in Git Root (FFF)",
    },
    {
      "<leader>fg",
      function()
        require("fff").find_in_git_root()
      end,
      desc = "Find Files in Git Root (FFF)",
    },
    {
      "<leader><space>",
      function()
        require("fff").find_files()
      end,
      desc = "Find Files (FFF)",
    },
    -- Additional utility commands
    {
      "<leader>fr",
      "<cmd>FFFScan<cr>",
      desc = "Rescan Files (FFF)",
    },
    {
      "<leader>fR",
      "<cmd>FFFRefreshGit<cr>",
      desc = "Refresh Git Status (FFF)",
    },
  },
}
