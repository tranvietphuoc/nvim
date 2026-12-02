return {
    setup = function()
        local wk = require("which-key")

        wk.setup({
            preset = "modern",
            delay = 100,
            win = {
                padding = { 1, 2 },
            },
        })

        wk.add({
            -- Help & Search all mappings
            -- Help & Search all mappings
            { "<leader>?", "<cmd>Telescope keymaps<cr>", desc = "Search Keymaps (Telescope)" },

            -- File & Telescope
            { "<leader>f", group = "Find / File" },
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
            { "<leader>fgf", "<cmd>Telescope git_files<cr>", desc = "Find git files" },
            { "<leader>fw", "<cmd>Telescope live_grep hidden=true<cr>", desc = "Find words (grep)" },
            { "<leader>fz", "<cmd>Telescope grep_string<cr>", desc = "Find word under cursor" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Find buffers" },
            { "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Find recent files" },
            { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help tags" },
            { "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
            { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands list" },
            { "<leader>fr", "<cmd>Telescope resume<cr>", desc = "Resume last search" },
            { "<leader>fm", "<cmd>Telescope marks<cr>", desc = "Marks" },
            { "<leader>fj", "<cmd>Telescope jumplist<cr>", desc = "Jumplist" },
            { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics list" },
            { "<leader>fq", "<cmd>Telescope quickfix<cr>", desc = "Quickfix list" },
            { "<leader>ft", "<cmd>Telescope colorscheme<cr>", desc = "Themes list" },
            { "<leader>fs", "<cmd>Telescope command_history<cr>", desc = "Command history" },
            { "<leader>f/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Find in current buffer" },
            { "<leader>f?", "<cmd>Telescope search_history<cr>", desc = "Search history" },
            { "<leader>fB", "<cmd>Telescope builtin<cr>", desc = "Telescope built-in pickers" },

            -- Git inside Find group
            { "<leader>fg", group = "Git Pickers" },
            { "<leader>fgb", "<cmd>Telescope git_branches<cr>", desc = "Git branches" },
            { "<leader>fgs", "<cmd>Telescope git_status<cr>", desc = "Git status" },
            { "<leader>fgc", "<cmd>Telescope git_commits<cr>", desc = "Git commits (Repository)" },
            { "<leader>fBC", "<cmd>Telescope git_bcommits<cr>", desc = "Git commits (Current Buffer)" },
            { "<leader>fgt", "<cmd>Telescope git_stash<cr>", desc = "Git stash" },

            -- Git group
            { "<leader>g", group = "Git" },
            { "<leader>gd", "<cmd>DiffviewOpen -uno<cr>", desc = "Diff View Open" },
            { "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "Diff View Close" },
            { "<leader>gm", "<cmd>GitMessenger<cr>", desc = "Git Messenger" },
            {
                "<leader>gl",
                function()
                    require("gitgraph").draw({}, { all = true, max_count = 5000 })
                end,
                desc = "GitGraph - Draw",
            },

            -- Buffer / Navigation / Tree
            { "<leader>b", "<cmd>NvimTreeToggle<cr>", desc = "Open NvimTree" },
            { "<leader>r", "<cmd>NvimTreeRefresh<cr>", desc = "Refresh NvimTree" },

            -- Barbar / Buffer navigation (Restored)
            { "<leader>1", "<Cmd>BufferGoto 1<CR>", desc = "Go to Buffer 1" },
            { "<leader>2", "<Cmd>BufferGoto 2<CR>", desc = "Go to Buffer 2" },
            { "<leader>3", "<Cmd>BufferGoto 3<CR>", desc = "Go to Buffer 3" },
            { "<leader>4", "<Cmd>BufferGoto 4<CR>", desc = "Go to Buffer 4" },
            { "<leader>5", "<Cmd>BufferGoto 5<CR>", desc = "Go to Buffer 5" },
            { "<leader>6", "<Cmd>BufferGoto 6<CR>", desc = "Go to Buffer 6" },
            { "<leader>7", "<Cmd>BufferGoto 7<CR>", desc = "Go to Buffer 7" },
            { "<leader>8", "<Cmd>BufferGoto 8<CR>", desc = "Go to Buffer 8" },
            { "<leader>9", "<Cmd>BufferGoto 9<CR>", desc = "Go to Buffer 9" },
            { "<leader>0", "<Cmd>BufferLast<CR>", desc = "Go to Last Buffer" },

            -- Obsidian vault
            { "<leader>n", group = "Obsidian" },
            { "<leader>nn", "<cmd>Obsidian new<cr>", desc = "New note" },
            { "<leader>nq", "<cmd>Obsidian quick_switch<cr>", desc = "Quick switch" },
            { "<leader>ns", "<cmd>Obsidian search<cr>", desc = "Search vault" },
            { "<leader>nt", "<cmd>Obsidian today<cr>", desc = "Today's note" },
            { "<leader>ny", "<cmd>Obsidian yesterday<cr>", desc = "Yesterday's note" },
            { "<leader>nT", "<cmd>Obsidian tomorrow<cr>", desc = "Tomorrow's note" },
            { "<leader>nd", "<cmd>Obsidian dailies<cr>", desc = "Daily notes" },
            { "<leader>nb", "<cmd>Obsidian backlinks<cr>", desc = "Backlinks" },
            { "<leader>nl", "<cmd>Obsidian links<cr>", desc = "Links in note" },
            { "<leader>no", "<cmd>Obsidian toc<cr>", desc = "Table of contents" },
            { "<leader>nr", "<cmd>Obsidian rename<cr>", desc = "Rename note" },
            { "<leader>np", "<cmd>Obsidian paste_img<cr>", desc = "Paste image" },
            { "<leader>nc", "<cmd>Obsidian toggle_checkbox<cr>", desc = "Toggle checkbox" },
            { "<leader>nf", "<cmd>Obsidian follow_link<cr>", desc = "Follow link" },
            { "<leader>ng", "<cmd>Obsidian tags<cr>", desc = "Tags" },
            { "<leader>nO", "<cmd>Obsidian open<cr>", desc = "Open in Obsidian app" },
            { "<leader>nl", ":Obsidian link<cr>", mode = "v", desc = "Link selection" },
            { "<leader>nN", ":Obsidian link_new<cr>", mode = "v", desc = "Link selection to new note" },
            { "<leader>ne", ":Obsidian extract_note<cr>", mode = "v", desc = "Extract selection to note" },

            -- Markdown
            { "<leader>M", group = "Markdown Render" },
            { "<leader>MS", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle render" },
            { "<leader>Ms", "<cmd>RenderMarkdown buf_toggle<cr>", desc = "Toggle buffer" },
            { "<leader>Mr", "<cmd>RenderMarkdown preview<cr>", desc = "Side-by-side preview" },
            { "<leader>Me", "<cmd>RenderMarkdown enable<cr>", desc = "Enable render" },
            { "<leader>Md", "<cmd>RenderMarkdown disable<cr>", desc = "Disable render" },

            -- Live server
            { "<leader>L", group = "Live server" },
            { "<leader>LS", "<cmd>LiveServerStart<cr>", desc = "Start server" },
            { "<leader>Ls", "<cmd>LiveServerStop<cr>", desc = "Stop server" },

            -- Spectre
            { "<leader>S", group = "Spectre" },
            { "<leader>So", "<cmd>lua require('spectre').open()<cr>", desc = "Spectre open" },
            { "<leader>SO", "<cmd>lua require('spectre').open_visual()<cr>", desc = "Spectre open visual", mode = "v" },
            {
                "<leader>Sw",
                "<cmd>lua require('spectre').open_visual({select_word=true})<cr>",
                desc = "Spectre open word",
            },
            -- Code
            { "<leader>c", group = "Code" },
            { "<leader>cd", desc = "Generate Doc (Doge)" },

            -- Debugger
            { "<leader>d", group = "Debugger" },
            { "<leader>da", "<cmd>lua require('dap').continue()<cr>", desc = "Continue" },
            { "<leader>db", "<cmd>lua require('dap').toggle_breakpoint()<cr>", desc = "Toggle Breakpoint" },
            { "<leader>dc", "<cmd>lua require('dapui').close()<cr>", desc = "Close UI" },
            { "<leader>dd", "<cmd>lua require('dap').continue()<cr>", desc = "Continue" },
            { "<leader>dh", "<cmd>lua require('dapui').eval()<cr>", desc = "Eval UI" },
            { "<leader>di", "<cmd>lua require('dap').step_into()<cr>", desc = "Step Into" },
            { "<leader>do", "<cmd>lua require('dap').step_out()<cr>", desc = "Step Out" },
            { "<leader>dO", "<cmd>lua require('dap').step_over()<cr>", desc = "Step Over" },
            { "<leader>dr", "<cmd>lua require('dapui').float_element('repl', { enter = true })<cr>", desc = "Repl UI" },
            { "<leader>ds", "<cmd>lua require('dapui').float_element('scopes', { enter = true })<cr>", desc = "Scopes UI" },
            { "<leader>dt", "<cmd>lua require('dap').terminate()<cr>", desc = "Terminate" },
            { "<leader>du", "<cmd>lua require('dapui').open()<cr>", desc = "Open UI" },
            { "<leader>dw", "<cmd>lua require('dapui').float_element('watches', { enter = true })<cr>", desc = "Watches UI" },

            -- Code lens
            { "<leader>C", group = "Code lens" },
            { "<leader>CR", "<cmd>lua vim.lsp.codelens.refresh()<cr>", desc = "Refresh codelens" },
            { "<leader>Cr", "<cmd>lua vim.lsp.codelens.run()<cr>", desc = "Run codelens" },

            -- Database
            { "<leader>D", group = "DatabaseUI" },
            { "<leader>DB", ":DBUIToggle<cr>", desc = "Trigger DBUI" },
            { "<leader>DF", ":DBUIFindBuffer<cr>", desc = "Database find buffer." },
            { "<leader>DR", ":DBUIRenameBuffer<cr>", desc = "Database rename buffer." },
            { "<leader>DL", ":DBUILastQueryInfo<cr>", desc = "Last query info." },

            -- Trouble
            { "<leader>x", group = "Trouble" },
            { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Open trouble" },
            { "<leader>xw", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer diagnostics" },
            { "<leader>xd", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols" },
            { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Loc list" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix" },

            -- LSP Search (using Telescope)
            { "<leader>l", group = "LSP Search" },
            { "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document symbols" },
            { "<leader>lw", "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>", desc = "Workspace symbols" },
            { "<leader>ld", "<cmd>Telescope lsp_definitions<cr>", desc = "Definitions" },
            { "<leader>lr", "<cmd>Telescope lsp_references<cr>", desc = "References" },
            { "<leader>li", "<cmd>Telescope lsp_implementations<cr>", desc = "Implementations" },

            -- Other mappings
            { "<leader>Z", "<cmd>ZenMode<cr>", desc = "Toggle Zen mode" },

            -- Global Shortcuts
            { "<Tab>", "<Cmd>BufferNext<CR>", desc = "Next Buffer" },
            { "<S-Tab>", "<Cmd>BufferPrevious<CR>", desc = "Prev Buffer" },
            { "<S-c>", "<Cmd>BufferClose<CR>", desc = "Close Buffer" },
            { "<S-p>", "<Cmd>BufferPin<CR>", desc = "Pin Buffer" },

            -- Visual mode move lines
            { "K", ":move '<-2<CR>gv-gv", desc = "Move Lines Up", mode = "x" },
            { "J", ":move '>+1<CR>gv-gv", desc = "Move Lines Down", mode = "x" },
        })
    end,
}
