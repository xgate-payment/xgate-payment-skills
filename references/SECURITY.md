# Webhook Security Reference

This document provides detailed instructions on how to encrypt and validate signatures to protect your webhook endpoint from spoofing attacks.

## 1. Signature Mechanism
xGate uses the `HMAC-SHA256` algorithm to hash the entire content of the Request Body (as an original string - Raw Body). The key for hashing is the user's `Webhook Secret`.

The generated hash is then attached by xGate to the `X-Webhook-Signature` header of the HTTP Request sent to your server.

## 2. Signature Validation Pseudocode
```javascript
// 1. Get the secret from environment variables
const SECRET = process.env.XGATE_WEBHOOK_SECRET;

// 2. Get the Raw Body (Original string, before JSON.parse)
const rawBody = request.rawBody;

// 3. Get the signature sent by xGate
const xgateSignature = request.headers['x-webhook-signature'];

// 4. HMAC-SHA256 Encryption
const crypto = require('crypto');
const mySignature = crypto
  .createHmac('sha256', SECRET)
  .update(rawBody)
  .digest('hex');

// 5. Safe comparison (to prevent Timing Attacks)
if (crypto.timingSafeEqual(Buffer.from(mySignature), Buffer.from(xgateSignature))) {
   // Valid Signature
} else {
   // INVALID Signature -> Return 401 Unauthorized
}
```

## 3. Common Pitfalls
- **Mistake 1:** Using `JSON.stringify(body)` instead of `Raw Body`. Frameworks like Node.js (Express/Next.js) often automatically parse JSON bodies, which can scramble the order of keys. This causes the generated hash to differ from xGate's hash. You MUST use the original Raw Body for hashing.
  - **Tips for getting Raw Body:**
    - *Express.js:* Add the `express.raw({ type: 'application/json' })` middleware to your webhook route.
    - *Next.js (App Router):* Use `await request.text()`.
- **Mistake 2:** Comparing strings using `==` or `===` (Vulnerable to Timing Attacks). It is highly recommended to use safe comparison functions like `crypto.timingSafeEqual`.
