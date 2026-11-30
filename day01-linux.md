pwd  查看当前路径（打印绝对路径）

mkdir 建文件夹 注意mkdir 创建的是文件目录 
mkdir xxx        单级目录
mkdir -p a/b/c   递归建多级（测试高频）不带-p会报错 
例子:mkdir -p testcase/bug testcase/log 意思为:创建testcase目录 并在这个目录中创建 bug和log目录

cd 切换目录
✅绝对路径：以 / 开头，起点是根，在哪执行都固定
cd /home/ubuntu/testcase

✅相对路径：不带 /，起点是当前目录
cd ~         返回家目录
cd ..        返回上一级
cd ../..     返回上两级
例子:1.以上面的创建举例 cd testcase 意思是去到这个目录 cd log 去到子目录log也可以是bug 
2.注意cd相对路径接具体目录只能子目录 不能跳级 但是可以在任意位置cd ~回到家目录

快捷：
cd ~ 家目录｜cd - 回到上一次目录｜cd / 根目录

ls 查看文件列表 后面接上具体文件目录 就是查看指定的 注意和相对/绝对路径写法一样
ls         简单列表
ls -l      详细信息
ls -a      包含隐藏文件
ls -lh     详细+大小K/M/G（最常用）
ls -ld     查看权限信息
ls加参数加文件名 例子:ls -l 文件名 查看指定文件的相信信息
