//
//  Palette+Color.swift
//  CarOrder
//
//  Created by Mikhail Zhachko on 11/12/2026.
//

import SwiftUI

extension Color {
    static let baseCardinal = Color(.cardinal)
    static let baseGray = Color(.isabelline)
    static let baseCarDarkGray = Color(.carDarkGray)
    static let baseGreen = Color(.mediumJungleGreen)
    static let baseWhite = Color(.whiteSmoke)
}

extension UIColor {
    static let baseCardinal = Color(named: "cardinal")
    static let baseGray = Color(named: "isabelline")
    static let baseCarDarkGray = Color(named: "car_dark_gray")
    static let baseGreen = Color(named: "medium_jungle_green")
    static let baseWhite = Color(named: "white_smoke")


    private static func Color(named key: String) -> UIColor {
       if let color = UIColor(named: key, in: .main, compatibleWith: nil) {
           return color
       }

       return .black
    }
}

