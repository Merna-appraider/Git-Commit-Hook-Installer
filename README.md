# 🔧 Git Commit Hook Installer

A simple tool to install commit message validation hooks across your Git repositories.

---

## 📋 What Does This Do?

This tool installs a **commit-msg hook** in your Git repositories that enforces this format:

```
[JIRA-123] type(scope): description
```

### ✅ Valid Examples:
- `[SWQ-123] feat: add user authentication`
- `[IPFSW-456] fix(api): resolve null pointer exception`
- `[HBC-789] docs: update README`

### ❌ Invalid Examples:
- `feat: add feature` ← Missing JIRA ticket
- `added new feature` ← Wrong format entirely

---

## 🚀 Quick Start (3 Steps)

### Step 1: Configure Your Repositories

Open `config.json` in any text editor (Notepad, VS Code, etc.) and update it:

```json
{
  "glob_path": "D:\\your-projects-folder",
  "repositories": [
    "repo-name-1",
    "repo-name-2",
    {
      "name": "repo-with-submodules",
      "submodules": ["submodule-name"]
    }
  ]
}
```

**Configuration Options:**

| Field | Description | Example |
|-------|-------------|---------|
| `glob_path` | Parent folder containing your repos | `"D:\\projects"` |
| `repositories` | List of repository folder names | `["my-repo", "another-repo"]` |
| `submodules` | (Optional) Git submodules to include | `["sub1", "sub2"]` |

### Step 2: Install the Hooks

**Double-click** `install-hooks.bat`

> **Prerequisite:** Python 3.6+ must be installed. [Download Python](https://www.python.org/downloads/)

You should see output like:
```
Repository: my-repo
  [main] ✓ commit-msg

SUCCESS: Hooks installed in X/X locations.
```

### Step 3: Done! 🎉

Now when you commit in any configured repository, your commit message will be validated.

---

## 🗑️ Uninstalling

To remove the hooks, **double-click** `uninstall-hooks.bat`

---

## 📝 Commit Message Format

### Required Format:
```
[JIRA-123] type(scope): description
```

### Allowed Types:

| Type | Description |
|------|-------------|
| `feat` | A new feature |
| `fix` | A bug fix |
| `docs` | Documentation changes |
| `style` | Code style/formatting |
| `refactor` | Code refactoring |
| `perf` | Performance improvements |
| `test` | Adding/fixing tests |
| `chore` | Maintenance tasks |
| `revert` | Reverting changes |

### Examples:

**Simple commit:**
```
[SWQ-123] feat: add login page
```

**With scope:**
```
[IPFSW-456] fix(api): handle null response
```

**Revert commit (no JIRA required):**
```
revert: [SWQ-123] feat: add login page
```

**Multi-line commit with body (blank line after header is required):**
```
[SWQ-456] fix(api): resolve null pointer exception

The API was throwing a null pointer exception when the user
object was not properly initialized. Added null checks and
default values to prevent this issue.
```

**Multi-line commit with body and footer:**
```
[HBC-789] feat(auth): implement OAuth2 login

Added OAuth2 authentication flow with support for Google
and Microsoft providers. This replaces the legacy login system.

BREAKING CHANGE: Old session tokens are no longer valid.
Refs: #123, #456
```

> ⚠️ **Important:** Multi-line commits **must** have a blank line between the header and the body. Commits without this blank line will be rejected.

---

## ⚙️ Requirements

| Requirement | Details |
|-------------|---------|
| **Python** | 3.6 or higher ([Download](https://www.python.org/downloads/)) |
| **Git** | Git for Windows (includes Git Bash) |
| **OS** | Windows 10 / 11 |

> **Check your Python version:** Open a terminal and run `python --version`

---

## ❓ Troubleshooting

### "Python is not installed or not in PATH"
- Install Python from [python.org](https://www.python.org/downloads/)
- During installation, check **"Add Python to PATH"**
- If already installed, add it to PATH manually

### "Repository not found"
- Check that your `glob_path` is correct
- Ensure the repository folder names match exactly (case-sensitive)

### "Not a git repository"
- Make sure the folder has a `.git` directory
- Run `git init` if it's a new project

### Hook not working?
- Check that the file exists: `<repo>/.git/hooks/commit-msg`
- On Windows, ensure Git Bash is installed (comes with Git for Windows)

---

## 📁 Files in This Package

```
CommitHookInstaller/
├── README.md              ← You are here
├── config.json            ← Edit this file
├── install-hooks.bat      ← Run to install
├── uninstall-hooks.bat    ← Run to uninstall
└── hook-installer.pyz     ← The tool (runs with Python)
```

---

## 💡 Tips

1. **Merge commits** are automatically skipped (no validation)
2. **Revert commits** starting with `revert:` or `Revert ` are allowed without JIRA
3. Any **uppercase JIRA key** works: `ABC-123`, `XYZ-999`, `PROJECT-1`
4. Works with **any Python version** from 3.6 to 3.13+
5. **No pip install** needed — zero external dependencies

---

**Version:** 1.0.0  
**Questions?** Contact Merna.Saleh@appraid-tech.com or mostafa.hussien@appraid-tech.com
