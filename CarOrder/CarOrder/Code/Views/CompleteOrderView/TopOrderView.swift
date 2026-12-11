//
//  TopOrderView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct TopOrderView: View {
    
    @EnvironmentObject var order: OrderViewModel
    
    var body: some View {
        VStack {
            closeButton
            carInfo
        }
        .padding(.horizontal, 10)
    }
    var closeButton: some View {
        Group {
            HStack {
                Button {
                    order.isOrderCompleteVisible.toggle()
                } label: {
                    Image(.closeBtn)
                }
                Spacer()
            }
            .buttonStyle(PlainButtonStyle())
            Text("ORDER COMPLETED")
                .custom(font: .bold, size: 42)
        }
    }
    var carInfo: some View {
        VStack(spacing: 0) {
            HStack {
                Spacer()
                Image(systemName: "info.circle")
                    .font(.system(size: 28))
                    .offset(x: -30)
            }
            ZStack {
                Image(.carBgShape)
                Image(.teslaS)
                    .resizable()
                    .frame(width: 268, height: 125)
            }
            Text("TESLA MODEL S")
                .custom(font: .bold, size: 21)
                .padding(.top, 30)
        }
    }
}

#Preview {
    TopOrderView()
        .environmentObject(OrderViewModel())
}
