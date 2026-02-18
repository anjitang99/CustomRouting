//
//  View+EXT.swift
//  ArchitectureBootcamp
//
//  Created by jihoon an on 2/17/26.
//
import SwiftUI

extension Binding where Value == Bool {
    
    init<T:Sendable>(ifNotNil value: Binding<T?>) {
        self.init {
            value.wrappedValue != nil
        } set: { newValue in
            if !newValue {
                value.wrappedValue = nil
            }
        }
    }
}
