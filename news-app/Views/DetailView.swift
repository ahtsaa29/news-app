//
//  DetailView.swift
//  news-app
//
//  Created by aastha on 21/08/2025.
//

import SwiftUI

struct DetailView: View {
    let url: String?
    var body: some View {
       NavigationView {
            WebView(urlString: url)
        }
    }
}

#Preview {
    DetailView(url: "https://www.google.com")
}


