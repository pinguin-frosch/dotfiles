local letters = { 'a', 's', 'd', 'f', 'q', 'w', 'e', 'r' }
local keys = { '<leader>hm', '<leader>hh', '<leader>hR' }

-- Add keymaps for all file shortcuts to enable lazy loading
for _, letter in ipairs(letters) do
    table.insert(keys, '<leader>h' .. letter)
end

return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = keys,
    config = function()
        local harpoon = require("harpoon")
        harpoon:setup()

        -- Add main shortcuts
        vim.keymap.set("n", "<leader>hm", function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "Open Harpoon Menu" })
        vim.keymap.set("n", "<leader>hh", function()
            harpoon:list():add()
        end, { desc = "Add File To Harpoon" })
        vim.keymap.set('n', '<leader>hR', function()
            local list = harpoon:list()
            for i, _ in ipairs(list.items) do
                harpoon:list():remove_at(i)
            end
        end, { desc = 'Reset Harpoon List' })

        -- Add 8 file shortcuts
        for i, letter in ipairs(letters) do
            vim.keymap.set("n", "<leader>h" .. letter, function()
                harpoon:list():select(i)
            end, { desc = "Open Harpoon File " .. i })
        end
    end
}
