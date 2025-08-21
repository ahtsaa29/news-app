//
//  ContentView.swift
//  news-app
//
//  Created by aastha on 21/08/2025.
//

import SwiftUI

struct ContentView: View {
    
   @ObservedObject var networkManager = NetworkManager()
    
    var body: some View {
        NavigationView{
            List(networkManager.posts){
                post in NavigationLink(destination: DetailView(url: post.url)) {
                    HStack {
                        Text(String(post.points))
                        Text(post.title).lineLimit(1)
                    }
                }
            }.contentMargins(0)
//            .navigationBarTitle("News App")
        }.padding(0).onAppear {
            self.networkManager.fetchData()
        }
    }
}

#Preview {
    ContentView()
}

