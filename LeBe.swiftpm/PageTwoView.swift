//
//  PageTwoView.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI

struct PageTwoView: View {
    @State private var thirdPage = false
    
    var body: some View {
        if thirdPage{
            PageThreeView()
        } else {
            ZStack{
                Image("secondpage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack{
                    Spacer()
                    HStack{
                        Spacer()
                        Button(action: {
                            thirdPage = true
                        }){
                            Text("Next")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 120, height: 50)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(15)
                        }
                        .padding(40)
                    }
                }
            }
        }
    }
}
