//
//  ContentView.swift
//  l3demo
//
//  Created by Clemens Wagner on 30.09.25.
//

import SwiftUI

struct ContentView: View {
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
                    Image("card2")
                    Spacer()
                    Image("card3")
                    Spacer()
                }
                Spacer()
                Image("button")
                Spacer()
                HStack{
                    Spacer()
                    VStack{
                        Text("Player")
                            .font(.headline)
                            .padding()

                        Text("0")
                            .font(.title)
                    }
                    Spacer()
                    VStack{   Text("CPU")
                            .padding()
                            .font(.headline)
                        Text("0")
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
}

#Preview {
    ContentView()
}
