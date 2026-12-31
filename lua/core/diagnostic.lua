local signs = {
    [vim.diagnostic.severity.ERROR] = "󰅚",
    [vim.diagnostic.severity.WARN] = "󰀪",
    [vim.diagnostic.severity.INFO] = "󰋽",
    [vim.diagnostic.severity.HINT] = "󰌶",
}

vim.diagnostic.config({
    signs = {
        text = signs,
    },
    virtual_text = true,
    underline = true,
    severity_sort = true,
    float = {
        border = "rounded",
        source = "if_many",
        header = "",
        prefix = "",
    },
})
