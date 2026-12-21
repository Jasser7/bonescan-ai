# BoneScan AI · بونزكان

Bone fracture detection from X-ray images. The app runs the trained model **in the browser** with TensorFlow.js, so no image is uploaded to a server.

- **Live demo:** https://jasser7.github.io/bonescan-ai/
- **Model:** small CNN (429K parameters, 640×640 RGB input, 6 classes)
- **Classes:** Avulsion, Comminuted, Hairline, Impacted, Oblique, Spiral fracture

## What it does

1. Pick an X-ray image.
2. The model returns a probability for each fracture class.
3. The app shows the predicted class with its confidence, the other probabilities, and the usual treatment / surgery / recovery guidance for that fracture type.
4. Results can be saved to a local history.

The interface is Arabic and English, RTL by default.

## Stack

- Flutter 3.50 (Dart) — one codebase, web build for the demo
- TensorFlow.js — in-browser inference, no backend needed
- FastAPI + TensorFlow/Keras — optional local server (`server/`) for native builds
- shared_preferences — local history

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

## Build the web app

```bash
flutter build web --release --base-href /bonescan-ai/
```

## Optional: native build with the FastAPI server

```bash
cd server && pip install -r requirements.txt && uvicorn main:app --port 8000
flutter build apk --dart-define=BONE_API=http://10.0.2.2:8000
```

## Disclaimer

AI-assisted preliminary result. Not a substitute for a radiologist or physician.

## ملاحظة عن بناء الويب / Web build note

`web/index.html` و`web/manifest.json` هما **المصدر** اللي بيستخدمه `flutter build web`، واللي على `gh-pages` هو **ناتج البناء**.
أي تعديل يدوي في `web/` (عنوان، og tags، مَنيفست، صورة `web/og.jpg`) لازم يتبعه:

```bash
flutter build web --release --base-href /bonescan-ai/
```

ونشر الناتج على `gh-pages` — وإلا التعديل مش هيظهر على الموقع، أو يتمسح في أول بناء.

`web/index.html` and `web/manifest.json` are the **source**; `gh-pages` holds the **build output**. Any manual edit under `web/` must be followed by a rebuild and redeploy, or it will not reach the live site and will be lost on the next build.
