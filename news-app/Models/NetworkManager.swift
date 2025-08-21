//
//  NetworkManager.swift
//  news-app
//
//  Created by aastha on 21/08/2025.
//

import Foundation


class NetworkManager : ObservableObject{
  @Published var posts = [Post]()
    func fetchData(){
        if let url = URL(string: "http://hn.algolia.com/api/v1/search?tags=front_page"){
            let session = URLSession(configuration: .default)
            let task = session.dataTask(with: url) { (data, response, error) in
                if error == nil {
                    let decoder = JSONDecoder()
                    if let safeData = data {
                        do {
                            let newsData = try decoder.decode(Results.self, from: safeData)
                            DispatchQueue.main.async {
                                self.posts = newsData.hits
                            }
                        } catch {
                            print("Error parsing: \(error)")
                        }
                    }
                }
                
            }
            return task.resume()
        }
    }
}
