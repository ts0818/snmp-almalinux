#!/bin/bash

set -e  # エラーでスクリプト停止

sudo dnf -y update
sudo dnf -y install lsof firewalld net-snmp

# SNMPD バージョン確認
snmpd -v

# Firewalld 起動と永続化
sudo systemctl start firewalld
sudo systemctl enable firewalld
sleep 2

# UDP 161ポートを開放（永続化）
sudo firewall-cmd --add-port=161/udp --permanent
sudo firewall-cmd --reload
sudo firewall-cmd --list-ports

# snmpd.conf のバックアップと置き換え
sudo cp -p /etc/snmp/snmpd.conf /etc/snmp/snmpd.conf.org

if [ ! -f /tmp/snmp_agent/config/snmpd.conf ]; then
  echo "設定ファイルが見つかりません: /tmp/snmp_agent/config/snmpd.conf" >&2
  exit 1
fi

sudo cp -pr /tmp/snmp_agent/config/snmpd.conf /etc/snmp/snmpd.conf

# SNMPD 起動と自動起動設定
sudo systemctl start snmpd
sudo systemctl enable snmpd

# 確認
sudo lsof -iUDP:161
