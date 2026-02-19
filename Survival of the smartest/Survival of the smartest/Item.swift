//
//  Item.swift
//  Survival of the smartest
//
//  Created by developer on 18.02.26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
