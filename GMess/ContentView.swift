//
//  ContentView.swift
//  GMess
//
//  Created by Mikhail Gorbatenko on 26.03.2026.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    
    var body: some View {
        ZStack {
            if showSplash {
                SplashView()
                    .transition(.opacity)
            } else {
                LoginView()
                    .transition(.opacity)
            }
        }
        .animation(.easeInOut(duration: 0.9), value: showSplash)
        .onAppear {
            // Через 2 секунды убираем приветствие
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
//                showSplash = false
//            }
        }
        
//        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
