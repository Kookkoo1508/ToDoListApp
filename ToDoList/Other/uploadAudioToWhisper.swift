//
//  uploadAudioToWhisper.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 1/8/2568 BE.
//

import Foundation

func uploadAudioToWhisper(fileURL: URL) async -> String? {
    
    guard let apiKey = await RemoteConfigManager.shared.getAPIKey() else {
        print("ไม่สามารถโหลด API Key จาก RemoteConfig ได้")
        return nil
    }
    
    print(" ใช้ API Key: \(apiKey.prefix(6))*****")
    var request = URLRequest(url: URL(string: "https://api.openai.com/v1/audio/transcriptions")!)
    request.httpMethod = "POST"
    request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
    
    let boundary = UUID().uuidString
    request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
    
    let body = createMultipartBody(fileURL: fileURL, boundary: boundary)
    request.httpBody = body
    
    do {
        let (data, _) = try await URLSession.shared.data(for: request)
        if let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
           let text = json["text"] as? String {
            return text
        }
    } catch {
        print("Error uploading: \(error.localizedDescription)")
    }
    
    return nil
}
