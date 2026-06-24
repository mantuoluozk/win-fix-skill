# win-fix-skill

让 AI 编码工具在 Windows 上自动处理平台问题，零配置。

## 安装

直接告诉 Agent：

> 请帮我安装 github.com/mantuoluozk/win-fix-skill

或者手动克隆：

```bash
git clone https://github.com/mantuoluozk/win-fix-skill.git ~/.codex/skills/
```

## 功能

自动处理 Windows 上常见的平台问题：

| 问题类型 | 示例 | 自动修复 |
|---------|------|---------|
| Unix 命令找不到 | `grep`, `find`, `sed`, `awk` | 使用 PowerShell 等价物 |
| 路径问题 | `\` vs `/`，长路径 >260 字符 | 自动转换路径分隔符 |
| 编码问题 | 中文乱码，UTF-8 | 设置 UTF-8 编码 |
| 权限问题 | Access denied | 使用 `icacls` 替代 `chmod` |
| Git 问题 | CRLF/LF，SSH key | 自动配置换行符 |
| Node.js 问题 | Symlink 权限错误 | 提供解决方案 |

## 使用

**无需任何操作！** 安装后，AI 代理会自动：

1. 检测 Windows 环境
2. 识别平台特定问题
3. 自动应用修复
4. 继续执行任务

## 支持的工具

- Claude Code
- MiMo Code
- Open Code
- Cursor
- 其他 AI 编码工具

## 自我进化

遇到新的 Windows 问题时，skill 会自动学习并记录解决方案，确保下次不会重复踩坑。

## 许可证

MIT
