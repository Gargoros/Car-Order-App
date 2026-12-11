//
//  ContentView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var order: OrderViewModel
    
    var body: some View {
        ZStack {
            NavigationStack {
                ScrollView(.vertical) {
                    VStack(spacing: 0) {
                        CarDetailView()
                            .frame(height: 600)
                        FormView()
                            .environmentObject(order)
                            .frame(height: 450)
                    }
                    .padding(.top, 40)
                }
                .hideNavigationBar()
            }
            CompleteOrderView()
                .environmentObject(order)
                .opacity(order.isOrderCompleteVisible ? 1 : 0)
                .animation(.default, value: order.isOrderCompleteVisible)

        }
        
    }
}

#Preview {
    ContentView()
        .environmentObject(OrderViewModel())
}
