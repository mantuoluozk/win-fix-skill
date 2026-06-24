# Win Fix Skill

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Windows-blue.svg)](https://github.com/mantuoluozk/win-fix-skill)
[![AI Agents](https://img.shields.io/badge/AI%20Agents-Claude%20%7C%20MiMo%20%7C%20OpenCode-brightgreen.svg)](https://github.com/mantuoluozk/win-fix-skill)

> 🚀 让 AI 编码工具在 Windows 上第一次就成功执行，告别踩坑

## 问题背景

在 Windows 上使用 AI 编码工具（如 Claude Code、MiMo Code、Open Code）时，经常会遇到：

- ❌ Unix 命令找不到（grep, find, sed, awk）
- ❌ 路径分隔符问题（`\` vs `/`）
- ❌ 中文乱码和编码问题
- ❌ 权限错误（chmod 不可用）
- ❌ 换行符问题（CRLF vs LF）
- ❌ 长路径限制（>260字符）
- ❌ PowerShell 执行策略限制

**这个 skill 让 AI 代理第一次就能成功执行，不再走弯路。**

## ✨ 特性

- 🤖 **自动触发** - 无需手动配置，遇到 Windows 问题自动激活
- 🔧 **智能修复** - 自动识别问题类型并提供解决方案
- 📝 **Unix 命令映射** - 完整的 Unix → PowerShell 命令对照表
- 🛠️ **工具替代** - grep/find/sed 等工具的 Windows 原生替代方案
- 📁 **路径处理** - 自动处理正反斜杠、长路径问题
- 🌐 **编码支持** - UTF-8、BOM、中文乱码完整解决方案
- 🔐 **权限管理** - icacls 替代 chmod，权限问题一键解决
- 🔄 **自我进化** - 自动学习新问题，持续改进知识库

## 🛠️ 支持的 AI 工具

| 工具 | 支持状态 |
|------|---------|
| Claude Code | ✅ 完全支持 |
| MiMo Code | ✅ 完全支持 |
| Open Code | ✅ 完全支持 |
| Cursor | ✅ 基础支持 |
| Copilot | ✅ 基础支持 |
| 其他 AI 编码工具 | ✅ 通用兼容 |

## 📦 安装

### 方法 1：Git 克隆（推荐）

```bash
# 克隆到 skill 目录
git clone https://github.com/mantuoluozk/win-fix-skill.git ~/.codex/skills/

# 或者克隆到指定目录
git clone https://github.com/mantuoluozk/win-fix-skill.git C:\path\to\skills\win-fix-skill
```

### 方法 2：下载 ZIP

1. 访问 https://github.com/mantuoluozk/win-fix-skill
2. 点击 Code → Download ZIP
3. 解压到 skill 目录

### 方法 3：手动复制

将整个 `win-fix-skill` 文件夹复制到你的 skill 目录。

## 🚀 使用方法

**无需任何手动操作！** 安装后，AI 代理会自动：

1. 检测 Windows 环境
2. 识别平台特定问题
3. 自动应用修复
4. 继续执行任务

### 示例 1：Unix 命令自动修复

**用户说**："在 src 目录中搜索所有 .ts 文件"

**没有这个 skill 时：**
```bash
find src -name "*.ts"  # ❌ 失败：'find' is not recognized
```

**有这个 skill 时：**
AI 自动知道使用：
```powershell
Get-ChildItem -Recurse -Path src -Filter "*.ts"  # ✅ 成功
```

### 示例 2：编码问题自动修复

**用户说**："读取这个 markdown 文件"

**没有这个 skill 时：**
```bash
cat readme.md  # ❌ 输出乱码
```

**有这个 skill 时：**
AI 自动知道使用：
```powershell
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Get-Content readme.md -Encoding UTF8  # ✅ 正确显示中文
```

### 示例 3：路径问题自动修复

**用户说**："复制这个文件到另一个目录"

**没有这个 skill 时：**
```bash
cp file.txt /new/path/  # ❌ 路径错误
```

**有这个 skill 时：**
AI 自动知道使用：
```powershell
Copy-Item "file.txt" "C:\new\path\file.txt"  # ✅ 成功
```

## 📁 目录结构

```
win-fix-skill/
├── README.md                      # 本文件
├── SKILL.md                       # 核心指南（AI 代理读取）
├── LICENSE                        # MIT 许可证
├── .gitignore                     # Git 忽略文件
├── agents/
│   └── openai.yaml               # UI 元数据
├── scripts/
│   ├── diagnose.ps1              # 完整环境诊断（PowerShell）
│   ├── diagnose.cmd              # 完整环境诊断（CMD 替代）
│   ├── env-check.ps1             # 快速环境检查（PowerShell）
│   ├── env-check.cmd             # 快速环境检查（CMD 替代）
│   └── evolve.ps1                # 自我进化脚本（记录新问题）
└── references/
    ├── common-errors.md          # 常见 Windows 错误解决方案
    └── powershell-cheatsheet.md  # PowerShell 完整速查表
```

## 🔧 核心功能详解

### Shell 兼容性

```powershell
# Unix 命令 → PowerShell 等价物
ls → Get-ChildItem
grep → Select-String
find → Get-ChildItem -Recurse
cat → Get-Content
sed → (Get-Content) -replace
awk → ForEach-Object + -split
curl → Invoke-WebRequest
chmod → icacls
```

### 路径处理

```typescript
// 自动路径转换
function normalizePath(p: string): string {
  return process.platform === 'win32' 
    ? p.replace(/\//g, '\\')
    : p.replace(/\\/g, '/');
}

// 长路径支持
const longPath = "\\?\C:\very\long\path"
```

### 编码问题

```powershell
# 设置 UTF-8 编码
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
chcp 65001

# 读取文件时指定编码
Get-Content -Path "file.txt" -Encoding UTF8
```

### 权限管理

```powershell
# 检查权限
icacls "C:\path\to\file"

# 授予完全控制
icacls "C:\path\to\file" /grant "Everyone:(OI)(CI)F"

# 获取所有权
takeown /F "C:\path\to\file"
```

## 🧬 自我进化系统

这个 skill 具有**自我进化机制**，能够自动学习新的 Windows 特定问题。

### 工作原理

```
用户遇到新的 Windows 问题
    ↓
AI 代理检测到问题未在知识库中
    ↓
使用 evolve.ps1 自动记录问题
    ↓
问题被添加到 common-errors.md
    ↓
下次遇到类似问题 → AI 知道解决方案
```

### 手动记录新问题

```powershell
# 进入 skill 目录
cd C:\Users\zhengke\.codex\skills\win-fix-skill

# 记录新的 shell 命令问题
.\scripts\evolve.ps1 `
  -ErrorType "shell" `
  -Command "grep -r 'pattern' src/" `
  -ErrorMessage "'grep' is not recognized" `
  -Solution "Get-ChildItem -Recurse -Path src | Select-String -Pattern 'pattern'" `
  -Example "在所有 .ts 文件中搜索 'function'"
```

### 错误类型

| 类型 | 说明 | 示例 |
|------|------|------|
| `shell` | Unix 命令找不到 | grep, find, sed, awk |
| `path` | 路径分隔符问题 | `\` vs `/`，长路径 |
| `encoding` | 字符编码问题 | 中文乱码，BOM 问题 |
| `permission` | 权限被拒绝 | chmod，文件锁定 |
| `network` | 网络连接问题 | curl，SSL 错误 |
| `tool` | 工具特定问题 | Node.js，npm，git |
| `other` | 其他问题 | 环境变量等 |

## 🤝 贡献

欢迎贡献！请遵循以下步骤：

1. Fork 本仓库
2. 创建你的分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 创建一个 Pull Request

### 贡献内容

- 🐛 报告 Bug
- 💡 提出新功能
- 📝 改进文档
- 🧪 添加测试用例
- 🌍 翻译成其他语言

## 📋 更新日志

### [1.0.0] - 2024-06-24

#### 新增
- 完整的环境诊断脚本
- Unix → PowerShell 命令映射表
- 常见错误解决方案
- PowerShell 完整速查表
- 自我进化机制
- 支持 Claude Code、MiMo Code、Open Code

## 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

## 🙏 致谢

- 感谢所有在 Windows 上使用 AI 编码工具的开发者
- 感谢 Claude Code、MiMo Code、Open Code 团队的努力
- 感谢社区的反馈和贡献

---

**遇到问题？** 查看 [常见错误解决方案](references/common-errors.md) 或提交 [Issue](https://github.com/mantuoluozk/win-fix-skill/issues)
