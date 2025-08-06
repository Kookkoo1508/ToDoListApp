//
//  RemoteConfigManager.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 6/8/2568 BE.
//

import FirebaseRemoteConfig

@MainActor
final class RemoteConfigManager {
    static let shared = RemoteConfigManager()
    
    // ใช้ nonisolated(unsafe) เพื่อบอก Compiler ว่าเราจัดการความปลอดภัยเอง
    nonisolated(unsafe) private let remoteConfig: RemoteConfig
    private var cachedAPIKey: String?
    
    private init() {
        self.remoteConfig = RemoteConfig.remoteConfig()
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        self.remoteConfig.configSettings = settings
    }
    
    func getAPIKey() async -> String? {
        
        if let cached = cachedAPIKey {
            return cached
        }
        
        do {
            try await remoteConfig.fetchAndActivate()
            
            let key = remoteConfig.configValue(forKey: "openai_api_key").stringValue
            
            guard !key.isEmpty else {
                print("RemoteConfig key is empty.")
                return nil
            }
            
            cachedAPIKey = key
            return key
        } catch {
            print("Failed to fetch remote config: \(error.localizedDescription)")
            return nil
        }
    }
}
