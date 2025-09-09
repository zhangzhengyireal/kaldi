# 查看仓库更新工具 / Repository Update Viewer

## 概述 / Overview

`view_recent_updates.sh` 是一个用于查看 Kaldi 仓库最近提交记录的实用工具。

`view_recent_updates.sh` is a utility tool for viewing recent commit history of the Kaldi repository.

## 功能特性 / Features

- 🔍 显示最近的提交记录（默认10条）/ Display recent commits (default 10)
- 📊 提供仓库统计信息 / Provide repository statistics  
- 🌐 支持中英文双语显示 / Bilingual display support (Chinese/English)
- 🎨 彩色格式化输出 / Colorized formatted output
- ⚙️ 可配置显示数量 / Configurable number of commits

## 使用方法 / Usage

### 基本使用 / Basic Usage
```bash
# 显示最近10次提交 / Show latest 10 commits
./scripts/view_recent_updates.sh
```

### 自定义数量 / Custom Number
```bash
# 显示最近20次提交 / Show latest 20 commits
./scripts/view_recent_updates.sh 20

# 显示最近5次提交 / Show latest 5 commits  
./scripts/view_recent_updates.sh 5
```

## 输出信息 / Output Information

工具将显示以下信息 / The tool displays the following information:

### 仓库信息 / Repository Information
- 仓库地址 / Repository URL
- 当前分支 / Current branch
- 显示数量 / Number of commits shown

### 每个提交的详细信息 / Detailed Information for Each Commit
- 提交哈希 / Commit hash
- 作者信息 / Author information
- 提交日期 / Commit date
- 提交消息 / Commit message
- 分支信息 / Branch references

### 仓库统计 / Repository Statistics
- 总提交数 / Total commits
- 贡献者数量 / Number of contributors
- 最后提交时间 / Last commit time

## 系统要求 / Requirements

- Git 仓库环境 / Git repository environment
- Bash shell support
- Unix/Linux 系统 / Unix/Linux system

## 文件位置 / File Location

脚本位于：`scripts/view_recent_updates.sh`

Script location: `scripts/view_recent_updates.sh`

## 注意事项 / Notes

- 脚本必须在 git 仓库根目录下运行 / Script must be run from git repository root
- 需要执行权限 / Requires execute permissions
- 支持所有标准的 git 仓库 / Supports all standard git repositories