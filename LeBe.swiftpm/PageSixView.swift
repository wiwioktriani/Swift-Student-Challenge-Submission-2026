//
//  PageSixView.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI

struct PageSixView: View {
    @State private var seventhPage = false
    @State private var altFirstPage = false
    
    var body: some View {
        if seventhPage {
            PageSevenView()
        } else if altFirstPage {
            AltFirstView()
        } else {
            ZStack {
                Image("sixthpage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    HStack(spacing: 40) {
                        Button(action: {
                            seventhPage = true
                        }) {
                            Text("Don't take the apple")
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 220, height: 90)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(15)
                        }
                        
                        Button(action: {
                            altFirstPage = true
                        }) {
                            Text("Take the apple")
                                .font(.system(size: 25, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 220, height: 90)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(15)
                        }
                    }
                    .padding(.bottom, 80)
                }
            }
        }
    }
}
