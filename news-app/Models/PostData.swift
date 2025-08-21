//
//  PostData.swift
//  news-app
//
//  Created by aastha on 21/08/2025.
//

import Foundation

struct Results: Decodable {
    let hits: [Post]
}



struct Post: Decodable, Identifiable{
    var id: String {
        return objectID
    }
    let objectID : String
    let title : String
    let points : Int
    let url : String?
}
