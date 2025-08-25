//
//  ContentView.swift
//  ReusableView
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

struct CardView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.bottom, 4)
            
            content
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .shadow(radius: 4)
    }
}

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            
            CardView(title: "Profile") {
                HStack {
                    Image(systemName: "person.circle.fill")
                        .font(.largeTitle)
                        .foregroundColor(.blue)
                    Text("Mariam Joglidze")
                        .font(.largeTitle)
                }
            }
            
            CardView(title: "About") {
                Text("Mariam Joglidze is a iOS Developer and SwiftUI enthusiastic.No she is studing SwiftUI Layout, Controls & Function Builders")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            CardView(title: "Details") {
                VStack(alignment: .leading) {
                    Text("25 years old")
                    Text("Female")
                    Text("He is passionate about fitness and follows a healthy lifestyle.")
                }
            }
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

