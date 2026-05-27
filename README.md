# Claude Code Skills

自定义 Claude Code Skills 集合，提升开发效率。

## Skills

### 1. auto-dev (全自动开发助手)

7 阶段自动化开发流水线：
- 自动检测 → 自动诊断 → 自动规划 → 自动实现 → 自动验证 → 自动审查 → 自动报告

触发词：`帮我开发`、`实现这个功能`、`全自动开发`

### 2. code-check (全面代码审计)

5 维度代码审计：
- 代码质量、安全漏洞、性能问题、测试覆盖、最佳实践

触发词：`检查代码`、`代码审计`、`/check`、`/audit`

### 3. session-code-check.sh (会话结束自检脚本)

会话结束时自动检查本次修改的代码：
- 文件变更检测
- 代码质量检查
- 安全检查
- 语法检查

## 安装

### Skills

将 `auto-dev` 和 `code-check` 目录复制到 `~/.claude/skills/`：

```bash
cp -r auto-dev ~/.claude/skills/
cp -r code-check ~/.claude/skills/
```

### 自检脚本

将 `session-code-check.sh` 复制到 `~/.claude/scripts/`：

```bash
mkdir -p ~/.claude/scripts
cp session-code-check.sh ~/.claude/scripts/
chmod +x ~/.claude/scripts/session-code-check.sh
```

然后在 `~/.claude/settings.json` 中添加 Stop hook：

```json
{
  "hooks": {
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "bash ~/.claude/scripts/session-code-check.sh",
            "timeout": 30,
            "statusMessage": "会话结束代码自检中..."
          }
        ]
      }
    ]
  }
}
```

## 使用

### auto-dev

```
帮我给博客添加一个搜索功能
帮我修复首页加载慢的问题
帮我重构 API 层
```

### code-check

```
/check
检查代码
代码审计
```

### session-code-check

会话结束时自动运行，无需手动触发。

## License

MIT
