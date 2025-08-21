//
//  WebView 2.swift
//  news-app
//
//  Created by aastha on 21/08/2025.
//



import Foundation
import WebKit
import SwiftUI

struct WebView: UIViewRepresentable {
    let urlString: String?
    func makeUIView(context: Context) -> WKWebView{
        return WKWebView()
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        if let safeString = urlString {
            if let url = URL(string: safeString) {
                let request = URLRequest(url: url)
                uiView.load(request)
            }
        }
        
    }
    
}

//

// this is for MacOs App


//import Foundation
//import WebKit
//import SwiftUI
//struct WebView: NSViewRepresentable {
//    let urlString: String?
//    func makeNSView(context: Context) -> WKWebView {
//        return WKWebView()
//    }
//    func updateNSView(_ nsView: WKWebView, context: Context) {
//        if let safeString = urlString, let url = URL(string: safeString) {
//            nsView.load(URLRequest(url: url))
//        }
//    }
//}
