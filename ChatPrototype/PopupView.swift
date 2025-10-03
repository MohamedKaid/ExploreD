//
//  PopupView.swift
//  XploreDetroit
//
//  Created by Mohamed Kaid on 9/23/25.
//

import SwiftUI


struct PopupView: View {
    let title: String
    let description: String
    let onDismiss: () -> Void
    let onGo: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Text(title)
                .font(.title2).bold()
                .foregroundColor(.black)
            
            Text(description)
                .font(.body)
                .foregroundColor(.black)
                .multilineTextAlignment(.leading)
            
            Button("Not Now") {
                onDismiss()
            }
            .frame(maxWidth: 80)
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(12)
            .foregroundColor(.red)
            
            Button("Lets Go!") {
                onGo()
            }
            .frame(maxWidth: 80)
            .padding()
            .background(Color.gray.opacity(0.2))
            .cornerRadius(12)
            .foregroundColor(.blue)
        }
        .padding()
        .background(Color(red: 0.83, green: 0.83, blue: 0.85)) // D3D4D9
        .cornerRadius(20)
        .padding(30)
        .shadow(radius: 20)
    }
}
