touch｜cp｜mv｜rm｜find
touch ：新建空文件；已有文件则更新时间戳
touch a.txt
👉 区分 touch建文件，mkdir建文件夹

cp 复制：源文件保留
cp src.txt dst.txt
cp -r dir1 dir2  # 复制文件夹必须 -r

mv 移动 / 重命名
mv src.txt 目标路径  # 剪切
mv old.txt new.txt   # 改名
👉 mv移动文件夹不用 -r

rm 删除 ⚠️无回收站！
rm file.txt
rm -rf dir 强制删除文件夹（谨慎！）

find 查找文件
find . -name "xxx"  当前目录查找
find ~ -iname "*.log" 忽略大小写，找所有log日志
* 通配符：匹配任意字符

cat ：一次性全部输出，适合小文件
cat file1.log file2.log   # 把两个文件内容一起输出
cat > test.txt            # 往文件里写入内容（Ctrl+D结束输入）

less：分页查看大文件，q退出，/搜索
less resp.log

head：看文件开头，默认前10行
head req.log         # 默认前10行
head -n 20 req.log   # 看前面20行

tail：看文件末尾，-f 实时跟踪日志⭐高频
tail resp.log
tail -n 15 resp.log      # 看最后15行
tail -f resp.log         # 实时跟踪日志！文件新增内容自动刷新

grep：筛选关键词，过滤日志报错⭐高频
grep "error" resp.log          # 找出包含error的行
grep -i "fail" resp.log         # 忽略大小写，找fail/Fail/FAIL
grep -n "code=500" resp.log     # 找500报错，同时显示行号
