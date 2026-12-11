//
//  CarInfoBasicView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CarInfoBasicView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("TESLA MODEL S")
                    .custom(font: .bold, size: 28)
                Spacer()
                Image(systemName: "info.circle")
                    .font(.system(size: 28))
                    .offset(y: -2)
            }
            VStack(alignment: .leading, spacing: 4) {
                Text("$80/hr")
                    .custom(font: .medium, size: 19)
                HStack {
                    ForEach(0..<5) { _ in
                        Image(systemName: "star.fill")
                            .font(.system(size: 15))
                    }
                }
            }
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 100)) {
    CarInfoBasicView()
}
