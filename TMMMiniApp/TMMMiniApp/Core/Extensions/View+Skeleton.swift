//
//  View+Skeleton.swift
//  TMMMiniApp
//
//  Created by Raman Kumar on 11/01/26.
//

import SwiftUI

extension View {
    func skeleton(active: Bool) -> some View {
        self
            .redacted(reason: active ? .placeholder : [])
            .shimmering(active: active)
    }
}

extension View {
    func shimmering(active: Bool) -> some View {
        self
            .overlay(
                active ?
                LinearGradient(
                    gradient: Gradient(colors: [.clear, .white.opacity(0.6), .clear]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
                .rotationEffect(.degrees(30))
                .animation(
                    Animation.linear(duration: 1.2).repeatForever(autoreverses: false),
                    value: active
                )
                : nil
            )
    }
}
