//
//  HomeView.swift
//  BookingTicket
//
//  Created by So Chetra on 20/8/25.
//

import Foundation
import SwiftUI


func blockSection (title: String,image: String) -> some View {
    VStack{
        Text(title)
            .font(.system(size: 20))
            .foregroundStyle(.gray)
        Image(image)
            .resizable()
            .scaledToFit()
            .frame(width: 120)
    }
}
