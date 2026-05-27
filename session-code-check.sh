#!/bin/bash
# 会话结束时自动代码自检脚本

echo "=== 会话结束代码自检 ==="

# 检查是否在 git 仓库中
if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "非 git 仓库，跳过自检"
    exit 0
fi

# 获取本次会话修改的文件
CHANGED=$(git diff --name-only 2>/dev/null)
STAGED=$(git diff --cached --name-only 2>/dev/null)
ALL=$(echo -e "$CHANGED\n$STAGED" | sort -u | grep -v '^$')

if [ -z "$ALL" ]; then
    echo "本次会话无文件修改，跳过自检"
    exit 0
fi

echo "修改的文件:"
echo "$ALL"
echo ""

# 代码质量检查
echo "--- 代码质量检查 ---"
echo "$ALL" | while read f; do
    if [ -f "$f" ]; then
        LINES=$(wc -l < "$f" 2>/dev/null)
        if [ "$LINES" -gt 800 ]; then
            echo "⚠ $f: $LINES 行（超过 800 行建议拆分）"
        fi
    fi
done
echo ""

# 安全检查
echo "--- 安全检查 ---"
echo "$ALL" | while read f; do
    if [ -f "$f" ]; then
        # 检查硬编码密钥
        MATCHES=$(grep -n -i 'password\|secret\|token\|api_key\|apikey' "$f" 2>/dev/null | head -3)
        if [ -n "$MATCHES" ]; then
            echo "⚠ $f 发现潜在敏感信息:"
            echo "$MATCHES"
        fi
    fi
done
echo ""

# 语法检查
echo "--- 语法检查 ---"
echo "$ALL" | while read f; do
    if [ -f "$f" ]; then
        case "$f" in
            *.js|*.jsx|*.ts|*.tsx)
                if command -v node >/dev/null 2>&1; then
                    node --check "$f" 2>/dev/null && echo "✓ $f: 语法正确" || echo "✗ $f: 语法错误"
                fi
                ;;
            *.py)
                if command -v python3 >/dev/null 2>&1; then
                    python3 -m py_compile "$f" 2>/dev/null && echo "✓ $f: 语法正确" || echo "✗ $f: 语法错误"
                fi
                ;;
        esac
    fi
done
echo ""

echo "=== 自检完成 ==="
