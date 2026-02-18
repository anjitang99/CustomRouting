//
//  AnyAppAlert.swift
//  ArchitectureBootcamp
//
//  Created by jihoon an on 2/17/26.
//
import SwiftUI

struct AnyAppAlert: Sendable {
    var title: String
    var subTitle: String?
    var buttons: @Sendable () -> AnyView
    
    init(
        title: String,
        subTitle: String? = nil,
        buttons: (@Sendable () -> AnyView)? = nil
    ) {
        self.title = title
        self.subTitle = subTitle
        self.buttons = buttons ?? {
            AnyView(
                Button("OK", action: {
                    
                })
            )
        }
    }
    
    init(error: Error) {
        self.init(title: "Error", subTitle: error.localizedDescription, buttons: nil)
    }
}
