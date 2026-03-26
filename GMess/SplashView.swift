//
//  SplashView.swift
//  GMess
//
//  Created by Mikhail Gorbatenko on 26.03.2026.
//

import SwiftUI

struct SplashView: View {
    @State private var scale = 0.8
    @State private var opacity = 0.0

    var body: some View {
        VStack(spacing: 16) {
            Text("GMess приветствует тебя!")
                .fontWeight(.bold)
                .font(.system(.title, design: .monospaced))
        }
        .scaleEffect(scale)
        .opacity(opacity)
        .onAppear {
            withAnimation(.spring(/*duration: 0.5*/)) {
                scale = 1.0
                opacity = 1.0
            }
        }
    }
}
