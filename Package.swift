// swift-tools-version:6.1
//
//  Package.swift
//
//
//  Created by Héctor Miranda García on 24/08/25.
//

import PackageDescription

let package = Package(
    name: "HRM",
    platforms: [.macOS(.v15)],
    products: [
        .executable(name: "HRM", targets: ["HRM"]),
    ],
    dependencies: [
        .package(url: "https://github.com/ml-explore/mlx-swift", branch: "main"),
    ],
    targets: [
        .executableTarget(
            name: "HRM",
            dependencies: [
                .product(name: "MLX", package: "mlx-swift"),
                .product(name: "MLXNN", package: "mlx-swift"),
                .product(name: "MLXOptimizers", package: "mlx-swift"),
                .product(name: "MLXRandom", package: "mlx-swift"),
            ]
        ),
    ]
)
