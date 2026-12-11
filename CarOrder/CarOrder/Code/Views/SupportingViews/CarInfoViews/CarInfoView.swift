//
//  CarInfoView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CarInfoView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            CarInfoBasicView()
            CarInfoDetailView()
            CarInfoPhotosView()
            Spacer()
        }
        .frame(height: 320)
        .padding(.horizontal, 20)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 350)) {
    CarInfoView()
}
