//
//  Routes.swift
//  todoios
//
//  Created by arga on 22/11/25.
//

import SwiftUI

enum Route: Hashable {
    case add
    case list
}

class AppRouter: ObservableObject {
    @Published var path = NavigationPath()
    
    func push(to: Route) {
        path.append(to)
    }
    
    func back() {
        if !path.isEmpty {
            path.removeLast()
        }
    }
    
    func reset() {
        path = NavigationPath()
    }
}
