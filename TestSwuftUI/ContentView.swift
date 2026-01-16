//
//  ContentView.swift
//  TestSwuftUI
//
//  Created by Дарина Самохина on 15.01.2026.
//


import SwiftUI

struct ContentView: View {
    
    var body: some View {
        ZStack {
//            Color(red: 28/255, green: 28/255, blue: 29/255) // черный фон
            Image("qsl78uewlun91") // Элой
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            GlassButtonView()
        }
    }
}

struct GlassButtonView: View {
    var body: some View {
        Button(action: { print("Кнопка нажата!") }) {
            Text("Отправить")
                .font(.title2)
                .foregroundColor(.white)
                .padding()
                .frame(width: 200)
                .background(
                    Color.white.opacity(0.1)
                )
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 40)
                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                )
                .glassEffect(
                    .clear,
                    in: RoundedRectangle(cornerRadius: 40)
                )
                .padding(32)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

