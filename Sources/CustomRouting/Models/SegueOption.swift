//
//  SegueOption.swift
//  ArchitectureBootcamp
//
//  Created by jihoon an on 2/17/26.
//


public enum SegueOption {
    case push, sheet, fullScreenCover
    
    var shouldAddNewNavigationView: Bool {
        switch self {
        case .push:
            return false
        case .sheet, .fullScreenCover:
            return true
        }
    }
}
