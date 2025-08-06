//
//  createMultipartBody.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 1/8/2568 BE.
//

import Foundation

func createMultipartBody(fileURL: URL, boundary: String) -> Data {
    var body = Data()
    
    let filename = fileURL.lastPathComponent
    let mimetype = "audio/m4a"
    
    body.append("--\(boundary)\r\n".data(using: .utf8)!)
    body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\r\n".data(using: .utf8)!)
    body.append("Content-Type: \(mimetype)\r\n\r\n".data(using: .utf8)!)
    body.append(try! Data(contentsOf: fileURL))
    body.append("\r\n".data(using: .utf8)!)
    
    body.append("--\(boundary)\r\n".data(using: .utf8)!)
    body.append("Content-Disposition: form-data; name=\"model\"\r\n\r\n".data(using: .utf8)!)
    body.append("whisper-1\r\n".data(using: .utf8)!)
    
    body.append("--\(boundary)--\r\n".data(using: .utf8)!)
    
    return body
}
