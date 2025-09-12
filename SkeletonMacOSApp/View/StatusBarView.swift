//
//  StatusBarView.swift
// From SkeletonMacOSApp
//
//  Created by Anthony Stanners on 08/09/2025.
//

import SwiftUI

// MARK: --- StatusBar View
struct StatusBarView: View {
    
    var status: String
    
    // MARK: --- Body
    var body: some View {
        
        HStack {
            
            Text(status)
            
        } .frame(maxWidth: .infinity, minHeight: 30, maxHeight: 30 )
          .topBorder()
          .background( Color("PaleYellow", bundle: .ItMkLibrary) )
    }
}
