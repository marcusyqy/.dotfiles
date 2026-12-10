-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end


vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- vim.cmd([[
-- syntax on
-- " filetype off "required
-- syntax enable
-- ]])
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")

-- language
vim.g.python_recommended_style = 0
vim.g.lsp_cxx_hl_use_text_props = 1

-- OPTIONS
-- Having longer updatetime (default is 4000 ms = 4 s) leads to noticeable delays and poor user experience.
vim.opt.updatetime = 50
-- vim.opt.guicursor = ""
-- vim.opt.guicursor='n:blinkon1,i-'

vim.opt.guicursor='n-v-c:block,i-ci-ve:ver25,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175'

-- set nocompatible "be iMproved
vim.opt.hidden = true
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.wrap = true
vim.opt.hlsearch = true
vim.opt.ruler = true

-- for windows
-- vim.cmd([[set shellslash]])

vim.opt.errorbells = true

-- we should put 4 for work.
if(os.getenv("motional") ~= nil) then
  print("motional mode")
  vim.opt.tabstop = 4
  vim.opt.softtabstop = 4
  vim.opt.shiftwidth = 4
else -- preference
  vim.opt.tabstop = 2
  vim.opt.softtabstop = 2
  vim.opt.shiftwidth = 2
end

vim.opt.expandtab = true

vim.opt.autoindent = true
vim.opt.smartindent = true
-- vim.opt.splitkeep = "cursor"
vim.opt.splitright = true
vim.opt.splitbelow = true

--vim.opt.laststatus = 2
vim.opt.showmode = true

vim.opt.cursorline=true
vim.opt.cursorlineopt="both" -- "number"

-- display chars for tabs and trailing spaces
-- vim.opt.listchars="eol:¬,tab:>·,trail:~,extends:>,precedes:<,space:·"
-- vim.opt.list = false
vim.opt.ignorecase = true
vim.opt.smartcase = true
-- vim.opt.noswapfile = true
-- vim.opt.nobackup = true
vim.opt.swapfile = false
vim.opt.backup = false

vim.opt.undodir = vim.fn.expand('~/.vim/undodir/')
vim.opt.wildmode="list:longest,full"
vim.opt.wildignore:append(".git")
vim.opt.wildignorecase = true

vim.opt.undofile = true
vim.opt.incsearch = true
vim.opt.inccommand = "split" -- for :substitute - i love it

-- Some servers have issues with backup files, see #649.
vim.g.nowritebackup = true

-- should i remove this to get better mappings of H and L ?
vim.opt.scrolloff = 0 -- 8 -- test this out.
vim.opt.signcolumn = "no" -- change to "yes" to get something weird. and "auto" is really wonky
vim.opt.isfname:append("@-@")

-- Give more space for displaying messages.
vim.opt.cmdheight = 1

-- Don't pass messages to |ins-completion-menu|.
vim.opt.shortmess:append("c")
vim.opt.colorcolumn = "" -- "120"

vim.o.background = "light"
vim.opt.mouse= "a"

vim.opt.cinoptions="l1"
vim.opt.termguicolors=true
-- vim.opt.termguicolors = os.getenv("SSH_TTY") == nil
-- vim.cmd.colorscheme("vellum")
vim.cmd.colorscheme("coolbeans")

-- vim.opt.showbreak='↪'
vim.opt.list = true
vim.opt.listchars='tab:→ ,nbsp:␣,trail:•' -- ,eol:↲,extends:⟩,precedes:⟨'

vim.opt.winblend = 0
vim.opt.wildoptions = "pum"
vim.opt.pumblend = 5

vim.opt.completeopt = { "menu", "menuone", "noselect" }

local signs = { Error = " ", Warn = " ", Hint = " ", Info = " " }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end

