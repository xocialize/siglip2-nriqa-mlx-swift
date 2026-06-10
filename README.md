# siglip2-nriqa-mlx-swift

Swift / [MLX](https://github.com/ml-explore/mlx-swift) **no-reference image-quality assessment**
(NR-IQA) for Apple Silicon: a trained 2-layer head over the SigLIP2 vision backbone, scoring
images/frames 0–1 ("restoration-pays" semantics: low where enhancement helps, high on clean or
flat-vector content). Companion to the Python reference
[`xocialize/siglip2-nriqa-mlx`](https://github.com/xocialize/siglip2-nriqa-mlx)
(repro of [arXiv:2509.17374](https://arxiv.org/abs/2509.17374)).

Extracted from `forge-studio-optimizer`'s QualityRegressor — backbone parity vs PyTorch
**cosine 0.9999** on the real 8-bit checkpoint; v2 head val SRCC 0.902.

## Usage

```swift
import SigLIP2NRIQA

// One-time: materialize the backbone (pinned mlx-community snapshot, SHA256-verified, ~400 MB)
let loader = SigLIP2BackboneLoader()
try await loader.ensureWeights()

// Score a frame (CVPixelBuffer, any size — native-scale 224² patches, mean-pooled)
let scorer = try SigLIP2NRIQAScorer()
let quality = scorer.quality(pixelBuffer)   // Float in [0, 1]
```

## Weights

- **Backbone:** [`mlx-community/siglip2-base-patch16-224-8bit`](https://huggingface.co/mlx-community/siglip2-base-patch16-224-8bit)
  at a pinned revision, downloaded + SHA256-verified by `SigLIP2BackboneLoader` (8-bit Linears are
  dequantized on load; the conv patch-embed is already NHWC in the MLX checkpoint).
- **IQA head:** `siglip2_iqa_head.safetensors` (770 KB, fc1/fc2) — **vendored in this repo** under
  `Sources/SigLIP2NRIQA/Resources/`.

## Testing

Parity/numeric tests evaluate MLX (quantized) ops, which need the staged metallib — run via
**`xcodebuild test`** (or the consuming Xcode workspace), not `swift test`.

## License

- **Port code (this repo):** MIT — see `LICENSE`.
- **SigLIP2 backbone weights:** Apache-2.0 (Google, via mlx-community).
- **IQA head weights:** trained by xocialize; MIT.
