# Vision Check Transcript: nemochonk-nano-95b-mxfp4-m5 (vision)

- Model: `NemoChonk.2026.Nano.95BA7B.MXFP4-MiSTRAL`
- Score: **6/6**

## 1. `color-shape` (Color and shape recognition): PASS

- Expected: `red circle` | Got: `red circle` | Images: `color-shape.png` | Time: `0.177 s` | Tokens: `18` | Speed: `101.7 tok/s`

```text
The image shows a solid red circle centered on a white background. Answer: red circle
```

## 2. `ocr-code` (Verbatim alphanumeric OCR): PASS

- Expected: `CODE-4829` | Got: `CODE-4829` | Images: `ocr-code.png` | Time: `0.154 s` | Tokens: `11` | Speed: `71.4 tok/s`

```text
CODE-4829Answer: CODE-4829
```

## 3. `object-count` (Visual object counting): PASS

- Expected: `5` | Got: `5` | Images: `object-count.png` | Time: `0.527 s` | Tokens: `113` | Speed: `214.4 tok/s`

```text
{"point_2d": [190, 266], "label": "green square"}
{"point_2d": [500, 266], "label": "green square"}
{"point_2d": [819, 266], "label": "green square"}
{"point_2d": [350, 710], "label": "green square"}
{"point_2d": [660, 710], "label": "green square"}
I count five green squares arranged in two rows across the image. Answer: 5
```

## 4. `spatial-layout` (Spatial localization (left vs right)): PASS

- Expected: `triangle` | Got: `triangle` | Images: `spatial-layout.png` | Time: `0.191 s` | Tokens: `18` | Speed: `94.2 tok/s`

```text
The shape on the left side of the vertical line is a triangle. Answer: triangle
```

## 5. `multi-image-compare` (Multi-image OCR + arithmetic): PASS

- Expected: `164` | Got: `164` | Images: `multi-a.png, multi-b.png` | Time: `0.405 s` | Tokens: `62` | Speed: `153.1 tok/s`

```text
Answer: 164
```

## 6. `chart-bar-max` (Chart / bar height comparison): PASS

- Expected: `B` | Got: `B` | Images: `chart-bar-max.png` | Time: `0.206 s` | Tokens: `14` | Speed: `68.0 tok/s`

```text
B is the tallest bar in the chart. Answer: B
```

