#!/bin/bash
# 1. 开启错误处理：任一命令返回非零退出码时，脚本立即终止
set -e

# 2. 定义题目要求的三个变量
input_text=mobydick.txt
rows_file=rows.txt
output_file=post_processing_file.txt

# 初始化计数器，清空输出文件
line_count=0
> "$output_file"

# 逐行读取行号文件，提取对应行内容
echo "===== 提取的行内容 ====="
while read -r target_line; do
    # 提取指定行，同时打印到终端并追加到结果文件
    sed -n "${target_line}p" "$input_text" | tee -a "$output_file"
    line_count=$((line_count + 1))
done < "$rows_file"

# 输出统计结果
echo -e "\n处理完成，共提取 ${line_count} 行内容"
