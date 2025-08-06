//
//  GameView.swift
//  Tic-Tac-Toe
//
//  Created by Lipari  on 27/02/2022.
//

import SwiftUI

struct GameView: View {
    
    @StateObject private var vM = GameViewModel()

    // UI GAMEBOARD
    var body: some View {
        GeometryReader{ geometry in
            VStack{
                Spacer()
                // On appelle la var columns , spacing = espaces entres les rectangles
                LazyVGrid(columns:vM.columns, spacing: 5) {
                    ForEach(0..<9){ i in // i = index i+1 i+2 etc
                        ZStack{
                            GameRectangleView(proxy: geometry)
                            
                            // Si il y'a un move alors on appelle l'indicateur sinon non
                            PlayerIndicator(systemImageName: vM.moves[i]?.indicator ?? "")
                        }
                        // 0 à 9 = Ex : Si on click sur le 4 rectangle ça appelle cette fonction sur le 4ème rectangle
                        .onTapGesture {
                            vM.processPlayerMove(for: i)
                        }
                    }
                }
                Spacer()
            }
            .disabled(vM.isGameBoardDisabled)
            .padding()
            .alert(item: $vM.alertItem, content: {alertItem in
                Alert(title: alertItem.title,
                      message: alertItem.message,
                      dismissButton: .default(alertItem.buttonTitle, action: {vM.resetGame()}))
            })
        }
        // FIN UI GAMEBOARD
    }
    
}


//----------------------------------------------------------------------
//Create Move Object
enum Player {
    case human, aI
}

//----------------------------------------------------------------------

//----------------------------------------------------------------------
struct Move {
    let player: Player
    let boardIndex: Int // Position on the board
    
    var indicator: String{ // indicateur
        return player == .human ? "xmark" : "circle"
    }
}

//----------------------------------------------------------------------

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        GameView()
    }
}

struct GameRectangleView: View {
    
    var proxy: GeometryProxy
    
    var body: some View {
        Rectangle()
            .foregroundColor(.green).opacity(0.7)
            .frame(width: proxy.size.width/3 - 15,
                   height: proxy.size.width/3 - 16)
    }
}

struct PlayerIndicator: View {
    
    var systemImageName: String
    
    var body: some View {
        Image(systemName: systemImageName)
            .resizable()
            .frame(width: 40, height: 40)
            .foregroundColor(.white)
    }
}
