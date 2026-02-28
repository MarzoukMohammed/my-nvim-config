# 🧠 Neovim Configuration Project
This project provides a comprehensive Neovim configuration, designed to enhance the editing experience with advanced features and customizations. The configuration includes key mappings, plugin configurations, and settings for various aspects of the editor, such as diagnostics, clipboard synchronization, and more. The project aims to provide a tailored editing environment for developers, with a focus on productivity and efficiency.

## 🚀 Features
- Custom key mappings for navigation, editing, and plugin interactions
- Configurations for diagnostics, clipboard synchronization, and other features
- Integration with plugins like `blink`, `lspconfig`, `neoTree`, and `treesitter`
- Advanced syntax highlighting, editing, and navigation capabilities for various programming languages
- Automatic installation of languages for syntax highlighting and other features
- Configurable highlighting and indentation settings

## 🛠️ Tech Stack
* Neovim editor
* `blink` plugin
* `neovim/nvim-lspconfig` plugin
* `nvim-neo-tree/neo-tree.nvim` plugin
* `nvim-treesitter/nvim-treesitter` plugin
* `mason` plugin
* `fidget` plugin
* `nvim-lua/plenary.nvim` plugin
* `MunifTanjim/nui.nvim` plugin
* Lua programming language

## 📦 Installation
To install the configuration, follow these steps:
1. Go to `~/.config` and clone the repositry using `git clone`.
2. Rename the directory to `nvim`.
3. Make sure that the files in this repositry (`init.lua`, `lua/`, ...) are in the `~/.config/nvim directory`.
4. Run the command `nvim` to launch Neovim and Lazy will do the installation for you.

## 💻 Usage
To use the configuration, simply open Neovim and start editing. The custom key mappings and plugin configurations will be available.

## 📂 Project Structure
```markdown
.
├── init.lua
├── lua
│   ├── marzouk
│   │   └── init.lua
│   ├── plugins
│   │   ├── lspconfig.lua
│   │   ├── neoTree.lua
│   │   └── treesitter.lua
│   └── ...
├── ...
```

## 🤝 Contributing
Contributions are welcome! To contribute, please fork the repository, make changes, and submit a pull request.


## 📬 Contact
For questions or issues, please contact me at [marzoukf381@gmail.com](mailto:marzoukf381@gmail.com).
