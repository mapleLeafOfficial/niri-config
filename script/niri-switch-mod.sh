#!/bin/bash

CONFIG_FILE="$HOME/.config/niri/config.kdl"

# 帮助函数
show_help() {
    echo "用法: $0 --mod=Alt|Super"
    echo "示例: $0 --mod=Alt"
    echo "说明: 设置 Niri 的 mod-key 值，并自动配置 mod-key-nested 为另一个键。"
    exit 1
}

# 参数解析
for arg in "$@"; do
    case $arg in
        --mod=*)
            MOD_KEY="${arg#*=}"
            ;;
        -h|--help)
            show_help
            ;;
        *)
            echo "❌ 未知参数: $arg"
            show_help
            ;;
    esac
done

# 检查参数是否有效
if [[ "$MOD_KEY" != "Alt" && "$MOD_KEY" != "Super" ]]; then
    echo "❌ 无效的 mod-key 值: $MOD_KEY"
    show_help
fi

# 自动设置另一个键为 nested mod
if [[ "$MOD_KEY" == "Alt" ]]; then
    MOD_KEY_NESTED="Super"
else
    MOD_KEY_NESTED="Alt"
fi

# 检查配置文件
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "❌ 找不到 Niri 配置文件: $CONFIG_FILE"
    exit 1
fi

# 备份原始配置文件
cp "$CONFIG_FILE" "${CONFIG_FILE}.bak.$(date +%s)"

# 确保 input 块存在
if ! grep -q 'input {' "$CONFIG_FILE"; then
    echo -e "\ninput {\n    mod-key \"$MOD_KEY\"\n    mod-key-nested \"$MOD_KEY_NESTED\"\n}" >> "$CONFIG_FILE"
    echo "✅ 已添加新的 input 配置块。"
else
    # 替换 mod-key 和 mod-key-nested 的值
    sed -i -E "s/mod-key\s+\"[^\"]+\"/mod-key \"$MOD_KEY\"/g" "$CONFIG_FILE"
    sed -i -E "s/mod-key-nested\s+\"[^\"]+\"/mod-key-nested \"$MOD_KEY_NESTED\"/g" "$CONFIG_FILE"

    # 添加缺失的字段
    if ! grep -q 'mod-key ' "$CONFIG_FILE"; then
        sed -i "/input {/a \    mod-key \"$MOD_KEY\"" "$CONFIG_FILE"
    fi
    if ! grep -q 'mod-key-nested' "$CONFIG_FILE"; then
        sed -i "/input {/a \    mod-key-nested \"$MOD_KEY_NESTED\"" "$CONFIG_FILE"
    fi

    echo "✅ 已成功设置 mod-key 为: $MOD_KEY，mod-key-nested 为: $MOD_KEY_NESTED"
fi

