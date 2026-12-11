//
//  CompleteOrderView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct CompleteOrderView: View {
    
    @EnvironmentObject var order: OrderViewModel
    
    var body: some View {
        VStack {
            TopOrderView()
                .padding(.top, 20)
            BottomOrderView()
        }
        .background(Color.white)
        .ignoresSafeArea()
    }
}

#Preview {
    CompleteOrderView()
        .environmentObject(OrderViewModel())
}
