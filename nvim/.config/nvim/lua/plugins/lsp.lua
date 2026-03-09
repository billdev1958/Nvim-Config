return {
    "neovim/nvim-lspconfig",
    config = function()
        
        local keymap = vim.keymap.set

        -- === 1. DEFINICIÓN DE LA LÓGICA POR BUFFER (on_attach) ===
        -- Esta función se define una sola vez y se adjunta a la configuración del servidor.
        local on_attach = function(client, bufnr)
            local opts = { noremap = true, silent = true, buffer = bufnr }

	    keymap("n", "K", vim.lsp.buf.hover, { desc = "LSP: Documentación/Hover", buffer = bufnr })
            -- Keymap de Formato Manual (Tu funcionalidad original)
            keymap("n", "<leader>f", function()
                vim.lsp.buf.format({ async = true })
            end, { desc = "LSP Format Manual", buffer = bufnr })
        end

        -- === 2. DEFINICIÓN DE LA CONFIGURACIÓN DEL SERVIDOR GO (gopls) ===
        
        -- Definimos las opciones que gopls usará. Esto NO ACTIVA el servidor, solo lo configura.
        -- Usamos la API nativa vim.lsp.config
        vim.lsp.config.gopls = {
            on_attach = on_attach, -- Inyectamos nuestros keymaps
            -- Puedes añadir más configuraciones específicas de gopls aquí
        }

        -- === 3. ACTIVACIÓN DEL SERVIDOR (¡La Clave de la Migración!) ===
        
        -- En lugar de llamar a require('lspconfig').gopls.setup({}), 
        -- usamos la función nativa para activarlo en los filetypes correctos.
        vim.lsp.enable('gopls')


        -- === 4. FORMATO AUTOMÁTICO AL GUARDAR ===
        
        -- Este autocmd se aplica globalmente y sigue funcionando como antes.
        vim.api.nvim_create_autocmd("BufWritePre", {
            pattern = "*",
            callback = function()
                vim.lsp.buf.format({ async = false })
            end,
        })
    end,
}
