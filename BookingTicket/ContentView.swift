//
//  ContentView.swift
//  BookingTicket
//
//  Created by So Chetra on 20/8/25.
//

import SwiftUI

struct blockSectionView: Identifiable  {
    let id = UUID()
    let title: String
    let image: String
}

struct ContentView: View {
    let sliderImages: [String] = ["slide1","slide2","slide3","slide4"]
    
    let blockSections: [blockSectionView] = [
        .init(title: "Book Ticket", image: "ticket"),
        .init(title: "Tracking Package", image: "tracking"),
    ]
    @State private var index = 0
    let timer = Timer.publish(every: 2, on: .main, in: .common).autoconnect()
    @State private var isShowingSheet: Bool = false
    
    init(){
        UITabBar.appearance().backgroundColor = UIColor.white
    }
    var body: some View {
        NavigationStack{
            TabView{
                ZStack{
                    Color(.systemGray6).ignoresSafeArea()
                    VStack(alignment: .leading, spacing: 20){
                        TabView(selection: $index){
                            ForEach(0..<sliderImages.count, id: \.self) { value in
                                Image(sliderImages[value])
                                    .resizable()
                                    .scaledToFit()
                                    .tag(value)
                                    
                            }
                        }
                        .frame(height: 300)
                        .tabViewStyle(.page(indexDisplayMode: .always))
                        .onReceive(timer){ _ in
                            withAnimation {
                                index = (index + 1) % sliderImages.count
                            }
                        }
                        .padding(.top,-90)
                        .padding(.bottom,40)
                        Text("Our Service")
                            .font(.system(size: 20, weight: .semibold))
                        HStack{
                            ForEach(blockSections) { section in
                                blockSection(title: section.title, image: section.image)
                            }.frame(maxWidth: .infinity)
                        }
                    }.padding()
                }
                .tabItem{
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                ticketSection()
                .tabItem{
                    Image(systemName: "ticket.fill")
                    Text("Ticket")
                }
                notificationSection()
                .tabItem{
                    Image(systemName: "bell.fill")
                    Text("Notification")
                }
            }
            .accentColor(.green)
            .toolbar{
                ToolbarItem(placement: .principal){
                    Text("Home")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundStyle(.white)
                }
            }
            .toolbarBackground(.green)
            .toolbarBackground(.visible)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
    func notificationSection () -> some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            VStack{
                Button(action: {
                    isShowingSheet.toggle()
                }){
                    HStack(spacing: 20) {
                        Image(systemName: "bell.fill")
                            .foregroundColor(.blue)
                        VStack(alignment: .leading) {
                            Text("បញ្ចុះតម្លៃ 15% គ្រប់ទិសដៅធ្វើដំណើរ")
                                .font(.headline)
                                .foregroundColor(.primary)
                            Text("ក្រុមហ៊ុនខេមបូ២១ បញ្ចុះតម្លៃ 15% រាល់អតិថិជនកក់សំបុត្រឡានតាម App")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .lineLimit(1)
                        }
                    }.padding()
                }
                Divider()
                Spacer()
                    .sheet(isPresented: $isShowingSheet){
                        VStack{
                            Text("បញ្ចុះតម្លៃ 15% គ្រប់ទិសដៅធ្វើដំណើរ គ្រប់ទីកន្លែង")
                                .font(.title2)
                                .fontWeight(.bold)
                                .multilineTextAlignment(.leading)
                                .lineLimit(1)
                                .padding(.horizontal)
                            Text("ក្រុមហ៊ុនខេមបូ២១ បញ្ចុះតម្លៃ 15% រាល់អតិថិជនកក់សំបុត្រឡានតាម App ដោយគ្រាន់តែប្រើ Coupon code: cambolink21 Hotline: 012/086/067 345678")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.leading)
                                .padding(.horizontal)
                            Image("slide2")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 250)
                        }
                        .presentationDetents([.medium])
                    }
            }
        }
    }
    
    // ticket section
    func ticketSection() -> some View {
        ZStack{
            Color(.systemGray6).ignoresSafeArea()
            VStack{
                Image("Notfound")
                    .resizable()
                    .scaledToFit()
                Text("You don't have any ticket yet")
            }
        }
    }
}

#Preview {
    ContentView()
}
