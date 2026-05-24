# xGate Payment AI Skill (VietQR & Bank Transfer Automation)

*[Tiếng Việt ở bên dưới](#tiếng-việt)*

**xGate Payment Skills** is an AI Agent Skill (designed for Cursor, GitHub Copilot, Claude, and other agentic AI tools) that helps developers instantly integrate automated bank transfers, generate VietQR codes, and handle payment webhooks securely in their projects.

## Links & Resources
- **xGate Homepage:** [https://xgate.vn/](https://xgate.vn/)
- **VietQR API:** [https://qr.xgate.vn/](https://qr.xgate.vn/)

## Features
- **VietQR Generation:** Automatically generates NAPAS-compliant VietQR codes dynamically via `qr.xgate.vn` API.
- **Webhook Security:** Enforces strict HMAC-SHA256 signature validation to prevent spoofing. It explicitly guides agents to handle `Raw Body` correctly across different frameworks (Next.js, Express, etc.).
- **Auto-deposits:** Maps transaction IDs to checkout flows or wallet top-ups seamlessly.
- **Ready-to-use Mocks:** Includes `payload.json` and a bash script `test-webhook.sh` for local webhook testing without actual transactions.

## How to Use
If you are using an AI coding assistant (like Cursor or Copilot Workspace), simply copy this folder into your project (e.g. into `.agents/skills/`) and prompt the AI:

> *"@xgate-payment-skills integrate xGate webhook into my Next.js project for a wallet top-up flow."*

The AI will automatically read `SKILL.md` and execute the 5-step checklist precisely and securely.

## Structure
- `SKILL.md`: The core instructions for the AI agent.
- `references/SECURITY.md`: Essential security guidelines (preventing Timing attacks and JSON parsing issues).
- `assets/banks.json`: List of all supported banks and their codes in Vietnam.
- `assets/payload.json`: Mock webhook data.
- `scripts/test-webhook.sh`: A shell script to simulate xGate webhook calls to your local server.

---

<a name="tiếng-việt"></a>

# Kỹ năng AI: Tích hợp Thanh toán xGate (VietQR)

**xGate Payment Skills** là một bộ kỹ năng (Skill) dành riêng cho các AI Agent (như Cursor, GitHub Copilot, Gemini, Claude) giúp lập trình viên tích hợp tự động hóa thanh toán chuyển khoản ngân hàng và VietQR vào dự án một cách nhanh chóng và bảo mật nhất.

## Liên kết hữu ích
- **Trang chủ xGate:** [https://xgate.vn/](https://xgate.vn/)
- **API Tạo VietQR:** [https://qr.xgate.vn/](https://qr.xgate.vn/)

## Tính năng nổi bật
- **Tạo mã VietQR:** Hướng dẫn AI tự động sinh link ảnh VietQR chuẩn NAPAS thông qua API `qr.xgate.vn`.
- **Bảo mật Webhook Tuyệt đối:** Ép buộc AI phải sử dụng `Raw Body` để xác thực chữ ký HMAC-SHA256, đồng thời chống lại các cuộc tấn công Timing Attack. Có kèm mẹo xử lý cho Express.js và Next.js.
- **Đối soát tự động:** Xử lý logic bóc tách nội dung chuyển khoản để tự động gạch nợ đơn hàng hoặc nạp tiền ví (Auto-deposit).
- **Công cụ Test nội bộ:** Đi kèm script giả lập webhook để test trực tiếp dưới localhost mà không cần giao dịch thật.

## Cách sử dụng
Nếu bạn đang dùng Cursor hoặc các IDE hỗ trợ AI Agent, chỉ cần copy thư mục này vào dự án của bạn (ví dụ: `.agents/skills/`) và chat với AI:

> *"@xgate-payment-skills tích hợp webhook xGate vào dự án Next.js của tôi để làm tính năng nạp tiền vào ví."*

AI sẽ tự động đọc `SKILL.md` và tuân thủ chặt chẽ 5 bước tích hợp an toàn.

## Cấu trúc thư mục
- `SKILL.md`: Luồng lệnh (Prompt) và các bước bắt buộc dành cho AI Agent.
- `references/SECURITY.md`: Tài liệu bảo mật chống giả mạo webhook.
- `assets/banks.json`: Danh sách các ngân hàng tại Việt Nam kèm mã Code.
- `assets/payload.json`: Dữ liệu webhook mẫu.
- `scripts/test-webhook.sh`: Script bash giúp tự tạo chữ ký (Signature) và bắn webhook giả lập vào server local của bạn.
