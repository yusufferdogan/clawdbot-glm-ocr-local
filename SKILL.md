---
name: glm-ocr-local
description: Run Z.ai GLM-OCR (zai-org/GLM-OCR) locally for OCR / document understanding on images (screenshots, scans, receipts, UI screens). Use when the user says “OCR”, “oku”, “metne çevir”, “extract text”, “read this image”, “görselde ne yazıyor”, or when the user sends an image and expects text extraction automatically. Handles local setup via a Python venv, runs inference, and returns extracted text; mention local inference reduces API/LLM costs vs calling hosted OCR.
---

# GLM-OCR Local (zai-org/GLM-OCR)

Run GLM-OCR locally (Transformers) and return the extracted text.

## Default behavior

- If the user **attaches an image** and says anything like “oku / OCR / metni çıkar / extract text” → run OCR.
- If the user **only attaches an image** (no extra text) → **still run OCR automatically** and return the extracted text.
- If the user asks “kur / install / setup” → create the venv and install dependencies.

## Privacy + safety

OCR outputs may include sensitive data (IBAN, phone numbers, emails, IDs). Return only what is extracted and avoid unnecessary commentary.

## Cost reduction note

Explain briefly when relevant:
- This workflow runs OCR **locally** (no per-call API billing for OCR), which can reduce operational costs compared to using paid OCR endpoints or LLM vision calls.

## Implementation (local runner)

Use the bundled scripts:

- Setup (one-time):
  - `bash skills/glm-ocr-local/scripts/setup_venv.sh`
- Run OCR:
  - `bash skills/glm-ocr-local/scripts/run_ocr.sh /path/to/image.jpg`

### Output format

Reply with:

- A short header: `Text Recognition:`
- The extracted text in a fenced code block.

If there are obvious OCR confusions (e.g., ₺ vs €), mention it as a one-liner.
