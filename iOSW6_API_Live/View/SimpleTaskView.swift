//
//  SimpleTaskView.swift
//  iOSW6_API_Live
//
//  Created by Justus Finke on 26.08.25.
//

import SwiftUI

struct SimpleTaskView: View {
    
    @State var message: String = ""
    @State var result: String = ""
    
    var body: some View {
        VStack {
            Text(message)
            Text(result)
        }
            .onAppear {
                Task {
                    result = await updateMessage()
                }
            }
    }
    
    private func updateMessage() async -> String {
        for i in 1...10 {
            do {
                try await Task.sleep(for: .seconds(1))
                message = "\(i) Sekunden vergangen"
            } catch {
                print(error)
            }
        }
        return "Done"
    }
}

#Preview {
    SimpleTaskView()
}
