import argparse

import torch
from PIL import Image
from transformers import AutoModelForImageTextToText, AutoProcessor

MODEL_ID = "zai-org/GLM-OCR"


def run(image_path: str) -> str:
    processor = AutoProcessor.from_pretrained(MODEL_ID, trust_remote_code=True)
    model = AutoModelForImageTextToText.from_pretrained(
        MODEL_ID,
        torch_dtype=torch.float16 if torch.backends.mps.is_available() else torch.float32,
        device_map="auto",
        trust_remote_code=True,
    )

    # Prompt format based on the model card.
    messages = [
        {
            "role": "user",
            "content": [
                {"type": "image", "url": image_path},
                {"type": "text", "text": "Text Recognition:"},
            ],
        }
    ]

    prompt = processor.apply_chat_template(messages, add_generation_prompt=True)
    image = Image.open(image_path).convert("RGB")

    inputs = processor(text=prompt, images=image, return_tensors="pt")

    # Move tensors to the same device as the model.
    for k, v in list(inputs.items()):
        if isinstance(v, torch.Tensor):
            inputs[k] = v.to(model.device)

    with torch.no_grad():
        out = model.generate(**inputs, max_new_tokens=2048, do_sample=False)

    return processor.batch_decode(out, skip_special_tokens=True)[0]


def main():
    p = argparse.ArgumentParser(description="Run zai-org/GLM-OCR on an image and print recognized text.")
    p.add_argument("image", help="Path to an image file")
    args = p.parse_args()

    print(run(args.image))


if __name__ == "__main__":
    main()
