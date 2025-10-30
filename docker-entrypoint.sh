#!/bin/bash

echo "开始检查目录内容..."

# 确保目标目录存在
mkdir -p /app/server /app/packages

# 判断 服务器数据 目录是否为空
if [ -z "$(ls -A /app/server 2>/dev/null)" ]; then
    echo "服务器数据目录 /app/server 为空，正在从 /app/server-bak 复制默认内容..."
    # 检查源目录是否存在且不为空
    if [ -d "/app/server-bak" ] && [ ! -z "$(ls -A /app/server-bak 2>/dev/null)" ]; then
        cp -r /app/server-bak/* /app/server/
        echo "数据目录复制完成"
    else
        echo "源数据目录不存在或为空"
    fi
else
    echo "服务器数据目录 /app/server 不为空，跳过复制"
fi

# 判断 扩展包 目录是否为空
if [ -z "$(ls -A /app/packages 2>/dev/null)" ]; then
    echo "扩展包目录 /app/packages 为空，正在从 /app/packages-bak 复制默认内容..."
    # 检查扩展包目录是否存在且不为空
    if [ -d "/app/packages-bak" ] && [ ! -z "$(ls -A /app/packages-bak 2>/dev/null)" ]; then
        cp -r /app/packages-bak/* /app/packages/
        echo "扩展包目录复制完成"
    else
        echo "扩展包目录不存在或为空"
    fi
else
    echo "扩展包目录 /app/packages 目录不为空，跳过复制"
fi

echo "目录检查和复制操作完成"

echo "进入 /app 目录并启动服务..."
cd /app

echo "启动新月杀服务端"
./freekill-asio
