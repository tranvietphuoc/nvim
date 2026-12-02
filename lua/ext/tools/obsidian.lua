return {
    setup = function()
        require("obsidian").setup({
            legacy_commands = false,
            picker = {
                name = "telescope.nvim",
            },
            workspaces = {
                {
                    name = "personal",
                    path = vim.fn.expand("~/Documents/Obsidian Vault"),
                },
            },
            daily_notes = {
                folder = "daily",
            },
            attachments = {
                folder = "attachments",
            },
            -- Global conceallevel is 0 so `` stays visible. Skip the plugin warning.
            ui = {
                ignore_conceal_warn = true,
            },
        })
    end,
}
