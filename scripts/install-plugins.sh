#!/bin/bash
# 原生包管理插件安装脚本
# 使用此脚本安装/更新所有插件

set -e

PACK_DIR="$HOME/.local/share/nvim/pack/vendor"
mkdir -p "$PACK_DIR/start" "$PACK_DIR/opt"

# 插件列表 (格式: owner/repo:branch:commit:lazy)
# lazy=1 表示放入 opt 目录按需加载
plugins=(
  "CRAG666/code_runner.nvim:main::1"
  "echasnovski/mini.icons:main::0"
  "MunifTanjim/nui.nvim:main::1"
  "windwp/nvim-autopairs:master::1"
  "akinsho/toggleterm.nvim:main::1"
  "kylechui/nvim-surround:main::1"
  "folke/tokyonight.nvim:main::0"
)

echo "Installing plugins to $PACK_DIR..."

for plugin_spec in "${plugins[@]}"; do
  IFS=':' read -r repo branch commit lazy <<< "$plugin_spec"
  plugin_name="${repo##*/}"
  
  if [ "$lazy" = "1" ]; then
    target_dir="$PACK_DIR/opt/$plugin_name"
  else
    target_dir="$PACK_DIR/start/$plugin_name"
  fi
  
  if [ ! -d "$target_dir" ]; then
    echo "Cloning $repo..."
    git clone --filter=blob:none --quiet "https://github.com/$repo.git" "$target_dir"
    if [ -n "$branch" ]; then
      git -C "$target_dir" checkout "$branch" --quiet
    fi
    if [ -n "$commit" ]; then
      git -C "$target_dir" checkout "$commit" --quiet
    fi
  else
    echo "Updating $plugin_name..."
    git -C "$target_dir" pull --quiet
  fi
done

echo "Done! Plugins installed to $PACK_DIR"
