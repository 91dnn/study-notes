分支修改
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
grep -n "code=500" resp.log     # 找500报错，同时显示行数

chmod：修改权限，+x 给脚本加执行权限
u 所有者｜g 同组｜o 其他人｜a 全部
r=4 读  w=2 写  x=1 执行
+加权限  -减权限  =直接设定权限
chmod +x 脚本名  # 给脚本加执行权限（最常用）
chmod -R 权限 目录  # 递归修改目录内所有内容
755：脚本/目录标准权限
644：普通文件、日志标准权限
777：全开，正式环境不要随便用

ps      静态快照，查看进程 ps aux | grep xxx
top     实时进程资源监控，q退出，P按CPU排序

ss      查看端口、网络连接 ss -tlnp
sudo ss -tlnp
-t TCP  -l 监听端口  -n 数字端口  -p 显示进程PID
重点看：
State=LISTEN
Local Address:Port  本机端口
users:(("程序名",pid=xxxx)) 进程PID
过滤端口：sudo ss -tlnp | grep 端口号
拿到PID → kill PID

kill    发信号终止进程
kill PID    优雅退出（优先）
kill -9 PID 强制杀死（兜底）

vim
vim test.txt       # 打开文件，默认命令模式
i                  # 进入插入模式，开始写文字
Esc                # 写完，切回命令模式
:wq                # 保存并退出 必须先退出到命令模式
:q!                # 不保存 强制退出 同样必须先退出到命令模式
dd                 # 命令模式下 删除光标所在的一整行 3dd 表示从光标行开始删除往下三行
