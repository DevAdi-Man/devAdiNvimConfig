# 🔧 Git Keybindings - ToadSage Neovim Config

Welcome to the comprehensive Git keybindings reference for your ToadSage Neovim setup!

---

## 📋 Quick Reference

| leader = space |

---

## 🚀 Core Git Operations

| Mode | Keybinding | Command | Description | Usage |
|------|------------|---------|-------------|-------|
| `n` | `<leader>gs` | `:Git` | Open Git status window (Fugitive) | `Space + gs` |
| `n` (in status) | `<leader>gp` | `:Git push` | Push current branch to remote | `Space + gp` (in status window) |
| `n` (in status) | `<leader>gc` | `:Git commit` | Commit staged changes | `Space + gc` (in status window) |
| `n` | `<leader>P` | `:Git pull --rebase` | Pull with rebase from remote | `Space + P` |
| `n` | `<leader>t` | `:Git push -u origin` | Push to origin and set upstream | `Space + t` |

---

## 📁 Staging & Unstaging Operations

| Mode | Keybinding | Command | Description | Usage |
|------|------------|---------|-------------|-------|
| `n` (in status) | `s` | Stage file/hunk | Stage file under cursor | Press `s` on file in status window |
| `n` (in status) | `u` | Unstage file/hunk | Unstage file under cursor | Press `u` on file in status window |
| `n` (in status) | `X` | Discard changes | Discard changes in file | Press `X` on file in status window |
| `n` (in status) | `=` | Toggle diff | Show/hide diff for file | Press `=` on file in status window |
| `n` (in status) | `-` | Stage/unstage | Toggle stage/unstage | Press `-` on file in status window |
| `n` (in status) | `>` | Stage all | Stage all unstaged files | Press `>` in status window |
| `n` (in status) | `<` | Unstage all | Unstage all staged files | Press `<` in status window |

---

## 🔍 Git File Navigation

| Mode | Keybinding | Command | Description | Usage |
|------|------------|---------|-------------|-------|
| `n` | `<C-p>` | `git_files()` | Search Git-tracked files (Telescope) | `Ctrl + p` |

---

## 🎯 GitSigns Hunk Operations (Available but need keybindings)

| Mode | Keybinding | Command | Description | Usage |
|------|------------|---------|-------------|-------|
| `n` | `]c` | Next hunk | Jump to next changed hunk | `]c` |
| `n` | `[c` | Previous hunk | Jump to previous changed hunk | `[c` |
| `n` | `<leader>hs` | Stage hunk | Stage current hunk | `Space + hs` |
| `n` | `<leader>hr` | Reset hunk | Reset current hunk | `Space + hr` |
| `n` | `<leader>hu` | Undo stage hunk | Undo hunk staging | `Space + hu` |
| `n` | `<leader>hp` | Preview hunk | Preview hunk changes | `Space + hp` |
| `n` | `<leader>hb` | Blame line | Show blame for current line | `Space + hb` |
| `v` | `<leader>hs` | Stage selection | Stage selected lines | `Space + hs` in visual mode |
| `v` | `<leader>hr` | Reset selection | Reset selected lines | `Space + hr` in visual mode |

---

## ⚔️ Merge Conflict Resolution

| Mode | Keybinding | Command | Description | Usage |
|------|------------|---------|-------------|-------|
| `n` | `gu` | `:diffget //2` | Accept left side changes (HEAD) | `gu` |
| `n` | `gh` | `:diffget //3` | Accept right side changes (incoming) | `gh` |

---

## 💡 Workflow Tips

### Basic Git Workflow:
1. **Check status**: `Space + gs`
2. **Stage files**:
   - Use `s` key on files in status window (individual files)
   - Use `>` to stage all files at once
   - Use `-` to toggle stage/unstage
3. **Unstage files**:
   - Use `u` key on files in status window (individual files)
   - Use `<` to unstage all files at once
4. **Commit**: `Space + gc` (in status window)
5. **Push**: `Space + gp` (in status window)

### Staging Specific Changes (Hunks):
1. **Navigate hunks**: `]c` (next) / `[c` (previous)
2. **Preview hunk**: `Space + hp`
3. **Stage hunk**: `Space + hs`
4. **Reset hunk**: `Space + hr`
5. **Undo stage hunk**: `Space + hu`

### Quick File Search:
- **Git files only**: `Ctrl + p` (faster than regular file search)
- **All files**: `Space + pf`

### Merge Conflicts:
1. Open conflicted file
2. Use `gu` for left side (your changes)
3. Use `gh` for right side (incoming changes)
4. Save and commit

---

## 🔗 Related Commands

These keybindings work best with:
- **Fugitive.vim** - Git integration
- **Telescope.nvim** - File searching
- **Trouble.nvim** - Error/diagnostic navigation

---

## 📚 Additional Git Commands (Available but not bound to keys)

### 🔥 Fugitive Commands
```vim
:Git add .                    " Stage all files
:Git add %                    " Stage current file
:Git commit                   " Open commit editor
:Git commit -m "message"      " Commit with inline message
:Git commit --amend           " Amend last commit
:Git log                      " View commit history
:Git log --oneline            " Compact log view
:Git blame                    " Show blame annotations
:Git diff                     " Show unstaged changes
:Git diff --cached            " Show staged changes
:Git diff HEAD~1              " Compare with previous commit
:Git show                     " Show last commit details
:Git branch                   " List branches
:Git branch <name>            " Create new branch
:Git checkout <branch>        " Switch branch
:Git checkout -b <branch>     " Create and switch to new branch
:Git merge <branch>           " Merge branch
:Git rebase <branch>          " Rebase onto branch
:Git stash                    " Stash changes
:Git stash pop                " Apply stashed changes
:Git reset HEAD~1             " Undo last commit (keep changes)
:Git reset --hard HEAD~1      " Undo last commit (discard changes)
:Git cherry-pick <commit>     " Apply specific commit
:Git tag <tagname>            " Create tag
:Git remote -v                " Show remotes
:Git fetch                    " Fetch from remote
:Git clean -fd                " Remove untracked files
```

