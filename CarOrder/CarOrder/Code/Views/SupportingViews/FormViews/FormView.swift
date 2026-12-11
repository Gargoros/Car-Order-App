//
//  FormView.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

struct FormView: View {
    
    @EnvironmentObject var order: OrderViewModel
    
    var body: some View {
        VStack {
            Form {
                rentalPeriod
                numberOfCars
                pickupTime
                location
                drivers
                orderComplete
            }
        }
        .listSectionSpacing(10)
        .scrollContentBackground(.hidden)
        .background(Color.clear)
        .frame(maxWidth: .infinity)
    }
    
    var rentalPeriod: some View {
        Section {
            Picker(selection: $order.prototypeAmt, label: Text("Rental period")){
                ForEach(0..<order.prototypeArray.count, id: \.self) { value in
                    Text("\(order.prototypeArray[value])")
                        .tag(value)
                }
            }
        }
        .listRowBackground(Color.baseGray)
    }
    var numberOfCars: some View {
        Section{
            Picker(selection: $order.prototypeAmt, label: Text("Number of cars")){
                ForEach(0..<order.prototypeArray.count, id: \.self) { value in
                    Text("\(order.prototypeArray[value])")
                        .tag(value)
                }
            }
        }
        .listRowBackground(Color.baseGray)
    }
    var pickupTime: some View {
        Section {
            Picker(selection: $order.prototypeAmt, label: Text("Pick-up time")){
                ForEach(0..<order.prototypeArray.count, id: \.self) { value in
                    Text("In \(order.prototypeArray[value]) mins")
                        .tag(value)
                }
            }
        }
        .listRowBackground(Color.baseGray)
    }
    var location: some View {
        Section {
            Picker(selection: $order.prototypeAmt, label: Text("Pick-up location")){
                ForEach(0..<order.prototypeArray.count, id: \.self) { value in
                    Text("\(order.prototypeArray[value])")
                        .tag(value)
                }
            }
            Picker(selection: $order.prototypeAmt, label: Text("Return location")){
                ForEach(0..<order.prototypeArray.count, id: \.self) { value in
                    Text("In \(order.prototypeArray[value]) mins")
                        .tag(value)
                }
            }
        }
        .listRowBackground(Color.baseGray)
    }
    var drivers: some View {
        Section {
            Toggle(isOn: $order.prototypeBoolean) {
                Text("Drivers")
            }
            .toggleStyle(SwitchToggleStyle(tint: .baseGreen))
        }
        .listRowBackground(Color.baseGray)
    }
    var orderComplete: some View {
        Group {
            Section {
                HStack(alignment: .center) {
                    Spacer()
                    Text("$160")
                        .custom(font: .bold, size: 60)
                    Spacer()
                }
            }
            Section {
                Button {
                    order.isOrderCompleteVisible.toggle()
                } label: {
                    Text("COMPLETE ORDER")
                }
                .custom(font: .bold, size: 28)
                .frame(height: 60)
                .frame(minWidth: 0, maxWidth: .infinity)
                .foregroundStyle(.white)
                .background(Color.baseGreen)
                .cornerRadius(10)

            }
        }
    }
}

#Preview {
    FormView()
        .environmentObject(OrderViewModel())
}
