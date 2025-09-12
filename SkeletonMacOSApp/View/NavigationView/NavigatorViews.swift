//
//  NavigatorViews.swift
// From SkeletonMacOSApp
//
//  Created by Anthony Stanners on 08/09/2025.
//

import SwiftUI

struct NavigatorViews: View {
    
    @Environment(UIState.self) var uiState
    
    // MARK: --- Body
    var body: some View {
        
        VStack (spacing: 0) {
            
            switch uiState.selectedNavigatorView {
                
            case .NavigatorViewOne:
                NavigatorViewOne()
                
            case .NavigatorViewTwo:
                NavigatorViewTwo()
                
            case .NavigatorViewThree:
                NavigatorViewThree()
                
            default:
                Text("Select an action from the toolbar" )
                
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity )
        .background( Color( nsColor: .windowBackgroundColor ) ) .if( gViewCheck ) { view in view.background( .yellow )}
        .if( gViewCheck ) { view in view.border( .yellow )}
    }
}

