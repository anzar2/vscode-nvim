if vim.g.vscode then
    local vscode = require("vscode") 

    -- Spacebar leader
    vim.g.mapleader = " "
    vim.g.undolevels = 10000
    vim.opt.undofile = true

    -- Share system clipboard
    vim.opt.clipboard = "unnamedplus"

    local keymaps = {
        -- tab identation
        {
            mode   = "v",
            keys   = "<Tab>",
            action = ">gv"
        },
        {
            mode   = "v",
            keys   = "<S-Tab>",
            action = "<gv>"
        },
        -- always copy on new line
        {
            mode   = "n",
            keys   = "p",
            action = ":pu<CR>"
        },
        -- vscode actions
        {
            mode = "n",
            keys = "za",
            action = function ()
                vscode.action("editor.toggleFold")
            end
        },
        {
            mode   = "n",
            keys   = "ff",
            action = function ()
                vscode.action("actions.find")
            end
        },
        {
            mode = "n",
            keys = "<Tab>",
            action = function ()
                vscode.action("workbench.action.nextEditor")
            end
        },
        {
            mode = "n",
            keys = "<S-Tab>",
            action = function ()
                vscode.action("workbench.action.previousEditor")
            end
        },
        {
            mode = "n", keys = "<leader>e",
            action = function()
                vscode.action("workbench.action.toggleSidebarVisibility")
            end
        },
        {
            mode = "n", 
            keys = "<leader>c",
            action = function ()
                vscode.action("workbench.action.closeActiveEditor")
            end
        },
    }

    for _, keymap in ipairs(keymaps) do
        vim.keymap.set(keymap.mode, keymap.keys, keymap.action, {
            remap = false
        })
    end
end
