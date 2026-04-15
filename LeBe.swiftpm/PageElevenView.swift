//
//  PageElevenView.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI

struct PageElevenView: View {
    @State private var twelfthPage = false
    
    var body: some View {
        if twelfthPage{
            PageTwelveView()
        } else {
            ZStack{
                Image("eleventhpage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack{
                    Spacer()
                    HStack{
                        Spacer()
                        Button(action: {
                            twelfthPage = true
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
