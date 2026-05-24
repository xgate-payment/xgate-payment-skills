#!/bin/bash
# Script giả lập gửi Webhook payload từ xGate về hệ thống của user để kiểm tra (Test)

URL="http://localhost:3000/api/webhooks/xgate"
SECRET="your_webhook_secret_here" # Thay thế bằng secret trong file .env của bạn

# Đọc payload từ file assets/payload.json (sử dụng đường dẫn dựa trên vị trí của script)
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
PAYLOAD=$(cat "$DIR/../assets/payload.json")

# Tạo chữ ký HMAC-SHA256
SIGNATURE=$(echo -n "$PAYLOAD" | openssl dgst -sha256 -hmac "$SECRET" | awk '{print $2}')

echo "Đang gửi giả lập xGate Webhook tới $URL..."
echo "Payload: $PAYLOAD"
echo "Signature: $SIGNATURE"

curl -X POST "$URL" \
  -H "Content-Type: application/json" \
  -H "X-Webhook-Signature: $SIGNATURE" \
  -d "$PAYLOAD"

echo ""
echo "Hoàn thành test!"
