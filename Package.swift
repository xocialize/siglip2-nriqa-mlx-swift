// swift-tools-version: 6.0
import PackageDescription

// siglip2-nriqa-mlx-swift — Swift/MLX no-reference image-quality assessment (NR-IQA):
// a trained 2-layer head over the SigLIP2 vision backbone (mlx-community 8-bit, dequantized
// on load). Companion to the Python reference `xocialize/siglip2-nriqa-mlx`.
// Extracted from forge-studio-optimizer's QualityRegressor (#57: parity cosine 0.9999).
let package = Package(
    name: "siglip2-nriqa-mlx-swift",
    platforms: [.macOS(.v15)],
    products: [
        .library(name: "SigLIP2NRIQA", targets: ["SigLIP2NRIQA"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ml-explore/mlx-swift", from: "0.30.0"),
    ],
    targets: [
        .target(
            name: "SigLIP2NRIQA",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXFast", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
            ],
            // Per-file .copy (not a directory copy) so the bundle layout is flat —
            // Bundle.module.url(forResource:) finds it (forge ADR-0011).
            resources: [
                .copy("Resources/siglip2_iqa_head.safetensors"),
            ]
        ),
        .testTarget(
            name: "SigLIP2NRIQATests",
            dependencies: [
                "SigLIP2NRIQA",
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
            ]
        ),
    ]
)
