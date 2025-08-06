//
//  User.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 26/7/2568 BE.
//

import Foundation

struct User: Codable {
    let id: String
    var name: String
    var email: String
    var Joind: TimeInterval
    var profileImageURL: String?
    
    var asDictionary: [String: Any] {
        return [
            "id": id,
            "name": name,
            "email": email,
            "Joind": Joind,
            "profileImageURL": profileImageURL ?? ""
        ]
    }
}
