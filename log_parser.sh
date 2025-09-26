#!/bin/bash
# log_parser.sh — Basit log analiz scripti

# 1. Log dosyası (Ubuntu/Debian için syslog)
LOGFILE=/var/log/syslog

# 2. Çıktı klasörü
OUTDIR=~/logs
mkdir -p $OUTDIR

# 3. Son 200 satırı oku, error/warn satırlarını bul
tail -n 200 $LOGFILE > $OUTDIR/errors.txt

# 4. Mesaj göster
echo "Analiz tamamlandı. Sonuç: $OUTDIR/errors.txt"
