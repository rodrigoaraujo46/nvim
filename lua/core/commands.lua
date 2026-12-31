vim.cmd([[command! DiffOrig vert new | r # | 0d_ | diffthis | wincmd p | diffthis]])
