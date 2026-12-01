sleep 300 &  # 后台启动一个测试进程
ps aux | grep sleep  # 找到进程号
kill -15 进程号  # 温和结束进程
kill -9 进程号  # 强制结束进程
ss -lntp #查看本机监听的端口 四参数：l=监听状态、n=数字显示、t=TCP协议、p=对应进程
ping -c 4 baidu.com #测试与百度服务器的网络连通性 -c 4指定发送数据包的个数
nslookup baidu.com #解析百度域名对应的地址 nslookup 查询对应域名的地址

# 发送GET请求，将响应结果保存到resp.txt文件
curl -o resp.txt https://httpbin.org/get
curl #调用命令行请求工具 -o resp.txt #把响应内容保存到指定文件
# 查看保存的响应内容
cat resp.txt
