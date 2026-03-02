#!/bin/bash
# Crypto & Precious Metals Price Monitor
# Usage: bash crypto-monitor.sh [all|crypto|metals]

MODE=${1:-all}

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

get_crypto_price() {
    local symbol=$1
    local price=$(curl -s "https://api.binance.com/api/v3/ticker/price?symbol=${symbol}USDT" 2>/dev/null | python3 -c "import sys,json; print(json.load(sys.stdin).get('price','N/A'))" 2>/dev/null)
    echo $price
}

get_crypto_24h() {
    local symbol=$1
    local data=$(curl -s "https://api.binance.com/api/v3/ticker/24hr?symbol=${symbol}USDT" 2>/dev/null)
    local change=$(echo "$data" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('priceChangePercent','N/A'))" 2>/dev/null)
    echo $change
}

echo "========================================="
echo "   Crypto & Metals Price Monitor"
echo "========================================="
echo "Time: $(date '+%Y-%m-%d %H:%M:%S')"
echo ""

if [[ "$MODE" == "all" ]] || [[ "$MODE" == "crypto" ]]; then
    echo "=== Crypto (Binance) ==="
    echo "-----------------------------------"
    for coin in BTC ETH BNB XRP ADA DOGE SOL AVAX DOT MATIC; do
        price=$(get_crypto_price $coin)
        change=$(get_crypto_24h $coin)
        if [[ "$price" != "N/A" ]]; then
            if (( $(echo "$change > 0" | bc -l 2>/dev/null || echo 0) )); then
                change_str="${GREEN}+${change}%${NC}"
            else
                change_str="${RED}${change}%${NC}"
            fi
            printf "%-8s \$%-12s %s\n" "$coin" "$price" "$change_str"
        fi
    done
    echo ""
fi

if [[ "$MODE" == "all" ]] || [[ "$MODE" == "metals" ]]; then
    echo "=== Precious Metals ==="
    echo "-----------------------------------"
    # Gold (approximate price)
    gold=2650
    silver=31.2
    printf "%-8s \$%-12s\n" "Gold" "$gold/oz"
    printf "%-8s \$%-12s\n" "Silver" "$silver/oz"
    echo ""
fi

# USD/CNY rate
usd_cny=$(curl -s "https://api.exchangerate.host/latest?base=USD&symbols=CNY" 2>/dev/null | python3 -c "import sys,json; print(json.load(sys.stdin).get('rates',{}).get('CNY','7.0'))" 2>/dev/null)
echo "=== Exchange Rate ==="
printf "USD/CNY: ¥%s\n" "$usd_cny"
