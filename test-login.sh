#!/bin/bash

API_URL="https://menya-nishiki-backend.onrender.com/api"
USERNAME="一般社団法人ORIFIOR"
PASSWORD="admin123"

echo "========================================="
echo "ORIFIOR システム ログインテスト"
echo "========================================="
echo ""
echo "🔐 ログイン試行中..."
echo "API URL: $API_URL"
echo "ユーザー名: $USERNAME"
echo ""

RESPONSE=$(curl -s -w "\n%{http_code}" -X POST "$API_URL/auth/login" \
  -H "Content-Type: application/json" \
  -d "{\"username\":\"$USERNAME\",\"password\":\"$PASSWORD\"}")

HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')

echo "HTTP Status: $HTTP_CODE"
echo ""

if [ "$HTTP_CODE" = "200" ]; then
  echo "✅ ログイン成功！"
  echo ""
  echo "Response:"
  echo "$BODY" | python3 -c "import sys, json; data=json.load(sys.stdin); print(f'Token: {data.get(\"token\", \"N/A\")[:50]}...')"
else
  echo "❌ ログイン失敗"
  echo ""
  echo "エラー詳細:"
  echo "$BODY"
fi

echo ""
echo "========================================="
