import SwiftUI

struct HomeView: View {
    @State private var showPage = false
    @State private var credit = false
    
    var body: some View {
        if showPage {
            PageOneView()
        } else if credit{
            CreditView()
        } else{
            ZStack{
                Image("homepagebebe")
                    .resizable()
                    .scaledToFill()
                    .ignoresSafeArea()
                        
                VStack{
                    Button(action: {
                        showPage = true
                    }) {
                        Text("Start Learn")
                                .font(.system(size: 35, weight: .bold, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 260, height: 80)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(25)
                    }
                    .padding(.bottom, 10)
                    
                    Button(action: {
                        credit = true
                    }) {
                        Text("Credit")
                            .font(.system(size: 35, weight: .medium, design: .rounded))
                                .foregroundColor(.white)
                                .frame(width: 260, height: 80)
                                .background(Color(red: 28/255, green: 127/255, blue: 0))
                                .cornerRadius(25)
                    }

                }
                .padding(.bottom, 60)

            }
        }
    }
}