### 🎯 GitSigns Commands (Available through gitsigns.nvim)
```vim
:Gitsigns toggle_signs        " Toggle git signs in gutter
:Gitsigns toggle_linehl       " Toggle line highlighting
:Gitsigns toggle_word_diff    " Toggle word diff
:Gitsigns blame_line          " Show blame for current line
:Gitsigns preview_hunk        " Preview hunk changes
:Gitsigns reset_hunk          " Reset current hunk
:Gitsigns stage_hunk          " Stage current hunk
:Gitsigns undo_stage_hunk     " Undo hunk staging
:Gitsigns next_hunk           " Jump to next hunk
:Gitsigns prev_hunk           " Jump to previous hunk
```

### 🚀 Advanced Git Workflows
```vim
" Interactive rebase
:Git rebase -i HEAD~3

" View file history
:Git log --follow -- %

" Search in commit messages
:Git log --grep="pattern"

" Show changes by author
:Git log --author="name"

" View branch graph
:Git log --graph --oneline --all

" Compare branches
:Git diff branch1..branch2

" Show files changed in commit
:Git show --name-only <commit>
```

---

## 🎯 Pro Tips

- Use `Space + gs` as your starting point for most Git operations
- `Ctrl + p` is faster than file explorer for Git repos
- Learn the Fugitive status window shortcuts (`s` to stage, `u` to unstage)
- Use `cc` for quick commits instead of typing `:Git commit`
- **GitSigns** shows changes in the gutter automatically
- Use `:Git` followed by any git command for full Git functionality
- Fugitive status window shortcuts:
  - `s` = stage file/hunk
  - `u` = unstage file/hunk
  - `X` = discard changes
  - `=` = toggle diff
  - `cc` = commit
  - `ca` = amend commit
  - `dd` = diff
  - `dv` = vertical diff

## 🔧 Suggested Additional Keybindings

You can add these to your config for even better Git workflow:

### Add to your gitSign.lua for hunk operations:
```lua
return {
    {
        "tpope/vim-fugitive",
    },
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                on_attach = function(bufnr)
                    local gs = package.loaded.gitsigns

                    local function map(mode, l, r, opts)
                        opts = opts or {}
                        opts.buffer = bufnr

| `n`          | `cc`                     | `:Git.create_commit`                            | Commit staged changes                     | Git buffer               |
                      vim.keymap.set(mode, l, r, opts)
                    end

                    -- Navigation
                    map('n', ']c', function()
                        if vim.wo.diff then return ']c' end
                        vim.schedule(function() gs.next_hunk() end)
                        return '<Ignore>'
                    end, {expr=true, desc = "Next hunk"})

                    map('n', '[c', function()
                        if vim.wo.diff then return '[c' end
                        vim.schedule(function() gs.prev_hunk() end)
                        return '<Ignore>'
                    end, {expr=true, desc = "Previous hunk"})

                    -- Actions
                    map('n', '<leader>hs', gs.stage_hunk, {desc = "Stage hunk"})
                    map('n', '<leader>hr', gs.reset_hunk, {desc = "Reset hunk"})
                    map('v', '<leader>hs', function() gs.stage_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {desc = "Stage selection"})
                    map('v', '<leader>hr', function() gs.reset_hunk {vim.fn.line('.'), vim.fn.line('v')} end, {desc = "Reset selection"})
                    map('n', '<leader>hS', gs.stage_buffer, {desc = "Stage buffer"})
                    map('n', '<leader>hu', gs.undo_stage_hunk, {desc = "Undo stage hunk"})
                    map('n', '<leader>hR', gs.reset_buffer, {desc = "Reset buffer"})
                    map('n', '<leader>hp', gs.preview_hunk, {desc = "Preview hunk"})
                    map('n', '<leader>hb', function() gs.blame_line{full=true} end, {desc = "Blame line"})
                    map('n', '<leader>tb', gs.toggle_current_line_blame, {desc = "Toggle line blame"})
                    map('n', '<leader>hd', gs.diffthis, {desc = "Diff this"})
                    map('n', '<leader>hD', function() gs.diffthis('~') end, {desc = "Diff this ~"})
                    map('n', '<leader>td', gs.toggle_deleted, {desc = "Toggle deleted"})
                end
            })
        end,
    },
}
```

### Add to your remaps.lua for additional Git commands:
```lua
-- Git blame
vim.keymap.set("n", "<leader>gb", ":Git blame<CR>", { desc = "Git blame" })
-- Git log
vim.keymap.set("n", "<leader>gl", ":Git log --oneline<CR>", { desc = "Git log" })
-- Git diff
vim.keymap.set("n", "<leader>gd", ":Git diff<CR>", { desc = "Git diff" })
-- Git add all
vim.keymap.set("n", "<leader>ga", ":Git add .<CR>", { desc = "Git add all" })
-- Git add current file
vim.keymap.set("n", "<leader>gA", ":Git add %<CR>", { desc = "Git add current file" })
```

---

Happy Git-ing with Neovim! 🚀
