//
//  File.swift
// From SkeletonMacOSApp
//
//  Created by Anthony Stanners on 08/09/2025.
//

import SwiftUI
import ItMkLibrary

struct CentralViewToolbar: View {
    
    @Environment(UIState.self) var uiState
    
    // MARK: --- Body
    var body: some View {

        HStack {
            
            Text(uiState.selectedCentralView.rawValue )
                .frame( width: gCentralViewGeadingSize, alignment: .leading )
                .padding( [.leading], 10 )
            
            Spacer()
            
            HStack( /*alignment: .center*/ ) {
                
                // MARK: --- CentralViewThree Button
                ItMkToolBarButton(
                    action: { uiState.selectedCentralView = .CentralViewOne  },
                    name: "square.and.arrow.up.circle",
                    isSelected: uiState.selectedCentralView == .CentralViewOne )
                
                // MARK: --- CentralViewThree Button
                ItMkToolBarButton(
                    action: { uiState.selectedCentralView = .CentralViewTwo  },
                    name: "pencil.tip.crop.circle",
                    isSelected: uiState.selectedCentralView == .CentralViewTwo )
                
                Divider()
                    .frame( width: 1)
                
                // MARK: --- CentralViewThree Button
                ItMkToolBarButton(
                    action: { uiState.selectedCentralView = .CentralViewThree  },
                    name: "trash.fill",
                    isSelected: uiState.selectedCentralView == .CentralViewThree )
                // Pad the last button
                .padding( .trailing, 10 )
            }
        } .frame( maxWidth: .infinity, minHeight: gMinToolbarHeight, maxHeight: gMaxToolbarHeight)
          .bottomBorder()
          .buttonStyle(.plain)
          .background( Color( nsColor: .textBackgroundColor ) )
    }
}
