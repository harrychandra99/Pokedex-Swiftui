//
//  CapsuleTypeView.swift
//  Pokedex
//
//  Created by Kalvin on 04/11/25.
//
import SwiftUI

struct CapsuleTypeView: View {
    var type: String
    var color: Color
    
    var body: some View {
        Text(type)
            .font(.system(size: 10, weight: .semibold))
            .foregroundColor(.white)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                Capsule()
                    .fill(color)
                    .shadow(radius: 5)
            )
    }
}

#Preview {
    CapsuleTypeView(type: "Fire", color: Color.red)
}
