//
//  CentralViews.swift
// From SkeletonMacOSApp
//
//  Created by Anthony Stanners on 08/09/2025.
//

import SwiftUI

struct CentralViews: View {
    
    @Environment(UIState.self) var uiState
    
    //TODO: See if we need this. We probably dont if we follow List selection binding
//    func tapAction( rowTapped: Int ) -> Void {
//        uiState.selectedRecord = rowTapped
//
//    }
    
    
    // MARK: --- Body
    var body: some View {
        
        VStack (spacing: 0) {
            
            switch uiState.selectedCentralView {
                
            case .CentralViewOne:
//                CentralViewOne()
                CentralViewOneCDExample()
                
            case .CentralViewTwo:
                CentralViewTwo()
                
            case .CentralViewThree:
                CentralViewThree()
                
            default:
                Text("Select an action from the toolbar" )
            }
            
        } .frame(maxWidth: .infinity, maxHeight: .infinity)
          .background( Color( NSColor.textBackgroundColor ) )
          .if( gViewCheck ) { view in view.border( .red )}
    }
}


