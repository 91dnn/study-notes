```markdown
# D3 Git & GitHub 命令详解
标签：#D3 #Git #版本控制 #软件测试基础

## 一、全局配置（只需要配置一次）
```bash
git config --global user.name "你的名字"
git config --global user.email "你的邮箱"
```
- git config：git配置命令
- --global：全局生效，这台Ubuntu机器上所有git仓库都共用这套名字邮箱，不加这个参数就只对当前仓库生效
- user.name：提交记录里显示的作者名字（随便写，方便自己识别）
- user.email：和GitHub注册邮箱保持一致，GitHub才能识别这是你提交的代码/笔记

查看配置是否生效：
```bash
git config --global --list
```

## 二、仓库初始化（本地变成Git仓库）
```bash
cd ~/study/notes
git init
```
- cd ~/study/notes：进入我们存放学习笔记的文件夹
- git init：初始化本地git仓库
作用：在当前文件夹生成一个隐藏文件夹 .git，git靠这个文件夹记录所有文件改动历史；没有这个文件夹，git无法跟踪文件。
> 补充：ls -a 才能看到隐藏的 .git

```bash
git add .
```
- git add：把文件改动放到暂存区（理解：先放到“待提交篮子”）
- . 代表当前目录所有改动文件；⚠️ add 和 . 中间必须有空格！

```bash
git commit -m "day01 环境搭建笔记"
```
- git commit：把暂存区里的改动，正式生成一条版本快照（提交记录），保存到本地仓库
- -m：message，后面双引号里写本次提交备注，写清楚改了什么，方便以后回滚、查历史
> 测试岗位用处：项目迭代、bug修复、脚本版本，都靠commit备注追溯

```bash
git log --oneline
```
- git log：查看所有提交历史
- --oneline：精简模式，一行展示一条提交，左边是短版本号，右边是备注，看起来清爽很多

## 三、关联远程GitHub仓库 + 推送
```bash
git remote add origin 你的仓库地址
```
- git remote：管理远程仓库链接
- add：添加一条远程地址
- origin：远程仓库的别名（固定叫法，代表GitHub上的仓库）
- 后面一串：GitHub仓库的HTTPS地址
> 理解：告诉本地git，这个仓库要同步到GitHub上哪个地址

```bash
git branch -M main
```
- git branch：分支管理命令
- -M：强制重命名分支
- main：主分支名字（新版git默认main，老版本叫master）

```bash
git push -u origin main
```
- git push：把本地的提交记录，上传推送到远程GitHub仓库
- -u：--set-upstream，设置上游关联
👉 第一次push必须加 -u，绑定本地main分支 和 远程origin/main分支；绑定之后，后续直接敲 git push 就行，不用写全称
- origin main：推送到origin这个远程的main分支
