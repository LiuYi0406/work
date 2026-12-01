#!/bin/bash

# 1. 开启错误处理，任何命令失败（返回非零）则立即终止
set -e

# 2. 定义变量
input_text="mobydick.txt"
rows_file="rows.txt"
output_file="post_processing_file.txt"

# 清空或创建输出文件（防止追加到旧数据中）
> "$output_file"

# 统计处理行数的计数器
count=0

# 3. 循环读取 rows.txt 中的每一行（行号）
while IFS= read -r line_num || [ -n "$line_num" ]; do
    # 使用 sed 提取指定行号的内容并打印
    line_content=$(sed -n "${line_num}p" "$input_text")
    echo "Line $line_num: $line_content"
    
    # 将处理结果追加写入输出文件
    echo "Line $line_num: $line_content" >> "$output_file"
    
    # 计数器加一
    count=$((count + 1))
done < "$rows_file"

# 打印最终统计的行数
echo "Total lines processed: $count"
# 将统计结果也写入输出文件
echo "Total lines processed: $count" >> "$output_file"
