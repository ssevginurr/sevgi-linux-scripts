#!/bin/bash
# backup.sh — Basit yedekleme scripti

# 1. Kaynak klasör
SRC=~/playground

# 2. Hedef klasör (yedeklerin saklanacağı yer)
DEST=~/backups
mkdir -p $DEST   # yoksa oluştur

# 3. Tarih bilgisi (2025-09-26 formatında)
DATE=$(date +%F)

# 4. Arşiv oluştur
tar -czf $DEST/backup3-$DATE.tar.gz $SRC

# 5. Bilgi mesajı
echo "Yedekleme tamamlandı: $DEST/backup-$DATE.tar.gz"
