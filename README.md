# OpenClaw Start

一个用于 Claude Code 的 OpenClaw 网关管理技能，可以自动检查状态并在需要时启动 OpenClaw 网关及钉钉连接器。

## 功能特性

- ✅ **自动状态检查**：检测 OpenClaw 网关、钉钉连接器和代理的运行状态
- 🚀 **智能启动**：当网关未运行时自动启动
- 📊 **可视化输出**：提供清晰的状态仪表板显示
- 🔧 **故障排除**：内置完整的故障排除指南
- 🌐 **中文支持**：全中文界面和文档

## 安装方法

### 方法一：使用 Claude Code 插件安装（推荐）

1. 克隆本仓库到 Claude Code 插件目录：

```bash
# 确保插件目录存在
mkdir -p ~/.claude/plugins/user-plugins

# 克隆仓库
git clone https://github.com/GoodVFX/openclaw-start.git ~/.claude/plugins/user-plugins/openclaw-start
```

2. 重启 Claude Code 或重新加载插件

3. 使用技能：在 Claude Code 中输入 `openclaw-start` 即可

### 方法二：手动安装

1. 下载或克隆本仓库

2. 将文件复制到 Claude Code 插件目录：

```bash
cp -r openclaw-start ~/.claude/plugins/user-plugins/
```

3. 确保脚本有执行权限：

```bash
chmod +x ~/.claude/plugins/user-plugins/openclaw-start/skills/openclaw-start/scripts/*.sh
```

## 使用方法

### 在 Claude Code 中使用

直接告诉 Claude：

- "检查 openclaw 状态"
- "启动 openclaw"
- "openclaw-start"

技能将自动执行以下操作：

1. 检查 OpenClaw 状态
2. 如果网关未运行，自动启动
3. 显示状态仪表板
4. 提供访问地址

### 命令行直接使用脚本

```bash
# 检查状态
~/.claude/plugins/user-plugins/openclaw-start/skills/openclaw-start/scripts/check-status.sh

# 启动网关
~/.claude/plugins/user-plugins/openclaw-start/skills/openclaw-start/scripts/start-gateway.sh
```

## 状态输出示例

```
OpenClaw 状态
┌─────────────┬──────────┐
│ 网关        │ ✅       │
│ 钉钉        │ ✅       │
│ 代理        │ 1 活跃   │
└─────────────┴──────────┘

控制台: http://127.0.0.1:18789/
画布: http://127.0.0.1:18789/__openclaw__/canvas/
```

## 故障排除

### 网关无法启动

**端口 18789 已被占用**
```bash
lsof -i :18789          # 检查端口使用情况
kill -9 <PID>           # 终止进程
```

**查看日志**
```bash
openclaw logs --follow              # 实时日志
tail -f /tmp/openclaw/openclaw-*.log # 日志文件
```

### 钉钉连接问题

**验证钉钉凭据配置**
```bash
openclaw config get channels.dingtalk-connector
```

**确保网络连通性**
```bash
ping open.dingtalk.com
curl -I https://open.dingtalk.com
```

## 系统要求

- 已安装 [OpenClaw](https://github.com/openclaw-org/openclaw)
- 已安装 [Claude Code](https://claude.ai/code)
- Linux/macOS 系统
- Node.js 环境（OpenClaw 依赖）

## 开机自启动（可选）

如需设置 OpenClaw 网关开机自启动：

```bash
openclaw gateway install
systemctl --user enable --now openclaw-gateway.service
```

## 文件结构

```
openclaw-start/
├── README.md                          # 本文档
├── plugin.json                        # 插件配置
└── skills/
    └── openclaw-start/
        ├── SKILL.md                   # 技能文档
        ├── scripts/
        │   ├── check-status.sh        # 状态检查脚本
        │   └── start-gateway.sh       # 网关启动脚本
        └── references/
            └── troubleshooting.md     # 故障排除指南
```

## 常见状态解读

| 网关状态 | 含义 | 操作 |
|---------------|---------|--------|
| `reachable Xms` | 正常运行 | 无需操作 |
| `unreachable (ECONNREFUSED)` | 未运行 | 启动网关 |
| `unreachable (timeout)` | 运行中但无响应 | 检查日志，重启 |

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request！

## 相关链接

- [OpenClaw 官方文档](https://docs.openclaw.ai/)
- [OpenClaw GitHub](https://github.com/openclaw-org/openclaw)
- [Claude Code 文档](https://docs.anthropic.com/claude-code)

## 作者

GoodVFX - [GitHub](https://github.com/GoodVFX)
