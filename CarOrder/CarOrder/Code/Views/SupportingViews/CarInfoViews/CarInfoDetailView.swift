//
//  CarInfoDetailView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CarInfoDetailView: View {
    var body: some View {
        HStack {
            column1
            Spacer()
            column2
            Spacer()
            column3
        }
    }
    
    var column1: some View {
        VStack(alignment: .leading) {
            Text("Transmission")
                .custom(font: .medium, size: 16)
                .foregroundStyle(Color.baseCarDarkGray)
            Text("Automatic")
                .custom(font: .medium, size: 22)
        }
    }
    var column2: some View {
        VStack(alignment: .leading) {
            Text("Class")
                .custom(font: .medium, size: 16)
                .foregroundStyle(Color.baseCarDarkGray)
            Text("Luxury")
                .custom(font: .medium, size: 22)
        }
    }
    var column3: some View {
        VStack(alignment: .leading) {
            Text("Year")
                .custom(font: .medium, size: 16)
                .foregroundStyle(Color.baseCarDarkGray)
            Text("2020")
                .custom(font: .medium, size: 22)
        }
    }
}

#Preview(traits: .fixedLayout(width: 400, height: 100)) {
    CarInfoDetailView()
}
