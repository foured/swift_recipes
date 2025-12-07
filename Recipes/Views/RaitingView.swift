//
//  RaitingView.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//

import SwiftUI

struct RaitingView: View {
    @Binding var raiting: Int
    
    var body: some View {
        HStack{
            ForEach(0..<5) { i in
                Image(systemName: i < raiting ? "star.fill" : "star")
                    .onTapGesture {
                        raiting = i + 1
                    }
                    .foregroundStyle(i < raiting ? .yellow : .secondary)
            }
        }
    }
}

#Preview {
    RaitingView(raiting: Binding(get: { 0 }, set: { _ in }))
}
