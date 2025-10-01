//
//  ContentView.swift
//  XPCServiceDemo
//
//  Created by Itsuki on 2025/09/30.
//

import SwiftUI

struct ContentView: View {
    @State private var manager = XPCManager()
    @State private var error: Error? = nil
    @State private var responseMessage: String? = nil
    
    
    var body: some View {
        VStack(spacing: 24) {
            Text("XPC Service Demo")
                .font(.headline)

            Button(action: {
                self.error = nil
                self.responseMessage = nil
                Task {
                    do {
                        self.responseMessage = try await manager.sendMessage(message: .init(content: "♡ Message from Itsuki! ♡") )
                    } catch(let error) {
                        self.error = error
                    }
                }

            }, label: {
                Text("Send Message")
            })
            
            
            Button(action: {
                self.error = nil
                self.responseMessage = nil
                Task {
                    do {
                        self.responseMessage = try await manager.sendInvalidMessage()
                    } catch(let error) {
                        self.error = error
                    }
                }
            }, label: {
                Text("Send Invalid Message (Get Error)")
            })
            
            if let responseMessage {
                Text(responseMessage)
            }
            if let error {
                Text(String("\(error)"))
                    .foregroundStyle(.pink)
            }
        }
        .buttonStyle(.bordered)
        .padding()
        .frame(width: 360, height: 200, alignment: .top)

    }
}

#Preview {
    ContentView()
}
