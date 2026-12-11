//
//  CarDetailView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CarDetailView: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.baseGray)
                .frame(height: 442)
            VStack(spacing: 10) {
                VStack {
                    Image(.teslaLogo)
                        .offset(y: 120)
                    Image(.teslaS)
                    Image(.teslaTextLogo)
                        .offset(y: -10)
                }
                CarInfoView()
            }
            .offset(y: -155)
        }
        .padding(.horizontal, 10)
        .offset(y: 100)
        .frame(height: 250)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 650)){
    CarDetailView()
}
