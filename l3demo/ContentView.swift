//
//  ContentView.swift
//  l3demo
//
//  Created by Clemens Wagner on 30.09.25.
//

import SwiftUI

struct ContentView: View {
  @State var Playercard = "card7"
    @State var CPUcard = "card8"
    @State var Playerscore:Int = 0
    @State private var CPUscore:Int = 0
    
    
    
    var body: some View {
        ZStack{
            Image("background-plain")
                .resizable()
                .ignoresSafeArea()
                .scaledToFill()
            
            VStack {
                Spacer()
                Spacer()
                Image("logo")
                Spacer()
                HStack{
                    Spacer()
                    Image(Playercard)
                    Spacer()
                    Image(CPUcard)
                    Spacer()
                }
                Spacer()
                
                
               Button(action: {
                    deal()
                }, label: {
                    Image("button")
                })
                
                Spacer()
                HStack{
                    Spacer()
                    VStack{
                        Text("Player")
                            .font(.headline)
                            .padding()

                        Text(String(Playerscore))
                            .font(.title)
                    }
                    Spacer()
                    VStack{   Text("CPU")
                            .padding()
                            .font(.headline)
                        Text(String(CPUscore))
                            .font(.title)
                        
                    }
                Spacer()
        
                }.foregroundStyle(.white)
               Spacer()
                Spacer()
            }
            
            .padding()
        }
    }
    
    func deal(){
        var Player = Int.random(in: 2...14)
        var CPU = Int.random(in: 2...14)
        
        print("deal card1")
        Playercard = "card" + String(Player)
        CPUcard = "card" + String(CPU)
        
        if Player > CPU{
            Playerscore += 1
        }
        else if Player < CPU {
            CPUscore += 1}
            else {
            }
        }
        
    }
    
    
    
    
    



#Preview {
    ContentView()
}
