

#!/bin/bash
# duyuru.sh — duyurular.txt dosyasından kulübün sayfasını üretir

KAYNAK="$HOME/kulup-sunucu/duyurular.txt"
SAYFA="/srv/kulup/index.html"

SAYI=$(cat "$KAYNAK" | wc -l)
ZAMAN=$(date)

echo "<!DOCTYPE html>" > "$SAYFA"
echo '<html lang="tr">' >> "$SAYFA"
echo '<head>' >> "$SAYFA"
echo '<meta charset="UTF-8">' >> "$SAYFA"
echo '<title>Bilişim Kulübü Duyuruları</title>' >> "$SAYFA"
echo '</head>' >> "$SAYFA"
echo '<body>' >> "$SAYFA"

echo "<h1>Bilişim Kulübü Duyuruları</h1>" >> "$SAYFA"
echo "<p>Son güncelleme: $ZAMAN · $SAYI duyuru</p>" >> "$SAYFA"

echo "<ul>" >> "$SAYFA"

while read -r SATIR; do
    echo "<li>$SATIR</li>" >> "$SAYFA"
done < "$KAYNAK"

echo "</ul>" >> "$SAYFA"
echo "</body>" >> "$SAYFA"
echo "</html>" >> "$SAYFA"
