//
//  AppCheckProviderFactory.swift
//  ToDoList
//
//  Created by Thana Thitithananon on 6/8/2568 BE.
//

import FirebaseCore
import FirebaseAppCheck

class MyAppCheckProviderFactory: NSObject, AppCheckProviderFactory {
    func createProvider(with app: FirebaseApp) -> AppCheckProvider? {
        return DeviceCheckProvider(app: app)
    }
}
