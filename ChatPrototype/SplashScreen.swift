//
//  SplashScreen.swift
//  ChatPrototype
//
//  Created by Mohamed Kaid on 9/15/25.
//

import SwiftUI
import AVKit



//Function to take out the Video controlles
struct CustomControlles: UIViewControllerRepresentable {
    let player: AVPlayer

    func makeUIViewController(context: Context) -> AVPlayerViewController {
        let controller = AVPlayerViewController()
        controller.player = player
        controller.showsPlaybackControls = false
        controller.videoGravity = .resizeAspectFill
        return controller
    }

    func updateUIViewController(_ uiViewController: AVPlayerViewController, context: Context) {
        uiViewController.player = player
    }
}




struct SplashScreen: View {
    @State private var player: AVPlayer?
    @State private var showContentView: Bool = false
    
    
    
    
    var body: some View{
        VStack{
            //IF statment to check if showContentView is == True then show the main page "ContentView
            if showContentView{
                ContentView()
            }else{
                if let player = player{
                    CustomControlles(player: player)
                        .ignoresSafeArea(.all)
                        .onAppear(){
                            player.play()
                            player.rate = 1.5   //controlls the speed of the splash screen
                            NotificationCenter.default.addObserver(
                                forName: .AVPlayerItemDidPlayToEndTime,
                                object: player.currentItem,
                                queue: .main)
                            { _ in
                                withAnimation(.easeOut(duration: 0.5)){
                                    showContentView = true
                                }
                            }
                        }
                }else{//if the splash screen is not working show this ERRO message
                    Color.black.ignoresSafeArea().overlay {
                        Text("Splash Screen is not Working ❌")
                            .foregroundStyle(.white)
                    }
                }
            }
        }
            
                .onAppear{
                    if let url = Bundle.main.url(forResource: "splash",withExtension: "MOV"){
                        player = AVPlayer(url: url)
                    }else{
                        print("Video URL not found")
                    }
                }
            
            
        
        }
    
    
    
    
    
//    @State var player = AVPlayer(
//        url: Bundle.main.url(
//            forResource: "splash",
//            withExtension: "MOV"
//        )!
//    )
    
}
    
    
    
    
//    let player = AVPlayer(url: URL(filePath:
//                                    Bundle.main.path(forResource: "splash", ofType: "MOV")!))
//    
//    var body: some View {
//        AVPlayerControllerRepresented(player: player)
//            .edgesIgnoringSafeArea(.all)
//            .onAppear {
//                player.play()
//            }
//        
//    }





#Preview {
//    SplashScreen()
}
