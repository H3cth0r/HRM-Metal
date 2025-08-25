//
//  RMSNorm.swift
//  
//
//  Created by Héctor Miranda García on 24/08/25.
//

import MLX

public func rmsNorm(_ x: MLXArray, epsilon: Float = 1e-6) -> MLXArray {
    let originalDtype = x.dtype
    let x = x.asType(.float32)

    let variance = x.square().mean(axis: -1, keepDims: true)
    return (x * rsqrt(variance + epsilon)).asType(originalDtype)
}
