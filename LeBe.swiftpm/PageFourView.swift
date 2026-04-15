//
//  PageFourthView.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI

struct PageFourView: View {
    @State private var fifthPage = false
    
    var body: some View {
        if fifthPage{
            PageFiveView()
        } else {
            ZStack{
                Image("fourthpage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack{
                    Spacer()
                    HStack{
                        Spacer()
                        Button(action: {
                            fifthPage = true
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
