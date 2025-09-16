//
//  ContentView.swift
//  Button_Challange
//
//  Created by Trytten, Blake - Student on 9/16/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var Counter_blue = 0
    @State private var Counter_green = 0
    @State private var Counter_red = 0
    @State private var last_value = 0
    @State private var name = ""
    var body: some View {
        VStack {
            Text(name)
                .font(.system(size: 60,weight: .bold,design: .rounded))
            Button {
                
            }label: {
                
                        Text("\(Counter_blue + +Counter_green + Counter_red)")
                            .font(.system(size: 250,weight: .bold,design: .rounded))
                            .foregroundStyle(TextColor())
            }
            HStack {
                Button {
                    Counter_red += 3
                    last_value = 1
                } label: {
                    Circle()
                        .frame(width: 125, height: 125)
                        .foregroundStyle(.red)
                        .overlay {
                            Text("\(Counter_red)")
                                .font(.system(size: 75,weight: .bold,design: .rounded))
                                .foregroundStyle(.white)
                            
                           
                                    
                            
                           
                        }
                    Button {
                        Counter_green += 2
                        last_value = 2
                    } label: {
                        Circle()
                            .frame(width: 125, height: 125)
                            .foregroundStyle(.green)
                            .overlay {
                                Text("\(Counter_green)")
                                    .font(.system(size: 75,weight: .bold,design: .rounded))
                                    .foregroundStyle(.white)
                            }
                    }
                    Button {
                        Counter_blue += 1
                        last_value = 3
                    } label: {
                        Circle()
                            .frame(width: 125, height: 125)
                            .foregroundStyle(.blue)
                            .overlay {
                                Text("\(Counter_blue)")
                                    .font(.system(size: 75,weight: .bold,design: .rounded))
                                    .foregroundStyle(.white)
                            }
                    }
                }
                }
            Divider()
            Text("Whats Your Name?")
                .font(.title)
            TextField("Enter Name Here",text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            
            
            }
        
        }
    func TextColor() -> Color {
        if last_value == 1 {
            return .red
        }
        if last_value == 2 {
            return .green
        }
        if last_value == 3 {
            return .blue
        }
        
        else
        {
            return .black
        }
        
    }
    }

    
    #Preview {
        ContentView()
    }

