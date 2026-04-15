//
//  PageTwelveView.swift
//  LeBe
//
//  Created by Wiwi Oktriani on 01/03/26.
//

import SwiftUI
import AVFoundation

struct PageTwelveView: View {
    @State private var homePage = false
    @State private var sixthPage = false
    @State private var audioPlayer: AVAudioPlayer?
    
    var body: some View {
        if homePage {
            HomeView()
        } else if sixthPage {
            PageSixView()
        } else {
            ZStack {
                Image("twelfthpage")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                
                VStack {
                    Spacer()
                    HStack(spacing: 40) {
                        Button(action: {
                            audioPlayer?.stop()
                            homePage = true
                        }) {
                            Text("Back to Home")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 200, height: 80)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(15)
                        }
                        
                        Button(action: {
                            audioPlayer?.stop()
                            sixthPage = true
                        }) {
                            Text("Choose another option")
                                .font(.system(size: 24, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 200, height: 80)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(15)
                        }
                    }
                    .padding(.bottom, 80)
                }
            }
            .onAppear {
                playMusic()
            }
        }
    }
    
    func playMusic() {
        guard let url = Bundle.main.url(forResource: "yay", withExtension: "mp3") else { return }
        do {
            audioPlayer = try AVAudioPlayer(contentsOf: url)
            audioPlayer?.numberOfLoops = 0
            audioPlayer?.play()
        } catch {
            print("Error: \(error)")
        }
    }
}
