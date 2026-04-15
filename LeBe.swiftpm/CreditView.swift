//
//  Credit.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI

struct CreditView: View {
    @State private var homePage = false
    
    var body: some View {
        if homePage {
            HomeView()
        } else{
            ZStack{
                Image("credit")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack{
                    Button(action: {
                        homePage = true
                    }) {
                        Text("Back to Home")
                            .font(.system(size: 32, weight: .bold, design: .rounded))
                            .foregroundColor(.white)
                            .frame(width: 250, height: 70)
                            .background(Color(red: 28/255, green: 127/255, blue: 0))
                            .cornerRadius(25)
                    }
                    .padding(.top, 400)
                    
                }
            }
        }
    }
}
