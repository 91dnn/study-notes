#!/bin/bash

# 创建备份目录，不存在就创建，已存在也不报错
mkdir -p ~/backup

# 定义日期变量，格式：年月日，比如 20261129
DATE=$(date +%Y%m%d)

# 把笔记目录打包压缩，存到备份目录，文件名带日期
tar -czf ~/backup/notes_$DATE.tar.gz ~/study/notes

