//
//  Post.swift
//  TrendFit
//
//  Created by Marion ENYEGUE on 26/08/2023.
//

import Foundation
import Firebase
import IGListKit

struct Post: Identifiable, Hashable, Codable{
    
    let id: String
    let ownerUid: String
    let caption: String
    var likeFavorite: likeFavoriteNumber?
    var comments: Int
    let imageUrL: String
    let timestamp: Timestamp
    var user: User?
    var didLike: Bool? = false
    var didFavorite: Bool? = false
    
    var ref: Bool
    let top: String
    let bottom: String
    let jacket: String
    let shoe: String
    let other: String
}

struct likeFavoriteNumber: Codable, Hashable{
    var like: Int
    var favorite: Int
}


extension Post {
    static var MOCK_POSTS: [Post] = [
        .init(id: NSUUID().uuidString,
              ownerUid:  NSUUID().uuidString,
              caption: "J'aime les Outfits",
              comments: 101,
              imageUrL: "Outfit1",
              timestamp: Timestamp(),
              user: User.MOCK_USERS[0],
             ref: true, top: "frt", bottom: "cvfb", jacket: "dcfv", shoe: "cfvg", other: "dcfvg"),
        
        .init(id: NSUUID().uuidString,
              ownerUid:  NSUUID().uuidString,
              caption: "J'aime les Outfits",
              comments: 34,
              imageUrL: "Outfit2",
              timestamp: Timestamp(),
              user: User.MOCK_USERS[1],
              ref: true, top: "frt", bottom: "cvfb", jacket: "dcfv", shoe: "cfvg", other: "dcfvg"),
              
        .init(id: NSUUID().uuidString,
              ownerUid:  NSUUID().uuidString,
              caption: "J'aime les Outfits",
              comments: 87,
              imageUrL: "Outfit3",
              timestamp: Timestamp(),
              user: User.MOCK_USERS[2],
              ref: true, top: "frt", bottom: "cvfb", jacket: "dcfv", shoe: "cfvg", other: "dcfvg"),
              
        .init(id: NSUUID().uuidString,
              ownerUid:  NSUUID().uuidString,
              caption: "J'aime les Outfits",
              comments: 72,
              imageUrL: "Outfit4",
              timestamp: Timestamp(),
              user: User.MOCK_USERS[3], ref: true, top: "frt", bottom: "cvfb", jacket: "dcfv", shoe: "cfvg", other: "dcfvg"),
        
        .init(id: NSUUID().uuidString,
              ownerUid:  NSUUID().uuidString,
              caption: "J'aime les Outfits",
              comments: 34,
              imageUrL: "Outfit5",
              timestamp: Timestamp(),
              user: User.MOCK_USERS[4], ref: true, top: "frt", bottom: "cvfb", jacket: "dcfv", shoe: "cfvg", other: "dcfvg"),
    ]
}
