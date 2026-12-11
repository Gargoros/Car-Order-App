//
//  CarInfoPhotosView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CarInfoPhotosView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Car Interior")
                .custom(font: .medium, size: 22)
                .foregroundStyle(Color.baseCarDarkGray)
            HStack {
                Image(.pic1)
                    .resizable()
                    .frame(width: 170, height: 94)
                    .cornerRadius(10)
                Image(.pic2)
                    .resizable()
                    .frame(width: 170, height: 94)
                    .cornerRadius(10)
            }
            .frame(height: 94)
        }
        .padding(.top, 10)
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 150)) {
    CarInfoPhotosView()
}