local function snacks_grep_visual_selection()
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "x", false)

  vim.schedule(function()
    local start_pos = vim.fn.getpos("'<")
    local end_pos = vim.fn.getpos("'>")
    local start_row, start_col = start_pos[2], start_pos[3]
    local end_row, end_col = end_pos[2], end_pos[3]

    if start_row > end_row or (start_row == end_row and start_col > end_col) then
      start_row, end_row = end_row, start_row
      start_col, end_col = end_col, start_col
    end

    local lines = vim.api.nvim_buf_get_lines(0, start_row - 1, end_row, false)
    if #lines == 0 then
      return
    end

    lines[#lines] = lines[#lines]:sub(1, end_col)
    lines[1] = lines[1]:sub(start_col)

    local selection = vim.trim(table.concat(lines, " "))
    if selection ~= "" then
      Snacks.picker.grep({ search = selection, regex = false })
    end
  end)
end

-- Open picker.select to search for a directory to search in

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    {
      "sainnhe/everforest",
      priority = 1000,
      lazy = false,
      config = function()
        vim.g.everforest_background = "medium"
        vim.g.everforest_transparent_background = false
        vim.g.everforest_ui_contrast = "high"

        vim.g.everforest_dim_inactive_windows = false
        vim.g.everforest_visual = 'grey background' -- 'reverse'
        vim.g.everforest_cursor = "auto"
        vim.g.everforest_better_performance = true
      end,
    },
    {
      "sainnhe/gruvbox-material",
      priority = 1000,
      lazy = false,
      config = function()
        vim.g.gruvbox_material_background = "hard"
        vim.g.gruvbox_material_transparent_background = false
        vim.g.gruvbox_material_ui_contrast = "high"
        vim.g.gruvbox_material_enable_italic = false
        vim.g.gruvbox_material_dim_inactive_windows = false
        vim.g.gruvbox_material_statusline_style= "original"
        vim.g.gruvbox_material_float_style= "blend"
        vim.g.gruvbox_material_foreground = "original"
        vim.g.gruvbox_material_visual = 'grey background' -- 'reverse'
        vim.g.gruvbox_material_cursor = "auto"
        vim.g.gruvbox_material_better_performance = true
      end,
    },
    {
      "projekt0n/github-nvim-theme",
      name = 'github-theme',
      lazy = false, -- make sure we load this during startup if it is your main colorscheme
      priority = 1000, -- make sure to load this before all the other start plugins
      config = function()
        require('github-theme').setup({
          options = {
            -- Compiled file's destination location
            compile_path = vim.fn.stdpath('cache') .. '/github-theme',
            compile_file_suffix = '_compiled', -- Compiled file suffix
            hide_end_of_buffer = true, -- Hide the '~' character at the end of the buffer for a cleaner look
            hide_nc_statusline = true, -- Override the underline style for non-active statuslines
            transparent = false,       -- Disable setting bg (make neovim's background transparent)
            terminal_colors = true,    -- Set terminal colors (vim.g.terminal_color_*) used in `:terminal`
            dim_inactive = false,      -- Non focused panes set to alternative background
            module_default = true,     -- Default enable value for modules
            styles = {                 -- Style to be applied to different syntax groups
              comments = 'ITALIC',       -- Value is any valid attr-list value `:help attr-list`
              functions = 'NONE',
              keywords = 'NONE',
              variables = 'NONE',
              conditionals = 'NONE',
              constants = 'NONE',
              numbers = 'NONE',
              operators = 'NONE',
              strings = 'NONE',
              types = 'NONE',
            },
            inverse = {                -- Inverse highlight for different types
              match_paren = false,
              visual = false,
              search = false,
            },
            darken = {                 -- Darken floating windows and sidebar-like windows
              floats = true,
              sidebars = {
                enable = true,
                list = {},             -- Apply dark background to specific windows
              },
            },
            modules = {},              -- List of various plugins and additional options
          },
          palettes = {},
          specs = {},
          groups = {},
        })
      end
    },
    {
      "scottmckendry/cyberdream.nvim",
      lazy = false,
      priority = 1000,
      config = function()
        require("cyberdream").setup({
          -- Set light or dark variant
          variant = "auto", -- use "light" for the light variant. Also accepts "auto" to set dark or light colors based on the current value of `vim.o.background`

          -- Enable transparent background
          transparent = false,

          -- Reduce the overall saturation of colours for a more muted look
          saturation = 1, -- accepts a value between 0 and 1. 0 will be fully desaturated (greyscale) and 1 will be the full color (default)

          -- Enable italics comments
          italic_comments = false,

          -- Replace all fillchars with ' ' for the ultimate clean look
          hide_fillchars = false,

          -- Apply a modern borderless look to pickers like Telescope, Snacks Picker & Fzf-Lua
          borderless_pickers = false,

          -- Set terminal colors used in `:terminal`
          terminal_colors = true,

          -- Improve start up time by caching highlights. Generate cache with :CyberdreamBuildCache and clear with :CyberdreamClearCache
          cache = false,

          -- Override highlight groups with your own colour values
          -- highlights = {
          --   -- Highlight groups to override, adding new groups is also possible
          --   -- See `:h highlight-groups` for a list of highlight groups or run `:hi` to see all groups and their current values
          --
          --   -- Example:
          --   -- Comment = { fg = "#696969", bg = "NONE", italic = true },
          --
          --   -- More examples can be found in `lua/cyberdream/extensions/*.lua`
          -- },

          -- Override a highlight group entirely using the built-in colour palette
          -- overrides = function(colors) -- NOTE: This function nullifies the `highlights` option
          --   -- Example:
          --   return {
          --     -- Comment = { fg = colors.green, bg = "NONE", italic = true },
          --     -- ["@property"] = { fg = colors.magenta, bold = true },
          --   }
          -- end,

          -- Override colors
          -- colors = {
          --   -- For a list of colors see `lua/cyberdream/colours.lua`
          --
          --   -- Override colors for both light and dark variants
          --   bg = "#000000",
          --   green = "#00ff00",
          --
          --   -- If you want to override colors for light or dark variants only, use the following format:
          --   dark = {
          --     magenta = "#ff00ff",
          --     fg = "#eeeeee",
          --   },
          --   light = {
          --     red = "#ff5c57",
          --     cyan = "#5ef1ff",
          --   },
          -- },

          -- Disable or enable colorscheme extensions
          extensions = {
            telescope = true,
            notify = true,
            mini = true,
            snacks = true,
          },

          -- Alternatively, you can use 'default' to set all extensions at once
          -- cache = true, -- Use cache for fastest loads
          -- extensions = {
          --     default = false, -- Disable all by default
          --     base = true, -- Enable all built-in hl groups (you probably want this)
          --
          --     -- Now enable only what you want to use
          --     telescope = true,
          --     cmp = true,
          --     gitsigns = true,
          -- },
        })
      end
    },
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {
        style = "night", -- The theme comes in three styles, `storm`, a darker variant `night` and `day`
        light_style = "day", -- The theme is used when the background is set to light
        transparent = false, -- Enable this to disable setting the background color
        terminal_colors = true, -- Configure the colors used when opening a `:terminal` in Neovim
        styles = {
          -- Style to be applied to different syntax groups
          -- Value is any valid attr-list value for `:help nvim_set_hl`
          comments = { italic = true },
          keywords = { italic = false },
          functions = {},
          variables = {},
          -- Background styles. Can be "dark", "transparent" or "normal"
          sidebars = "dark", -- style for sidebars, see below
          floats = "dark", -- style for floating windows
        },
        day_brightness = 0.3, -- Adjusts the brightness of the colors of the **Day** style. Number between 0 and 1, from dull to vibrant colors
        dim_inactive = false, -- dims inactive windows
        lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold

        --- You can override specific color groups to use other groups or a hex color
        --- function will be called with a ColorScheme table
        ---@param colors ColorScheme
        on_colors = function(colors) end,

        --- You can override specific highlights to use other groups or a hex color
        --- function will be called with a Highlights and ColorScheme table
        ---@param highlights tokyonight.Highlights
        ---@param colors ColorScheme
        on_highlights = function(highlights, colors)
          -- highlights.SnacksPickerBorder = { bg = colors.bg_dark, fg = colors.bg_dark }
          highlights.WinSeparator = { fg = colors.orange }
        end,

        cache = true, -- When set to true, the theme will be cached for better performance

        ---@type table<string, boolean|{enabled:boolean}>
        plugins = {
          -- enable all plugins when not using lazy.nvim
          -- set to false to manually enable/disable plugins
          all = package.loaded.lazy == nil,
          -- uses your plugin manager to automatically enable needed plugins
          -- currently only lazy.nvim is supported
          auto = true,
          -- add any plugins here that you want to enable
          -- for all possible plugins, see:
          --   * https://github.com/folke/tokyonight.nvim/tree/main/lua/tokyonight/groups
          -- telescope = true,
        },
      },
    },
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      ---@type snacks.Config
      opts = {
        bigfile = { enabled = true },
        dashboard = { enabled = false },
        explorer = { enabled = false },
        image = { enabled = false },
        indent = { enabled = false, animate = { enabled = false } },
        input = { enabled = false },
        notifier = {
          enabled = false,
          timeout = 3000,
        },
        picker = {
          enabled = true,
          prompt = "   ",
          win = {
            -- input window
            input = {
              keys = {
                -- to close the picker on ESC instead of going to normal mode,
                -- add the following keymap to your config
                -- ["<Esc>"] = { "close", mode = { "n", "i" } },
                ["/"] = "toggle_focus",
                ["<C-Down>"] = { "history_forward", mode = { "i", "n" } },
                ["<C-Up>"] = { "history_back", mode = { "i", "n" } },
                ["<C-c>"] = { "cancel", mode = "i" },
                ["<C-w>"] = { "<c-s-w>", mode = { "i" }, expr = true, desc = "delete word" },
                ["<C-u>"] = { "<c-s-u>", mode = { "i" }, expr = true, desc = "delete line" },
                ["<C-d>"] = { "<del>", mode = { "i" }, expr = true, desc = "delete backwards" },
                ["<CR>"] = { "confirm", mode = { "n", "i" } },
                -- ["<Down>"] = { "list_down", mode = { "i", "n" } },
                ["<Esc>"] = "cancel",
                ["<C-a>"]= { "<Home>", mode = "i", expr = true },
                ["<C-e>"]= { "<End>", mode = "i", expr = true },
                ["<S-CR>"] = { { "pick_win", "jump" }, mode = { "n", "i" } },
                ["<S-Tab>"] = { "select_and_prev", mode = { "i", "n" } },
                ["<Tab>"] = { "select_and_next", mode = { "i", "n" } },
                -- ["<Up>"] = { "list_up", mode = { "i", "n" } },
                ["<a-d>"] = { "inspect", mode = { "n", "i" } },
                ["<a-f>"] = { "toggle_follow", mode = { "i", "n" } },
                ["<a-h>"] = { "toggle_hidden", mode = { "i", "n" } },
                ["<a-i>"] = { "toggle_ignored", mode = { "i", "n" } },
                ["<a-r>"] = { "toggle_regex", mode = { "i", "n" } },
                ["<a-m>"] = { "toggle_maximize", mode = { "i", "n" } },
                ["<a-p>"] = { "toggle_preview", mode = { "i", "n" } },
                ["<a-w>"] = { "cycle_win", mode = { "i", "n" } },
                ["<c-b>"] = { "preview_scroll_up", mode = { "i", "n" } },
                ["<c-f>"] = { "preview_scroll_down", mode = { "i", "n" } },
                ["<c-g>"] = { "toggle_live", mode = { "i", "n" } },
                ["<c-j>"] = { "list_down", mode = { "i", "n" } },
                ["<c-k>"] = { "list_up", mode = { "i", "n" } },
                ["<c-n>"] = { "list_down", mode = { "i", "n" } },
                ["<c-p>"] = { "list_up", mode = { "i", "n" } },
                ["<c-q>"] = { "qflist", mode = { "i", "n" } },
                ["<c-s>"] = { "edit_split", mode = { "i", "n" } },
                ["<c-t>"] = { "tab", mode = { "n", "i" } },
                ["<c-v>"] = { "edit_vsplit", mode = { "i", "n" } },
                ["<c-r>#"] = { "insert_alt", mode = "i" },
                ["<c-r>%"] = { "insert_filename", mode = "i" },
                ["<c-r><c-a>"] = { "insert_cWORD", mode = "i" },
                ["<c-r><c-f>"] = { "insert_file", mode = "i" },
                ["<c-r><c-l>"] = { "insert_line", mode = "i" },
                ["<c-r><c-p>"] = { "insert_file_full", mode = "i" },
                ["<c-r><c-w>"] = { "insert_cword", mode = "i" },
                ["<c-w>H"] = "layout_left",
                ["<c-w>J"] = "layout_bottom",
                ["<c-w>K"] = "layout_top",
                ["<c-w>L"] = "layout_right",
                ["?"] = "toggle_help_input",
                ["G"] = "list_bottom",
                ["gg"] = "list_top",
                ["j"] = "list_down",
                ["k"] = "list_up",
                ["q"] = "close",
              },
              b = {
                minipairs_disable = true,
              },
            }
          }
        },
        quickfile = { enabled = true },
        scope = { enabled = true },
        scroll = { enabled = false },
        statuscolumn = { enabled = true },
        words = { enabled = false },
        styles = {
          notification = {
            -- wo = { wrap = true } -- Wrap notifications
          }
        }
      },
      keys = {
        -- Top Pickers & Explorer
        -- { "<leader>fof", function() Snacks.picker.smart() end, desc = "Smart Find Files" },
        { "<leader>,", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<c-b>", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep" },
        { "<c-f>", function() Snacks.picker.grep() end, desc = "Grep" },
        { "<c-f>", snacks_grep_visual_selection, desc = "Grep visual selection", mode = "x" },
        { "<leader>:", function() Snacks.picker.command_history() end, desc = "Command History" },
        { "<leader>ff", function() Snacks.picker.files() end, desc = "Find files" },
        -- { "<leader>n", function() Snacks.picker.notifications() end, desc = "Notification History" },
        -- { "<leader>e", function() Snacks.explorer() end, desc = "File Explorer" },
        -- find
        -- { "<leader>fb", function() Snacks.picker.buffers() end, desc = "Buffers" },
        { "<c-p>", function() Snacks.picker.files() end, desc = "Find Git Files" },
        -- { "<leader>fp", function() Snacks.picker.projects() end, desc = "Projects" },
        -- { "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent" },
        -- git
        { "<leader>gb", function() Snacks.picker.git_branches() end, desc = "Git Branches" },
        { "<leader>gl", function() Snacks.picker.git_log() end, desc = "Git Log" },
        { "<leader>gL", function() Snacks.picker.git_log_line() end, desc = "Git Log Line" },
        { "<leader>gs", function() Snacks.picker.git_status() end, desc = "Git Status" },
        { "<leader>gS", function() Snacks.picker.git_stash() end, desc = "Git Stash" },
        { "<leader>gd", function() Snacks.picker.git_diff() end, desc = "Git Diff (Hunks)" },
        { "<leader>gf", function() Snacks.picker.git_log_file() end, desc = "Git Log File" },
        -- Grep
        { "<leader>/", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
        { "<leader>fb", function() Snacks.picker.grep_buffers() end, desc = "Grep Open Buffers" },
        { "<leader>sg", function() Snacks.picker.grep() end, desc = "Grep" },
        -- { "<leader>sw", function() Snacks.picker.grep_word() end, desc = "Visual selection or word", mode = { "n", "x" } },
        -- search
        -- { '<leader>s"', function() Snacks.picker.registers() end, desc = "Registers" },
        { '<leader>s/', function() Snacks.picker.search_history() end, desc = "Search History" },
        -- { "<leader>sa", function() Snacks.picker.autocmds() end, desc = "Autocmds" },
        -- { "<leader>sb", function() Snacks.picker.lines() end, desc = "Buffer Lines" },
        -- { "<leader>s:", function() Snacks.picker.command_history() end, desc = "Command History" },
        -- { "<leader>sC", function() Snacks.picker.commands() end, desc = "Commands" },
        { "<leader>sd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
        { "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, desc = "Buffer Diagnostics" },
        -- { "<leader>si", function() Snacks.picker.icons() end, desc = "Icons" },
        -- { "<leader>sj", function() Snacks.picker.jumps() end, desc = "Jumps" },
        -- { "<leader>sk", function() Snacks.picker.keymaps() end, desc = "Keymaps" },
        -- { "<leader>sl", function() Snacks.picker.loclist() end, desc = "Location List" },
        -- { "<leader>sm", function() Snacks.picker.marks() end, desc = "Marks" },
        -- { "<leader>sM", function() Snacks.picker.man() end, desc = "Man Pages" },
        -- { "<leader>sp", function() Snacks.picker.lazy() end, desc = "Search for Plugin Spec" },
        -- { "<leader>sq", function() Snacks.picker.qflist() end, desc = "Quickfix List" },
        -- { "<leader>sR", function() Snacks.picker.resume() end, desc = "Resume" },
        -- { "<leader>su", function() Snacks.picker.undo() end, desc = "Undo History" },
        -- { "<leader>uC", function() Snacks.picker.colorschemes() end, desc = "Colorschemes" },
        -- LSP
        { "gd", function() Snacks.picker.lsp_definitions() end, desc = "Goto Definition" },
        { "gD", function() Snacks.picker.lsp_declarations() end, desc = "Goto Declaration" },
        { "gr", function() Snacks.picker.lsp_references() end, nowait = true, desc = "References" },
        { "gI", function() Snacks.picker.lsp_implementations() end, desc = "Goto Implementation" },
        { "gy", function() Snacks.picker.lsp_type_definitions() end, desc = "Goto T[y]pe Definition" },
        -- { "gai", function() Snacks.picker.lsp_incoming_calls() end, desc = "C[a]lls Incoming" },
        -- { "gao", function() Snacks.picker.lsp_outgoing_calls() end, desc = "C[a]lls Outgoing" },
        { "<leader>ss", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
        { "<leader>ds", function() Snacks.picker.lsp_workspace_symbols() end, desc = "LSP Workspace Symbols" },
        -- Other
        { "<leader>.",  function() Snacks.scratch() end, desc = "Toggle Scratch Buffer" },
        { "<leader>S",  function() Snacks.scratch.select() end, desc = "Select Scratch Buffer" },
        -- { "<leader>n",  function() Snacks.notifier.show_history() end, desc = "Notification History" },
        -- { "<leader>bd", function() Snacks.bufdelete() end, desc = "Delete Buffer" },
        -- { "<leader>cR", function() Snacks.rename.rename_file() end, desc = "Rename File" },
        -- { "<leader>gB", function() Snacks.gitbrowse() end, desc = "Git Browse", mode = { "n", "v" } },
        -- { "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss All Notifications" },
        -- { "]]",         function() Snacks.words.jump(vim.v.count1) end, desc = "Next Reference", mode = { "n", "t" } },
        -- { "[[",         function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev Reference", mode = { "n", "t" } },
      },
      init = function()
        vim.api.nvim_create_autocmd("User", {
          pattern = "VeryLazy",
          callback = function()
            -- Setup some globals for debugging (lazy-loaded)
            _G.dd = function(...)
              Snacks.debug.inspect(...)
            end
            _G.bt = function()
              Snacks.debug.backtrace()
            end

            -- Override print to use snacks for `:=` command
            if vim.fn.has("nvim-0.11") == 1 then
              vim._print = function(_, ...)
                dd(...)
              end
            else
              vim.print = _G.dd
            end

            -- Create some toggle mappings
            -- Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
            -- Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
            -- Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
            -- Snacks.toggle.diagnostics():map("<leader>ud")
            -- Snacks.toggle.line_number():map("<leader>ul")
            -- Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
            -- Snacks.toggle.treesitter():map("<leader>uT")
            Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
            -- Snacks.toggle.inlay_hints():map("<leader>uh")
            -- Snacks.toggle.indent():map("<leader>ug")
            -- Snacks.toggle.dim():map("<leader>uD")
          end,
        })
      end,
    },
    {
      'nvim-mini/mini.align',
      version = false,
      opts = {
        mappings = {
          start = 'ga',
          start_with_preview = 'gA',
        },
      },
    },
    {
      "nvim-treesitter/nvim-treesitter",
      build = ":TSUpdate",
      branch = "main",
      lazy = false,
      init = function()
        vim.api.nvim_create_autocmd('FileType', {
          callback = function()
            -- Enable treesitter highlighting and disable regex syntax
            pcall(vim.treesitter.start)
            -- Enable treesitter-based indentation
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end,
        })

        local ensureInstalled = { "c", "cpp", "lua" }
        local alreadyInstalled = require('nvim-treesitter.config').get_installed()
        local parsersToInstall = vim.iter(ensureInstalled)
          :filter(function(parser)
            return not vim.tbl_contains(alreadyInstalled, parser)
          end)
          :totable()
        require('nvim-treesitter').install(parsersToInstall)
      end,
    },
    -- {
    --   'nvim-java/nvim-java',
    --   config = function()
    --     require('java').setup()
    --     vim.lsp.enable('jdtls')
    --   end,
    -- },
    {
      "stevearc/oil.nvim", opts = {
        -- Oil will take over directory buffers (e.g. `vim .` or `:e src/`)
        -- Set to false if you still want to use netrw.
        default_file_explorer = true,
        -- Id is automatically added at the beginning, and name at the end
        -- See :help oil-columns
        columns = {
          "icon",
          -- "permissions",
          -- "size",
          -- "mtime",
        },
        -- Buffer-local options to use for oil buffers
        buf_options = {
          buflisted = false,
          bufhidden = "hide",
        },
        -- Window-local options to use for oil buffers
        win_options = {
          wrap = false,
          signcolumn = "no",
          cursorcolumn = false,
          foldcolumn = "0",
          spell = false,
          list = false,
          conceallevel = 3,
          concealcursor = "nvic",
        },
        -- Send deleted files to the trash instead of permanently deleting them (:help oil-trash)
        delete_to_trash = false,
        -- Skip the confirmation popup for simple operations (:help oil.skip_confirm_for_simple_edits)
        skip_confirm_for_simple_edits = false,
        -- Selecting a new/moved/renamed file or directory will prompt you to save changes first
        -- (:help prompt_save_on_select_new_entry)
        prompt_save_on_select_new_entry = true,
        -- Oil will automatically delete hidden buffers after this delay
        -- You can set the delay to false to disable cleanup entirely
        -- Note that the cleanup process only starts when none of the oil buffers are currently displayed
        cleanup_delay_ms = 2000,
        lsp_file_methods = {
          -- Time to wait for LSP file operations to complete before skipping
          timeout_ms = 1000,
          -- Set to true to autosave buffers that are updated with LSP willRenameFiles
          -- Set to "unmodified" to only save unmodified buffers
          autosave_changes = false,
        },
        -- Constrain the cursor to the editable parts of the oil buffer
        -- Set to `false` to disable, or "name" to keep it on the file names
        constrain_cursor = "editable",
        -- Set to true to watch the filesystem for changes and reload oil
        experimental_watch_for_changes = false,
        -- Keymaps in oil buffer. Can be any value that `vim.keymap.set` accepts OR a table of keymap
        -- options with a `callback` (e.g. { callback = function() ... end, desc = "", mode = "n" })
        -- Additionally, if it is a string that matches "actions.<name>",
        -- it will use the mapping at require("oil.actions").<name>
        -- Set to `false` to remove a keymap
        -- See :help oil-actions for a list of all available actions
        keymaps = {
          ["g?"] = "actions.show_help",
          ["<CR>"] = "actions.select",
          -- ["<C-e>"] = "actions.select",
          ["\\"] = "actions.select_vsplit",
          ["<C-f>"] = "actions.select_vsplit",
          ["<C-s>"] = "actions.select_split",
          ["<C-t>"] = "actions.select_tab",
          ["<C-c>"] = "actions.close",
          ["<C-n>"] = "actions.close",
          ["<C-e>"] = "actions.refresh",
          ["<C-y>"] = "actions.parent",
          ["-"] = "actions.preview",
          ["_"] = "actions.open_cwd",
          ["`"] = "actions.cd",
          ["~"] = "actions.tcd",
          ["gs"] = "actions.change_sort",
          ["gx"] = "actions.open_external",
          ["g."] = "actions.toggle_hidden",
          ["g\\"] = "actions.toggle_trash",
        },
        -- Set to false to disable all of the above keymaps
        use_default_keymaps = false,
        view_options = {
          -- Show files and directories that start with "."
          show_hidden = true,
          -- This function defines what is considered a "hidden" file
          is_hidden_file = function(name, bufnr)
            return vim.startswith(name, ".")
          end,
          -- This function defines what will never be shown, even when `show_hidden` is set
          is_always_hidden = function(name, bufnr)
            return false
          end,
          -- Sort file names in a more intuitive order for humans. Is less performant,
          -- so you may want to set to false if you work with large directories.
          natural_order = true,
          sort = {
            -- sort order can be "asc" or "desc"
            -- see :help oil-columns to see which columns are sortable
            { "type", "asc" },
            { "name", "asc" },
          },
        },
        -- Extra arguments to pass to SCP when moving/copying files over SSH
        extra_scp_args = {},
        -- EXPERIMENTAL support for performing file operations with git
        git = {
          -- Return true to automatically git add/mv/rm files
          add = function(path)
            return false
          end,
          mv = function(src_path, dest_path)
            return false
          end,
          rm = function(path)
            return false
          end,
        },
        -- Configuration for the floating window in oil.open_float
        float = {
          -- Padding around the floating window
          padding = 2,
          max_width = 0,
          max_height = 0,
          border = "rounded",
          win_options = {
            winblend = 0,
          },
          -- This is the config that will be passed to nvim_open_win.
          -- Change values here to customize the layout
          override = function(conf)
            return conf
          end,
        },
        -- Configuration for the actions floating preview window
        preview = {
          -- Width dimensions can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
          -- min_width and max_width can be a single value or a list of mixed integer/float types.
          -- max_width = {100, 0.8} means "the lesser of 100 columns or 80% of total"
          max_width = 0.9,
          -- min_width = {40, 0.4} means "the greater of 40 columns or 40% of total"
          min_width = { 40, 0.4 },
          -- optionally define an integer/float for the exact width of the preview window
          width = nil,
          -- Height dimensions can be integers or a float between 0 and 1 (e.g. 0.4 for 40%)
          -- min_height and max_height can be a single value or a list of mixed integer/float types.
          -- max_height = {80, 0.9} means "the lesser of 80 columns or 90% of total"
          max_height = 0.9,
          -- min_height = {5, 0.1} means "the greater of 5 columns or 10% of total"
          min_height = { 5, 0.1 },
          -- optionally define an integer/float for the exact height of the preview window
          height = nil,
          border = "rounded",
          win_options = {
            winblend = 0,
          },
          -- Whether the preview window is automatically updated when the cursor is moved
          update_on_cursor_moved = true,
        },
        -- Configuration for the floating progress window
        progress = {
          max_width = 0.9,
          min_width = { 40, 0.4 },
          width = nil,
          max_height = { 10, 0.9 },
          min_height = { 5, 0.1 },
          height = nil,
          border = "rounded",
          minimized_border = "none",
          win_options = {
            winblend = 0,
          },
        },
        -- Configuration for the floating SSH window
        ssh = {
          border = "rounded",
        },
        -- Configuration for the floating keymaps help window
        keymaps_help = {
          border = "rounded",
        },
      },
    },
    { "duane9/nvim-rg" },
    {
      "numToStr/Comment.nvim",
      opts = {
        ---Add a space b/w comment and the line
        padding = true,
        ---Whether the cursor should stay at its position
        sticky = true,
        ---Lines to be ignored while (un)comment
        ignore = nil,
        ---LHS of toggle mappings in NORMAL mode
        toggler = {
          ---Line-comment toggle keymap
          line = 'gcc',
          ---Block-comment toggle keymap
          block = 'gbc',
        },
        ---LHS of operator-pending mappings in NORMAL and VISUAL mode
        opleader = {
          ---Line-comment keymap
          line = 'gc',
          ---Block-comment keymap
          block = 'gb',
        },
        ---LHS of extra mappings
        extra = {
          ---Add comment on the line above
          above = 'gcO',
          ---Add comment on the line below
          below = 'gco',
          ---Add comment at the end of line
          eol = 'gcA',
        },
        ---Enable keybindings
        ---NOTE: If given `false` then the plugin won't create any mappings
        mappings = {
          ---Operator-pending mapping; `gcc` `gbc` `gc[count]{motion}` `gb[count]{motion}`
          basic = true,
          ---Extra mapping; `gco`, `gcO`, `gcA`
          extra = true,
        },
        ---Function to call before (un)comment
        pre_hook = nil,
        ---Function to call after (un)comment
        post_hook = nil,
      }
    },
    { "folke/lazydev.nvim" },
    { "nvim-lua/popup.nvim" },
    { "nvim-lua/plenary.nvim" },
    { "tpope/vim-fugitive" },
    {
      "hrsh7th/nvim-cmp",
      dependencies = {
        { "hrsh7th/cmp-nvim-lua" },
        { "hrsh7th/cmp-nvim-lsp" },
        { "hrsh7th/cmp-buffer" },
        { "petertriho/cmp-git" },
        -- { "marcusyqy/cmp-path" },
        -- {
        --   dir = "~/nerd/cmp-path",
        --   name = "cmp_path",
        -- },
        { "hrsh7th/cmp-cmdline" },
        { "hrsh7th/cmp-calc" },
        { "hrsh7th/cmp-git" },
        { "L3MON4D3/LuaSnip" },
        { "saadparwaiz1/cmp_luasnip" },
        { "onsails/lspkind-nvim" },
      },
      config = function()
        local cmp = require("cmp")
        local luasnip = require('luasnip')
        local lspkind = require('lspkind')
        local opts = {
          completion = {
            autocomplete = false,
          },
          snippet = {
            expand = function(args)
              -- For `vsnip` user.
              -- vim.fn["vsnip#anonymous"](args.body)

              -- For `luasnip` user.
              luasnip.lsp_expand(args.body)

              -- For `ultisnips` user.
              -- vim.fn["UltiSnips#Anon"](args.body)
            end,
          },
          mapping = {
            ['<C-y>'] = cmp.mapping.complete(),
            ['<C-,>'] = cmp.mapping.complete(),
            ['<C-.>'] = cmp.mapping.complete(),
            ['<C-space>'] = cmp.mapping.complete(),
            ['<c-g>'] = cmp.mapping.abort(),
            ['<Tab>'] = function(fallback)
              if cmp.visible() then
                cmp.select_next_item()
              elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
              else
                fallback()
              end
            end,
            ['<S-Tab>'] = function(fallback)
              if cmp.visible() then
                cmp.select_prev_item()
              elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
              else
                fallback()
              end
            end,
            ['<c-n>'] = function(fallback)
              if cmp.visible() then
                cmp.select_next_item()
              elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
              else
                fallback()
              end
            end,
            ['<c-p>'] = function(fallback)
              if cmp.visible() then
                cmp.select_prev_item()
              elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
              else
                fallback()
              end
            end,
            ['<CR>'] = cmp.mapping.confirm { behavior = cmp.ConfirmBehavior.Replace, select = true, },
          },
          sources = {
            { name = 'nvim_lsp' },

            -- For vsnip user.
            -- { name = 'vsnip' },
            { name = 'nvim_lua' },

            -- For luasnip user.
            { name = 'luasnip' },

            -- for paths
            { name = 'path' },

            { name = 'calc' },
            -- For ultisnips user.
            -- { name = 'ultisnips' },
            { name = 'buffer',  keyword_length = 4 },
          },
          window = {
            -- completion = {
            --   border = border_fn("CmpMenuBorder"),
            --   -- winhighlight = "Normal:CmpMenu,CursorLine:CmpMenuSel,Search:None",
            -- },
            -- documentation = {
            --   border = border_fn("CmpDocBorder"),
            --   -- winhighlight = "Normal:CmpDoc",
            -- },
            completion = cmp.config.window.bordered(),
            documentation = cmp.config.window.bordered(),
          },
          formatting = {
            format = lspkind.cmp_format({
              with_text = true,
              mode = "symbol",
              maxwidth = 50,         -- prevent the popup from showing more than provided characters (e.g 50 will not show more than 50 characters)
              ellipsis_char = '...', -- when popup menu exceed maxwidth, the truncated part would show ellipsis_char instead (must define maxwidth first)
              -- The function below will be called before any actual modifications from lspkind
              -- so that you can provide more controls on popup customization. (See [#30](https://github.com/onsails/lspkind-nvim/pull/30))
              menu = ({
                buffer = "[buffer]",
                nvim_lsp = "[LSP]",
                nvim_lua = "[api]",
                luasnip = "[snippets]",
                path = "[path]"
              })
            })
          },
          experimental = {
            -- native_menu = false,
            ghost_text = false,
          },
          sorting = {
            comparators = {
              cmp.config.compare.offset,
              cmp.config.compare.exact,
              cmp.config.compare.recently_used,
              cmp.config.compare.kind,
              cmp.config.compare.sort_text,
              cmp.config.compare.length,
              cmp.config.compare.order,
            },
          },
        }
        local cmp = require("cmp")
        cmp.setup(opts)
        cmp.setup.filetype('gitcommit', {
          sources = cmp.config.sources({
            { name = 'git' },
          }, {
              { name = 'buffer' },
            })
        })
        require("cmp_git").setup()
        -- Use buffer source for `/` and `?` (if you enabled `native_menu`, this won't work anymore).
        -- cmp.setup.cmdline({ '/', '?' }, {
        --   mapping = cmp.mapping.preset.cmdline(),
        --   sources = {
        --     { name = 'buffer' }
        --   },
        --   view = {
        --     entries = {name = 'wildmenu', separator = ' | ' }
        --   },
        -- })

        -- Use cmdline & path source for ':' (if you enabled `native_menu`, this won't work anymore).
        -- cmp.setup.cmdline(':', {
        --   mapping = cmp.mapping.preset.cmdline(),
        --   sources = cmp.config.sources(
        --     { { name = 'path' } },
        --     { { name = 'cmdline' }},
        --     { { name = 'calc' }}
        --   ),
        --   matching = { disallow_symbol_nonprefix_matching = false },
        --   view = {
        --     entries = {name = 'wildmenu', separator = ' | ' }
        --   },
        -- })
      end,
    },
    {
      "neovim/nvim-lspconfig",
      dependencies = {
        "mason.nvim",
        {"mason-org/mason-lspconfig.nvim", opts = { }},
        { "hrsh7th/nvim-cmp" },
      },
      config = function()
        local capabilities = require('cmp_nvim_lsp').default_capabilities()

        -- clangd only auto-discovers a `compile_commands.json` at or above a
        -- source file's directory. Blade/CMake projects here keep it in a nested
        -- build dir (e.g. `build64_release/`), and multi-repo workspaces have
        -- many `.git` roots with one top-level build dir, so files elsewhere in
        -- the tree get a flagless fallback parse where every #include fails.
        -- These helpers (1) anchor clangd's root at the workspace top that owns
        -- the nested compile DB and (2) point clangd at that build dir via
        -- `--compile-commands-dir`. Version-agnostic; not a 0.10 workaround.
        local uv = vim.uv or vim.loop
        local function file_exists(p)
          return p ~= nil and uv.fs_stat(p) ~= nil
        end

        local clangd_build_names = {
          "compile_commands.json",
          "build64_release/compile_commands.json",
          "build64_debug/compile_commands.json",
          "build/compile_commands.json",
          "cmake-build-debug/compile_commands.json",
          "cmake-build-release/compile_commands.json",
        }

        -- Highest ancestor of `fname` that directly contains a compile DB.
        local function clangd_root(fname)
          local best = nil
          local dir = vim.fs.dirname(fname)
          while dir and dir ~= "/" do
            for _, rel in ipairs(clangd_build_names) do
              if file_exists(dir .. "/" .. rel) then best = dir break end
            end
            local parent = vim.fs.dirname(dir)
            if parent == dir then break end
            dir = parent
          end
          if best then return best end
          return vim.fs.root(fname, {
            '.clangd', '.clang-tidy', '.clang-format',
            'compile_commands.json', 'compile_flags.txt',
            'configure.ac', '.git',
          })
        end

        -- Directory (under `root`) that holds the compile DB, for
        -- `--compile-commands-dir`.
        local function clangd_ccdb_dir(root)
          if not root then return nil end
          for _, rel in ipairs(clangd_build_names) do
            local db = root .. "/" .. rel
            if file_exists(db) then return vim.fs.dirname(db) end
          end
          local found = vim.fs.find("compile_commands.json",
            { path = root, type = "file", limit = 1 })
          if found[1] then return vim.fs.dirname(found[1]) end
          return nil
        end

        -- Specify how the border looks like
        -- local border = {
        --   { '┌', 'FloatBorder' },
        --   { '─', 'FloatBorder' },
        --   { '┐', 'FloatBorder' },
        --   { '│', 'FloatBorder' },
        --   { '┘', 'FloatBorder' },
        --   { '─', 'FloatBorder' },
        --   { '└', 'FloatBorder' },
        --   { '│', 'FloatBorder' },
        -- }
        -- -- Add the border on hover and on signature help popup window
        -- local handlers = {
        --   ['textDocument/hover'] = vim.lsp.with(vim.lsp.handlers.hover, { border = border }),
        --   ['textDocument/signatureHelp'] = vim.lsp.with(vim.lsp.handlers.signature_help, { border = border }),
        -- }
        if vim.lsp.log and vim.lsp.log.set_level then
          vim.lsp.log.set_level("error")
        else
          vim.lsp.set_log_level("error")
        end

        vim.lsp.config("pylsp", {
          capabilities = capabilities,
          -- handlers = handlers,
          settings = {
            pylsp = {
              plugins = {
                pyflakes = { enabled = false },
                pycodestyle = { enabled = false },
                pydocstyle = { enabled = false },
                pylint = { enabled = false },
                mccabe = { enabled = false },
              },
            },
          }
        })
        vim.lsp.config("*", {
          capabilities = capabilities,
          -- handlers = handlers,
        })
        vim.lsp.config("clangd", {
          -- handlers = handlers,
          -- "--header-insertion-decorators",
          -- "--function-arg-placeholders",
          -- "--completion-style=detailed",
          -- "--clang-tidy=false",
          -- "--query-driver=**"
          capabilities = capabilities,
          -- Anchor at the workspace top that owns the (possibly nested) compile
          -- DB, instead of the nearest .git (wrong level in multi-repo trees).
          root_dir = function(bufnr, on_dir)
            local fname = vim.api.nvim_buf_get_name(bufnr)
            on_dir(clangd_root(fname))
          end,
          -- Append --compile-commands-dir=<build dir> so clangd uses real
          -- compile flags for every file in the tree, not just those near the
          -- build dir. `cmd` as a function receives the resolved config.
          cmd = function(dispatchers, config)
            local base = {
              "clangd",
              "--header-insertion=never",
              "--j=4",
              "--pch-storage=memory",
              "--background-index",
              "--clang-tidy",
              "--all-scopes-completion",
              "--query-driver=/**/*",
            }
            local ccd = clangd_ccdb_dir(config.root_dir)
            if ccd then
              table.insert(base, "--compile-commands-dir=" .. ccd)
            end
            return vim.lsp.rpc.start(base, dispatchers)
          end,
        })
        vim.lsp.enable('clangd')
      end,
    },
    {
      "mason-org/mason.nvim",
      cmd = "Mason",
      build = ":MasonUpdate",
      opts = {},
    },
    { "kalvinpearce/ShaderHighlight" },
    {
      "nvim-lualine/lualine.nvim",
      enabled=true,
      dependencies = {
        'nvim-tree/nvim-web-devicons' ,
        'arkav/lualine-lsp-progress'
      },
      opts = {
        options = {
          icons_enabled = true,
          theme = 'auto',
          component_separators = { left = '', right = ''},
          section_separators = { left = '', right = ''},
          disabled_filetypes = {
            statusline = {},
            winbar = {},
          },
          ignore_focus = {},
          always_divide_middle = true,
          always_show_tabline = false,
          globalstatus = true,
          refresh = {
            statusline = 1000,
            tabline = 1000,
            winbar = 1000,
            refresh_time = 16, -- ~60fps
            events = {
              'WinEnter',
              'BufEnter',
              'BufWritePost',
              'SessionLoadPost',
              'FileChangedShellPost',
              'VimResized',
              'Filetype',
              'CursorMoved',
              'CursorMovedI',
              'ModeChanged',
            },
          }
        },
        sections = {
          lualine_a = {{'mode', fmt = function(res) if RESIZE_MODE then return res .. "(R)" end return res end }},
          lualine_b = {'branch', 'diff', 'diagnostics'},
          lualine_c = {'filename', 'lsp_progress' },
          lualine_x = {'encoding', 'fileformat', 'filetype'},
          lualine_y = {'progress'},
          lualine_z = {'location'}
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = {'filename'},
          lualine_x = {'location'},
          lualine_y = {},
          lualine_z = {}
        },
        tabline = {
        },
        winbar = {},
        inactive_winbar = {},
        extensions = {}
      }
    },
    {
      "j-hui/fidget.nvim",
      enabled = false,
      opts = {}
      -- {
      --   -- Options related to LSP progress subsystem
      --   progress = {
      --     poll_rate = 0,                -- How and when to poll for progress messages
      --     suppress_on_insert = false,   -- Suppress new messages while in insert mode
      --     ignore_done_already = false,  -- Ignore new tasks that are already complete
      --     ignore_empty_message = false, -- Ignore new tasks that don't contain a message
      --     clear_on_detach =             -- Clear notification group when LSP server detaches
      --       function(client_id)
      --         local client = vim.lsp.get_client_by_id(client_id)
      --         return client and client.name or nil
      --       end,
      --     notification_group =          -- How to get a progress message's notification group key
      --       function(msg) return msg.lsp_client.name end,
      --     ignore = {},                  -- List of LSP servers to ignore
      --
      --     -- Options related to how LSP progress messages are displayed as notifications
      --     display = {
      --       render_limit = 16,          -- How many LSP messages to show at once
      --       done_ttl = 3,               -- How long a message should persist after completion
      --       done_icon = "✔",            -- Icon shown when all LSP progress tasks are complete
      --       done_style = "Constant",    -- Highlight group for completed LSP tasks
      --       progress_ttl = math.huge,   -- How long a message should persist when in progress
      --       progress_icon =             -- Icon shown when LSP progress tasks are in progress
      --         { "dots" },
      --       progress_style =            -- Highlight group for in-progress LSP tasks
      --         "WarningMsg",
      --       group_style = "Title",      -- Highlight group for group name (LSP server name)
      --       icon_style = "Question",    -- Highlight group for group icons
      --       priority = 30,              -- Ordering priority for LSP notification group
      --       skip_history = true,        -- Whether progress notifications should be omitted from history
      --       format_message =            -- How to format a progress message
      --         require("fidget.progress.display").default_format_message,
      --       format_annote =             -- How to format a progress annotation
      --         function(msg) return msg.title end,
      --       format_group_name =         -- How to format a progress notification group's name
      --         function(group) return tostring(group) end,
      --       overrides = {               -- Override options from the default notification config
      --         rust_analyzer = { name = "rust-analyzer" },
      --       },
      --     },
      --
      --     -- Options related to Neovim's built-in LSP client
      --     lsp = {
      --       progress_ringbuf_size = 0,  -- Configure the nvim's LSP progress ring buffer size
      --       log_handler = false,        -- Log `$/progress` handler invocations (for debugging)
      --     },
      --   },
      --
      --   -- Options related to notification subsystem
      --   notification = {
      --     poll_rate = 10,               -- How frequently to update and render notifications
      --     filter = vim.log.levels.INFO, -- Minimum notifications level
      --     history_size = 128,           -- Number of removed messages to retain in history
      --     override_vim_notify = false,  -- Automatically override vim.notify() with Fidget
      --     configs =                     -- How to configure notification groups when instantiated
      --       { default = require("fidget.notification").default_config },
      --     redirect =                    -- Conditionally redirect notifications to another backend
      --       function(msg, level, opts)
      --         if opts and opts.on_open then
      --           return require("fidget.integration.nvim-notify").delegate(msg, level, opts)
      --         end
      --       end,
      --
      --     -- Options related to how notifications are rendered as text
      --     view = {
      --       stack_upwards = true,       -- Display notification items from bottom to top
      --       align = "message",          -- Indent messages longer than a single line
      --       reflow = false,             -- Reflow (wrap) messages wider than notification window
      --       icon_separator = " ",       -- Separator between group name and icon
      --       group_separator = "---",    -- Separator between notification groups
      --       group_separator_hl =        -- Highlight group used for group separator
      --         "Comment",
      --       line_margin = 1,            -- Spaces to pad both sides of each non-empty line
      --       render_message =            -- How to render notification messages
      --         function(msg, cnt)
      --           return cnt == 1 and msg or string.format("(%dx) %s", cnt, msg)
      --         end,
      --     },
      --
      --     -- Options related to the notification window and buffer
      --     window = {
      --       normal_hl = "Comment",      -- Base highlight group in the notification window
      --       winblend = 100,             -- Background color opacity in the notification window
      --       border = "none",            -- Border around the notification window
      --       zindex = 45,                -- Stacking priority of the notification window
      --       max_width = 0,              -- Maximum width of the notification window
      --       max_height = 0,             -- Maximum height of the notification window
      --       x_padding = 1,              -- Padding from edge of window boundary
      --       y_padding = 0,              -- Padding from top/bottom edge of window boundary
      --       align = "bottom",           -- How to align the notification window vertically
      --       h_align = "right",          -- How to align the notification window horizontally
      --       relative = "editor",        -- What the notification window position is relative to
      --       tabstop = 8,                -- Width of each tab character in the notification window
      --       avoid = {}                  -- Filetypes the notification window should avoid
      --       -- e.g., { "aerial", "NvimTree", "neotest-summary" }
      --     },
      --   },
      --
      --   -- Options related to logging
      --   logger = {
      --     enable = true,                -- Whether to enable file logging
      --     level = vim.log.levels.WARN,  -- Minimum logging level
      --     max_size = 10000,             -- Maximum log file size, in KB
      --     float_precision = 0.01,       -- Limit the number of decimals displayed for floats
      --     path =                        -- Where Fidget writes its logs to
      --       string.format("%s/fidget.nvim.log", vim.fn.stdpath("cache")),
      --   },
      -- },
    },
    {
      "ThePrimeagen/harpoon",
      branch = "harpoon2",
      dependencies = { "nvim-lua/plenary.nvim" },
      config = function()
        local harpoon = require("harpoon")
        harpoon:setup()
        vim.keymap.set("n", "<leader>ha", function() harpoon:list():add() end)
        vim.keymap.set("n", "<leader>hp", function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)

        vim.keymap.set("n", "<leader>hh", function() harpoon:list():select(1) end)
        vim.keymap.set("n", "<leader>hj", function() harpoon:list():select(2) end)
        vim.keymap.set("n", "<leader>hk", function() harpoon:list():select(3) end)
        vim.keymap.set("n", "<leader>hl", function() harpoon:list():select(4) end)

        -- Toggle previous & next buffers stored within Harpoon list
        vim.keymap.set("n", "gi", function() harpoon:list():prev() end)
        vim.keymap.set("n", "go", function() harpoon:list():next() end)
      end
    },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "default" } },
  -- automatically check for plugin updates
  checker = { enabled = false },
})


-- keybinds
-- vim.keymap.set({"n", "v", "c"}, "<C-;>", "<esc>", { desc = "Escape", noremap = true, silent = true })
vim.keymap.set("n", "<c-n>", "<CMD>Oil<CR>", { desc = "Open parent directory" })
vim.keymap.set("i", "<s-tab>", "<C-D>", { desc = "Backward when s-tab in insert mode." })
vim.keymap.set("i", "<s-tab>", "<C-D>", { desc = "Backward when s-tab in insert mode." })

local function char_at(line, index)
  return line:sub(index, index)
end

local function is_alnum(c)
  return c:match("%w") ~= nil
end

local function is_upper(c)
  return c:match("%u") ~= nil
end

local function is_lower(c)
  return c:match("%l") ~= nil
end

local function delete_to_previous_case_boundary()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local delete_to = col

  if vim.api.nvim_get_mode().mode:sub(1, 1) ~= "i" then
    delete_to = col + 1
  end

  if delete_to == 0 then
    return
  end

  delete_to = math.min(delete_to, #line)

  local delete_from = delete_to
  local first = char_at(line, delete_to)

  if is_alnum(first) then
    for i = delete_to, 1, -1 do
      if i == 1 then
        delete_from = 1
        break
      end

      local prev = char_at(line, i - 1)
      local curr = char_at(line, i)
      local next = char_at(line, i + 1)

      if not is_alnum(prev) then
        delete_from = i
        break
      end

      if is_lower(prev) and is_upper(curr) then
        delete_from = i
        break
      end

      if is_upper(prev) and is_upper(curr) and is_lower(next) then
        delete_from = i
        break
      end

      delete_from = i - 1
    end
  end

  vim.api.nvim_set_current_line(line:sub(1, delete_from - 1) .. line:sub(delete_to + 1))
  vim.api.nvim_win_set_cursor(0, { row, delete_from - 1 })
end

local function delete_to_next_case_boundary()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local delete_from = col + 1

  if delete_from > #line then
    return
  end

  local delete_to = delete_from
  local first = char_at(line, delete_from)

  if is_alnum(first) then
    for i = delete_from, #line do
      if i == #line then
        delete_to = #line
        break
      end

      local curr = char_at(line, i)
      local next = char_at(line, i + 1)
      local after_next = char_at(line, i + 2)

      if not is_alnum(next) then
        delete_to = i
        break
      end

      if is_lower(curr) and is_upper(next) then
        delete_to = i
        break
      end

      if is_upper(curr) and is_upper(next) and is_lower(after_next) then
        delete_to = i
        break
      end

      delete_to = i + 1
    end
  end

  vim.api.nvim_set_current_line(line:sub(1, delete_from - 1) .. line:sub(delete_to + 1))
  vim.api.nvim_win_set_cursor(0, { row, delete_from - 1 })
end

local function is_case_boundary(line, index)
  local curr = char_at(line, index)
  local next = char_at(line, index + 1)
  local after_next = char_at(line, index + 2)

  if not is_alnum(curr) or not is_alnum(next) then
    return true
  end

  if is_lower(curr) and is_upper(next) then
    return true
  end

  return is_upper(curr) and is_upper(next) and is_lower(after_next)
end

local function case_chunks(line)
  local chunks = {}
  local i = 1

  while i <= #line do
    while i <= #line and not is_alnum(char_at(line, i)) do
      i = i + 1
    end

    if i > #line then
      break
    end

    local start = i

    while i < #line and not is_case_boundary(line, i) do
      i = i + 1
    end

    table.insert(chunks, { start = start, finish = i })
    i = i + 1
  end

  return chunks
end

local function current_or_previous_chunk(chunks, pos)
  local previous

  for index, chunk in ipairs(chunks) do
    if pos < chunk.start then
      return previous, index - 1
    end

    if pos <= chunk.finish then
      return chunk, index
    end

    previous = chunk
  end

  return previous, #chunks
end

local function current_or_next_chunk(chunks, pos)
  for index, chunk in ipairs(chunks) do
    if pos <= chunk.finish then
      return chunk, index
    end
  end
end

local function jump_to_case_chunk(direction, side)
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local chunks = case_chunks(line)
  local pos = col + 1
  local target

  if direction == "next" then
    local chunk, index = current_or_next_chunk(chunks, pos)

    if not chunk then
      return
    end

    if pos < chunk.start then
      target = chunk
    else
      target = chunks[index + 1]
    end
  else
    local chunk, index = current_or_previous_chunk(chunks, pos)

    if not chunk then
      return
    end

    if pos > chunk.finish then
      target = chunk
    elseif pos > chunk.start and side == "start" then
      target = chunk
    else
      target = chunks[index - 1]
    end
  end

  if not target then
    return
  end

  local target_pos = side == "start" and target.start or target.finish
  vim.api.nvim_win_set_cursor(0, { row, target_pos - 1 })
end

local function jump_to_previous_case_boundary()
  jump_to_case_chunk("previous", "finish")
end

local function jump_to_next_case_boundary()
  jump_to_case_chunk("next", "start")
end

local function jump_to_previous_case_chunk_start()
  jump_to_case_chunk("previous", "start")
end

local function jump_to_next_case_chunk_end()
  jump_to_case_chunk("next", "finish")
end

vim.keymap.set("i", "<C-h>", delete_to_previous_case_boundary, { desc = "Delete previous case word" })
vim.keymap.set("n", "<leader>db", delete_to_previous_case_boundary, { desc = "Delete previous case word" })
vim.keymap.set("n", "dh", delete_to_previous_case_boundary, { desc = "Delete previous case word" })
vim.keymap.set("n", "ch", function () delete_to_previous_case_boundary() vim.api.nvim_input('i') end, { desc = "Delete previous case word" })
vim.keymap.set("i", "<c-l>", delete_to_next_case_boundary, { desc = "Delete next case word" })
vim.keymap.set("n", "<leader>dw", delete_to_next_case_boundary, { desc = "Delete next case word" })
vim.keymap.set("n", "dl", delete_to_next_case_boundary, { desc = "Delete next case word" })
vim.keymap.set("n", "cl", function () delete_to_next_case_boundary() vim.api.nvim_input('i') end, { desc = "Delete next case word" })


local function default_key_bind_c_hjkl()
  vim.keymap.set("n", "<c-h>", jump_to_previous_case_boundary, { desc = "Jump previous case word" })
  vim.keymap.set("n", "<c-l>", jump_to_next_case_boundary, { desc = "Jump next case word" })
  vim.keymap.set("n", "<c-k>", jump_to_previous_case_chunk_start, { desc = "Jump previous case chunk start" })
  vim.keymap.set("n", "<c-j>", jump_to_next_case_chunk_end, { desc = "Jump next case chunk end" })
end

vim.keymap.set("i", "<C-k>", "<c-o>D", { desc = "Del behind the line" })
vim.keymap.set("i", "<C-d>", "<del>", { desc = "Del to underline" })

vim.keymap.set("v", "<tab>", ">gv", { desc = "Indent block forward" })
vim.keymap.set("v", "<s-tab>", "<gv", { desc = "Indent block backward" })

vim.keymap.set({"i", "c"}, "<C-a>", "<home>", {})
vim.keymap.set({"i", "c"}, "<C-e>", "<end>", {})

vim.keymap.set("i", "<m-v>", "<c-r>+")
vim.keymap.set("n", "<m-v>", "\"+p")
vim.keymap.set("v", "<m-v>", "\"+p")
vim.keymap.set("c", "<m-v>", "<c-r>+")

vim.keymap.set("n", "<m-c>", "\"+y")
vim.keymap.set("v", "<m-c>", "\"+y")


vim.keymap.set("i", "<c-c>", "<esc>")

-- center cursor
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- yanks
vim.keymap.set("n", "<leader>fy", function() vim.cmd([[let @+=@%]]) end)
vim.keymap.set("n", "Y", "y$")
vim.keymap.set("n", "<leader>y", "\"+y$")
vim.keymap.set("v", "<leader>y", "\"+y")
vim.keymap.set("v", "<leader>p", "\"_dP")


vim.keymap.set("n", "<m-left>", "10<C-w><")
vim.keymap.set("n", "<m-right>", "10<C-w>>")
vim.keymap.set("n", "<m-up>", "10<C-w>+")
vim.keymap.set("n", "<m-down>", "10<C-w>-")
vim.keymap.set("n", "<leader>o", ":t.<cr>")
vim.keymap.set("n", "<leader>O", ":t.-1<cr>")

vim.keymap.set({ "n", "v" }, "<PageDown>", "<c-d>", { desc = "scroll down" })
vim.keymap.set({ "n", "v" }, "<PageUp>", "<c-u>", { desc= "scroll up" })
vim.keymap.set({ "n", "v" }, "<Home>", "^", { desc = "start of line" })
vim.keymap.set({ "n", "v" }, "<End>", "$", { desc= "end of line" })

-- for mac
vim.keymap.set({ "n", "v" }, "<Find>", "^", { desc = "start of line" })
vim.keymap.set({ "n", "v" }, "<Select>", "$", { desc= "end of line" })

-- terminal
-- double tap
vim.keymap.set("t", "<c-[><c-[>", "<c-\\><c-n>")
vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")
-- vim.keymap.set("t", "<c-[>", "<c-\\><c-n>")
vim.keymap.set("t", "<m-v>", "<c-\\><c-o>\"+p") -- enable paste.

-- new terminal in tab
vim.keymap.set("n", "<leader>tt", ":tabnew<CR>:term<CR>a")
vim.keymap.set("n", "<leader>tv", "<c-w>v:term<CR>a")

local is_windows = false

if vim.fn.exists('g:os') == 0 then
  is_windows = vim.fn.has("win64") == 1 or vim.fn.has("win32") == 1 or vim.fn.has("win16") == 1
end

if is_windows then
  -- Windows specific configuration
  vim.opt.makeprg = "build"      -- typically
else
  -- Unix-like specific configuration (Linux/macOS)
  vim.opt.makeprg = "./build.sh" -- typically
end

-- vim.cmd("command! -nargs=1 -complete=shellcmd MakePrg noautocmd lua vim.opt.makeprg=\"<args>\"")
-- vim.cmd("command! -nargs=+ -complete=shellcmd Call noautocmd cexpr! system(\"<args>\") | redraw! | copen")

vim.keymap.set("n", "<leader>bb", function() vim.cmd [[make]] end)
vim.keymap.set("n", "<f5>", function() vim.cmd [[make]] end)


local terminal_toggle = function()
  vim.cmd.new()
  vim.cmd.wincmd "J"
  vim.api.nvim_win_set_height(0, 12)
  vim.wo.winfixheight = true
  vim.cmd.term()
end

-- Open a terminal at the bottom of the screen with a fixed height.
vim.keymap.set("n", "<leader>ts", terminal_toggle);

function clear_mcursor()
  local mc_ns = vim.api.nvim_create_namespace('nvim.multicursor')
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end

-- vim.keymap.set("c", "clear_mcursor", clear_mcursor);
vim.keymap.set("n", "<leader>qq", clear_mcursor);
vim.keymap.set("n", "<leader>qk", clear_mcursor);
vim.keymap.set({"n","v"}, "K", "Q");


-- quick fix list
-- vim.keymap.set("n", "<c-j>", ":cnext<CR>zz", { desc =  "Quick fix list next" })
-- vim.keymap.set("n", "<c-k>", ":cprev<CR>zz", { desc = "Quick fix list prev" })
vim.keymap.set("n", "gj", ":cnext<CR>zz", { desc =  "Quick fix list next" })
vim.keymap.set("n", "gk", ":cprev<CR>zz", { desc = "Quick fix list prev" })
vim.keymap.set("n", "ga", ":caddexpr expand(\"%\") .. \":\" .. line(\".\") ..  \":\" .. getline(\".\")<CR>")

-- global
RESIZE_MODE = false


local function toggle_resize_mode()
  RESIZE_MODE = not RESIZE_MODE
  if RESIZE_MODE then
    print("resize mode on[tabs off]")
    vim.keymap.set("n", "<c-h>", "10<C-w>>")
    vim.keymap.set("n", "<c-l>", "10<C-w><")
    vim.keymap.set("n", "<c-j>", "10<C-w>-")
    vim.keymap.set("n", "<c-k>", "10<C-w>+")
  else
    print("resize mode off[tabs on]")
    default_key_bind_c_hjkl()
  end
end

-- window management
vim.keymap.set("n", "<leader>mr", toggle_resize_mode, { desc =  "Window right" })

default_key_bind_c_hjkl()
-- vim.keymap.set("n", "<m-h>", "10<C-w>>")
-- vim.keymap.set("n", "<m-l>", "10<C-w><")
-- vim.keymap.set("n", "<m-j>", "10<C-w>-")
-- vim.keymap.set("n", "<m-k>", "10<C-w>+")
--
local marcusyqy_qf_l = 0
local marcusyqy_qf_g = 0

local ToggleQFList = function(globs)
  if globs then
    if marcusyqy_qf_g == 1 then
      marcusyqy_qf_g = 0
      vim.cmd("cclose")
    else
      marcusyqy_qf_g = 1
      vim.cmd("copen")
    end
  else
    if marcusyqy_qf_l == 1 then
      marcusyqy_qf_l = 0
      vim.cmd("lclose")
    else
      marcusyqy_qf_l = 1
      vim.cmd("lopen")
    end
  end
end

vim.keymap.set("n", "<C-q>", function() ToggleQFList(true) end, { desc = "Open Global QF List" })

vim.cmd([[
cnoreabbrev g Git
cnoreabbrev gopen GBrowse
]])

local augroup = vim.api.nvim_create_augroup
MarcusYqyGroup = augroup('MarcusYqy', {})

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup('HighlightYank', {})

autocmd('TextYankPost', {
  group = yank_group,
  pattern = '*',
  callback = function()
    vim.highlight.on_yank({
      higroup = 'IncSearch',
      timeout = 40,
    })
  end,
})

-- remove white spaces
autocmd({ "BufWritePre" }, {
  group = MarcusYqyGroup,
  pattern = "*",
  command = "%s/\\s\\+$//e",
})


vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    local bufnr = args.buf;
    if not client then
      return
    end

    local opts = { noremap = true, silent = true, buffer = bufnr }

    -- See `:help vim.lsp.*` for documentation on any of the below functions
    vim.keymap.set('n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)
    vim.keymap.set('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
    -- vim.keymap.set('n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
    vim.keymap.set('n', '<leader>rr', '<Cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.keymap.set('n', '<leader>rr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
    vim.keymap.set('n', '<leader>gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
    vim.keymap.set('n', '<leader>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
    vim.keymap.set('n', '<leader>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
    vim.keymap.set('n', '<leader>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
    vim.keymap.set('n', '<leader>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
    vim.keymap.set('n', '<leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
    vim.keymap.set('n', '<leader>R', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
    vim.keymap.set('n', '<leader>ca', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
    vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
    vim.keymap.set('i', '<c-s>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
    vim.keymap.set('n', '<leader>gh', '<cmd>lua vim.diagnostic.open_float(0, { scope = "line", border = "rounded" })<CR>', opts)
    vim.keymap.set('n', '<leader>vk', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
    vim.keymap.set('n', '<leader>vj', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
    vim.keymap.set('n', '<leader>k', '<cmd>lua vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR})<CR>'
      ,
      opts)
    vim.keymap.set('n', '<leader>j', '<cmd>lua vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR})<CR>'
      ,
      opts)
    vim.keymap.set('n', '<leader>vq', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
    -- vim.keymap.set("n", "<leader>ff", "<cmd>lua vim.lsp.buf.format()<CR>", opts)
    -- vim.keymap.set("n", "<leader>vf", "<cmd>lua vim.lsp.buf.format()<CR>", opts)

    if client.name == "clangd" then
      vim.keymap.set("n", "<leader>sh", "<cmd>LspClangdShowSymbolInfo<CR>", opts)
      vim.keymap.set("n", "<leader>sf", "<cmd>LspClangdSwitchSourceHeader<CR>", opts)
    end
  end,
})

-- Set local settings for terminal buffers
vim.api.nvim_create_autocmd("TermOpen", {
  group = vim.api.nvim_create_augroup("custom-term-open", {}),
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.scrolloff = 0
    vim.cmd.normal "i"
  end,
})

if vim.g.neovide then
  -- @TODO: Let's fix the problem with battery consumption by adding a function.
  vim.keymap.set("i", "<c-s-v>", "<c-r>+")
  vim.keymap.set("n", "<c-s-v>", "\"+p")
  vim.keymap.set("v", "<c-s-v>", "\"+p")
  vim.keymap.set("n", "<c-s-c>", "\"+y")
  vim.keymap.set("v", "<c-s-c>", "\"+y")
  vim.keymap.set("t", "<c-s-v>", "<c-\\><c-o>\"+p") -- enable paste.
  vim.keymap.set("c", "<c-s-v>", "<c-r>+")

  vim.keymap.set("i", "<D-v>", "<c-r>+")
  vim.keymap.set("n", "<D-v>", "\"+p")
  vim.keymap.set("v", "<D-v>", "\"+p")
  vim.keymap.set("n", "<D-c>", "\"+y")
  vim.keymap.set("v", "<D-c>", "\"+y")
  vim.keymap.set("t", "<D-v>", "<c-\\><c-o>\"+p") -- enable paste.
  vim.keymap.set("c", "<D-v>", "<c-r>+")

  vim.keymap.set({ "n", "v", "c"}, "<C-=>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
  vim.keymap.set({ "n", "v", "c"}, "<C-+>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
  vim.keymap.set({ "n", "v", "c"}, "<C-_>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
  vim.keymap.set({ "n", "v", "c"}, "<C-->", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
  vim.keymap.set({ "n", "v", "c"}, "<C-0>", ":lua vim.g.neovide_scale_factor = 1<CR>")

  vim.keymap.set({ "n", "v", "c" }, "<D-=>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
  vim.keymap.set({ "n", "v", "c" }, "<D-+>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor + 0.1<CR>")
  vim.keymap.set({ "n", "v", "c" }, "<D-_>", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
  vim.keymap.set({ "n", "v", "c" }, "<D-->", ":lua vim.g.neovide_scale_factor = vim.g.neovide_scale_factor - 0.1<CR>")
  vim.keymap.set({ "n", "v", "c" }, "<D-0>", ":lua vim.g.neovide_scale_factor = 1<CR>")

  vim.keymap.set({ "n", "v", "i", "c", "t"}, '<F11>', ":let g:neovide_fullscreen = !g:neovide_fullscreen<CR>")
  -- NOTE need to test this out
  vim.keymap.set({ "n", "v", "i", "c", "t"}, '<D-CR>', ":let g:neovide_fullscreen = !g:neovide_fullscreen<CR>")
  -- vim.keymap.set({ "n", "v", "i", "c", "t"}, '<M-CR>', ":let g:neovide_fullscreen = !g:neovide_fullscreen<CR>")


  local battery_saver = false

  -- Lower frame rate when not focused
  vim.api.nvim_create_autocmd("FocusLost", {
    callback = function()
      vim.g.neovide_refresh_rate = 5
    end,
  })

  -- Restore frame rate when focused
  vim.api.nvim_create_autocmd("FocusGained", {
    callback = function()
      if battery_saver then
        vim.g.neovide_refresh_rate = 30
      else
        vim.g.neovide_refresh_rate = 60
      end
    end,
  })


  local function neovide_defaults()
    vim.g.neovide_progress_bar_enabled = true
    vim.g.neovide_progress_bar_height = 5.0
    vim.g.neovide_progress_bar_animation_speed = 200.0
    vim.g.neovide_progress_bar_hide_delay = 0.2
    vim.g.neovide_refresh_rate = 60

    vim.g.neovide_hide_mouse_when_typing = false
    vim.g.neovide_scroll_animation_length = 0.1
    vim.g.neovide_floating_shadow = true
    vim.g.neovide_floating_z_height = 10
    vim.g.neovide_light_angle_degrees = 45
    vim.g.neovide_light_radius = 5

    vim.g.neovide_cursor_short_animation_length = 0.02
    vim.g.neovide_cursor_animation_length = 0.05
    vim.g.neovide_cursor_trail_size  = 0.05
  end

  function neovide_toggle_battery_saver()
    battery_saver = not battery_saver
    print("turning " ..  (battery_saver and "on" or "off") .. " battery saver")
    if battery_saver then
      vim.g.neovide_progress_bar_enabled = false
      vim.g.neovide_hide_mouse_when_typing = false
      vim.g.neovide_scroll_animation_length = 0.0
      vim.g.neovide_floating_shadow = false
      vim.g.neovide_floating_z_height = 10
      vim.g.neovide_light_angle_degrees = 0
      vim.g.neovide_light_radius = 0
      vim.g.neovide_refresh_rate = 30

      vim.g.neovide_cursor_short_animation_length = 0.00
      vim.g.neovide_cursor_animation_length = 0.00
      vim.g.neovide_cursor_trail_size  = 0.00
    else
      neovide_defaults()
    end
  end
  neovide_defaults()
end

-- Colorscheme is loaded earlier (before lazy.setup) so startup warnings use its highlights.

-- vim.cmd([[
-- colorscheme default
--   highlight Normal guibg=NONE
--   highlight NormalFloat guibg=NONE
--   highlight NormalNC guibg=NONE
-- ]])

vim.diagnostic.config({
  virtual_text = false, -- Enables inline diagnostics
})

vim.api.nvim_create_autocmd({"BufRead", "BufNewFile"}, {
  pattern = {"*.go", "Makefile" },
  callback = function()
    vim.opt_local.expandtab = false
  end,
})

-- vim.api.nvim_set_hl(0, "Cursor", { bg = "#7c7c7c", fg = "NONE" })
-- vim.api.nvim_set_hl(0, "PMenu", { bg = "NONE" })
-- vim.api.nvim_set_hl(0, "VertSplit", { bg = "NONE" })
--
