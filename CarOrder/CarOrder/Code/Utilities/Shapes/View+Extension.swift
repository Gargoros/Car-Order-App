//
//  View+Extension.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

extension View {
    func cornerRadius(_ radius: CGFloat, antialiased: Bool = true, corners: UIRectCorner) -> some View {
        clipShape(
            RoundedCorner(radius: radius, style: antialiased ? .continuous : .circular, corners: corners)
        )
    }
}
