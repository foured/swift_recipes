//
//  RecipeStepView.swift
//  Recipes
//
//  Created by Иван Топоров on 29.11.2025.
//

import SwiftUI

struct RecipeStepView: View {
    @State private var time: String = ""
    
    @Binding var recipeStep: RecipeStep
    let deleteAction: () -> Void
    
    var body: some View {
        VStack(alignment: .leading) {
            TextField("Enter Title", text: $recipeStep.text)
                .textFieldStyle(DefaultTextFieldStyle())
            
            Text("This step takes:")
                .foregroundColor(.secondary)
            
            HStack {
                TextField("Time", text: $time)
                    .keyboardType(.numberPad)
                    .onChange(of: time) { _, newValue in
                        recipeStep.time = Int(newValue) ?? 0
                    }
                    .onAppear {
                        time = String(recipeStep.time)
                    }
                
                Picker(
                    "",
                    selection: $recipeStep.timeType
                ) {
                    ForEach(["Seconds", "Minutes", "Hours"], id: \.self) { type in
                        Text("\(type)").tag(type)
                    }
                }
                .frame(minWidth: 150)
                .pickerStyle(.automatic)
            }
        }
        .swipeActions {
            Button {
                deleteAction()
            } label: {
                Label("Remove", systemImage: "trash")
            }
            .tint(.red)
        }
    }
}
