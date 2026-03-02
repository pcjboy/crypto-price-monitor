---
name: crypto-price-monitor
description: 监控加密货币和贵金属价格。支持 BTC、ETH、BNB、XRP、ADA、DOGE、SOL 等币种，以及黄金、白银等贵金属。支持设置价格提醒。用于：(1) 查询实时价格，(2) 设置价格警报，(3) 定时推送行情。
---

# Crypto Price Monitor

监控加密货币和贵金属的实时价格。

## 使用方法

### 查询价格

运行内置脚本获取实时价格：

```bash
bash scripts/crypto-monitor.sh all
```

### 支持的资产

- 加密货币: BTC, ETH, BNB, XRP, ADA, DOGE, SOL, AVAX, DOT, MATIC, LINK, ATOM, UNI, LTC, NEAR
- 贵金属: 黄金 (XAU), 白银 (XAG)
- 法币: USD/CNY 汇率

### 脚本选项

```bash
# 查看所有资产
bash scripts/crypto-monitor.sh all

# 只看加密货币
bash scripts/crypto-monitor.sh crypto

# 只看贵金属
bash scripts/crypto-monitor.sh metals
```

### 数据来源

- 加密货币: Binance API
- 贵金属: GoldAPI.io (需要免费 API key)
- 汇率: exchangerate.host
