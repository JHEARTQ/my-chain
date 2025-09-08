#!/bin/bash
# filepath: /Users/qijiahao/src_academic/my-chain/kill_all_processes.sh

echo "正在查找并终止所有相关的Go进程..."

# 查找所有运行main.go的进程并终止
pkill -f "go run main.go"

# 等待一下确保进程被终止
sleep 2

# 再次检查是否还有残留进程，如果有则强制终止
pgrep -f "go run main.go" > /dev/null
if [ $? -eq 0 ]; then
    echo "发现残留进程，强制终止..."
    pkill -9 -f "go run main.go"
    sleep 1
fi

# 检查是否还有编译后的可执行文件在运行
pkill -f "main"
pkill -9 -f "main"

echo "所有相关进程已终止"

# 显示当前还在运行的相关进程（如果有的话）
echo "检查剩余进程："
pgrep -fl "main" || echo "没有发现相关进程在运行"