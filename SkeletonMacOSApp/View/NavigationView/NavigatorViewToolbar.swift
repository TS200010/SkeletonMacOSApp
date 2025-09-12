//
//  NavigatorViewToolbar.swift
// From SkeletonMacOSApp
//
//  Created by Anthony Stanners on 08/09/2025.
//

import SwiftUI
import ItMkLibrary

struct NavigatorViewToolbar: View {
    
    @Environment(UIState.self)             var uiState
    
    // MARK: --- Body
    var body: some View {
        
        VStack( spacing:0 ) {
            
            HStack( /*alignment: .center*/ ) {
                
                // MARK: --- NavigationViewOne Button
                ItMkToolBarButton(
                    action: { uiState.selectedNavigatorView = .NavigatorViewOne  },
                    name: "shield.pattern.checkered",
                    isSelected: uiState.selectedNavigatorView == .NavigatorViewOne )
//                .if( gViewCheck ) { view in view.background( .blue )}
                
                // MARK: --- NavigationViewTwo Button
                ItMkToolBarButton(
                    action: { uiState.selectedNavigatorView = .NavigatorViewTwo  },
                    name: "pencil.circle",
                    isSelected: uiState.selectedNavigatorView == .NavigatorViewTwo )
                
                // MARK: --- NavigationViewThree Button
                ItMkToolBarButton(
                    action: { uiState.selectedNavigatorView = .NavigatorViewThree  },
                    name: "folder",
                    isSelected: uiState.selectedNavigatorView == .NavigatorViewThree )
            }

            
        } .frame( maxWidth: .infinity, maxHeight: gMaxToolbarHeight )
          .buttonStyle( .plain )
          .background( Color( nsColor: .windowBackgroundColor ) )
          .topBorder( )
          .bottomBorder( )
          .if( gViewCheck ) { view in view.background( .green )}
    }
}

