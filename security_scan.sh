#!/bin/bash

echo "=========================================="
echo "      AUTOMATED SECURITY INCIDENT REPORT  "
echo "=========================================="
echo "Datum & Uhrzeit: $(date)"
echo ""

FAIL_COUNT=$(grep -c "session opened
" /var/log/auth.log 2>/dev/null || echo 0)

echo "[+] Status der Logins:"
echo "    Fehlgeschlagene Versuche gesamt: $FAIL_COUNT"
echo ""

if [ "$FAIL_COUNT" -gt 0 ]; then
    echo "[!] WARNUNG: Verdächtige Aktivitäten erkannt!"
    echo "    Die letzten Vorfälle im Detail:"
    echo "------------------------------------------"
    grep "authentication failure" /var/log/auth.log | tail -n 3
else
    echo "[OK] Keine verdächtigen Anmeldefehler gefunden."
fi

echo "=========================================="
