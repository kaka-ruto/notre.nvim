# notre.nvim

Structure your thoughts by time — a minimal, Git-backed note system for Neovim.

## 🌟 Features

- **Hierarchical Structure**: `Year/Quarter/Month/Week/Day.md`
- **Auto-creation**: Missing folders and files are created automatically on Neovim start (where configured).
- **Templates**: Dynamic templates for all levels with variable substitution (`{{date}}`, `{{day}}`, etc.).
- **Git Integration**: Auto-commit on save/exit/interval and auto-push capabilities.
- **Navigation**: Intuitive commands and keymaps for jumping between dates and periods.
- **Telescope**: Built-in picker to fuzzy find across your entire archive.
- **Index Generation**: Automatic generation of `index.md` files for period folders.
- **Quick Capture**: Append thoughts to notes via a simple prompt without switching buffers.

---

## 🚀 Getting Started

Follow these steps to get `notre.nvim` up and running in minutes.

### 1. Installation

Using [lazy.nvim](https://github.com/folke/lazy.nvim):

#### From GitHub

```lua
{
    'kaka-ruto/notre.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        require('notre').setup({
            root = "~/notes", -- Your notes directory
        })
    end
}
```

#### For Local Development

If you are contributing or using a local clone:

```lua
{
    dir = '~/Code/lua/notre.nvim',
    name = 'notre.nvim',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
        require('notre').setup({
            root = "~/notes",
        })
    end
}
```

### 2. Git Synchronization (Recommended)

`notre.nvim` shines when backed by Git.

1. **Initialize**: Run `:NotreGitInit` inside Neovim. This creates a repo in your `root` directory.
2. **Add Remote**: Open a terminal in your notes directory and link it to a private GitHub/GitLab repo:
   ```bash
   cd ~/notes
   git remote add origin git@github.com:youruser/your-notes-repo.git
   git push -u origin master
   ```
3. **Automate**: By default, the plugin will commit every time you save a note (`on_save`) and try to push immediately.

### 3. Daily Usage & Commands

Once installed, start using these core commands:

- `:Notre` — Open today's note.
- `:Notre yesterday` / `:Notre tomorrow` — Jump relatively.
- `:Notre 2024-12-15` — Jump to a specific date.
- `:Notre week` / `month` — Open the current period note.
- `:NotreCapture` — Type a quick thought and it appends to today's note with a timestamp.
- `:NotrePick` — Fuzzy search all your notes with Telescope.

#### Default Keymaps

- `]d` — Go to next existing daily note.
- `[d` — Go to previous existing daily note.

### 4. Configuration & Customization

Customize the structure, naming, and templates in your `setup` call:

```lua
require('notre').setup({
  root = "~/notes",
  structure = { "year", "quarter", "month", "week", "day" },

  -- Customize folder/file names
  formats = {
    day = "%d-%A",     -- e.g. "18-Wednesday"
    week = "W%V",      -- e.g. "W51"
    quarter = "Q%q",   -- e.g. "Q4" (Custom %q support)
  },

  -- Which levels are created automatically
  auto_create = {
    day = "manual",    -- Create when you first run :Notre or NotreCreate
    week = "auto",     -- Created in background on Neovim start
  },

  -- Templates (string or file path)
  templates = {
    day = "# {{title}}\n\n- [ ] Morning Routine\n- [ ] ",
    week = "# {{year}} - Week {{week}}\n\n## Goals\n",
  },

  git = {
    auto_commit = "on_save", -- Options: "on_save", "on_exit", "interval", "manual"
    commit_interval = 30,    -- Used if auto_commit is "interval"
  }
})
```

---

## 🎨 Extensions

### Statusline

Add the current note context to your statusline:

```lua
-- Returns e.g. "W51 | December | Q4 | 2025"
require('notre').status()
```

### Index Generation

Keep your folders organized with summary files:

- `:NotreIndex` — Generates `index.md` in your period folders with links to all sub-folders/files.

---

## 🛠️ Development

We use `plenary.test` for our test suite. To run tests locally:

```bash
./scripts/test.sh
```
