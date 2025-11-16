#!/bin/bash

### ====== Jiang 专用一键加密Socks部署脚本 ======
### 端口：18888
### 用户：jiang
### 密码：jiang123456

echo "更新系统…"
yum update -y >/dev/null 2>&1
yum install -y curl >/dev/null 2>&1

echo "正在安装 V2Ray…"
bash <(curl -s -L https://git.io/v2ray.sh) --force >/dev/null 2>&1

echo "写入加密 Socks5 配置…"

cat > /etc/v2ray/config.json << EOF
{
  "inbounds": [{
    "port": 18888,
    "listen": "0.0.0.0",
    "protocol": "socks",
    "settings": {
      "auth": "password",
      "accounts": [
        {
          "user": "jiang",
          "pass": "jiang123456"
        }
      ],
      "udp": true
    },
    "streamSettings": {
      "network": "tcp"
    }
  }],
  "outbounds": [{
    "protocol": "freedom",
    "settings": {}
  }]
}
EOF

echo "放行端口 18888…"
firewall-cmd --permanent --add-port=18888/tcp >/dev/null 2>&1
firewall-cmd --reload >/dev/null 2>&1

echo "重启 V2Ray…"
systemctl restart v2ray
systemctl enable v2ray

IP=$(curl -s ipv4.ip.sb)

echo ""
echo "===== 部署完成 ====="
echo "你的加密 Socks5 代理信息如下："
echo "地址：$IP"
echo "端口：18888"
echo "协议：socks5"
echo "用户名：jiang"
echo "密码：jiang123456"
echo "===================="
