//
//  Models.swift
//  Challange75Days
//
//  Created by Rishabh Kumar on 28/11/25.
//

import Foundation
import SwiftUI

struct Task: Identifiable{
    var id = UUID()
    var taskName: String
    var taskIcon: String
    var isSelected: Bool
    var iconColor: UIColor?
}

struct Blog: Identifiable{
     var id = UUID()
    var blogImage: String
    var blogTitle: String
    var blogDescription: String
    var blogCategory: String
    var blogReadTime: String
    var blogContent: String
}
