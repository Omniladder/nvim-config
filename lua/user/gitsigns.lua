local gitsigns = require("gitsigns")

gitsigns.setup({
  on_attach = function(bufnr)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, {
        buffer = bufnr,
        desc = "Git: " .. desc,
        silent = true,
      })
    end

    -- Hunk navigation
    map("n", "<leader>G]", function()
      gitsigns.nav_hunk("next")
    end, "Next hunk")
    map("n", "<leader>G[", function()
      gitsigns.nav_hunk("prev")
    end, "Previous hunk")
    map("n", "<leader>Gf", function()
      gitsigns.nav_hunk("first")
    end, "First hunk")
    map("n", "<leader>Gl", function()
      gitsigns.nav_hunk("last")
    end, "Last hunk")

    -- Stage and reset changes
    map("n", "<leader>Gs", gitsigns.stage_hunk, "Stage hunk")
    map("v", "<leader>Gs", function()
      gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Stage selected hunk")
    map("n", "<leader>Gr", gitsigns.reset_hunk, "Reset hunk")
    map("v", "<leader>Gr", function()
      gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
    end, "Reset selected hunk")
    map("n", "<leader>GS", gitsigns.stage_buffer, "Stage buffer")
    map("n", "<leader>GR", gitsigns.reset_buffer, "Reset buffer")
    map("n", "<leader>Gu", gitsigns.undo_stage_hunk, "Undo stage hunk")

    -- Inspect changes
    map("n", "<leader>Gp", gitsigns.preview_hunk, "Preview hunk")
    map("n", "<leader>GP", gitsigns.preview_hunk_inline, "Preview hunk inline")
    map("n", "<leader>Gb", function()
      gitsigns.blame_line({ full = true })
    end, "Blame line")
    map("n", "<leader>GB", gitsigns.blame, "Blame buffer")
    map("n", "<leader>Gd", gitsigns.diffthis, "Diff against index")
    map("n", "<leader>GD", function()
      gitsigns.diffthis("~")
    end, "Diff against last commit")
    map("n", "<leader>Gq", gitsigns.setqflist, "Buffer hunks in quickfix")
    map("n", "<leader>GQ", function()
      gitsigns.setqflist("all")
    end, "Repository hunks in quickfix")

    -- Display toggles
    map("n", "<leader>Gtb", gitsigns.toggle_current_line_blame, "Toggle line blame")
    map("n", "<leader>Gtd", gitsigns.toggle_deleted, "Toggle deleted lines")
    map("n", "<leader>Gtl", gitsigns.toggle_linehl, "Toggle line highlights")
    map("n", "<leader>Gtw", gitsigns.toggle_word_diff, "Toggle word diff")
  end,
})
