//
//  GameViewModel.swift
//  Tic-Tac-Toe
//
//  Created by Lipari  on 27/02/2022.
//

import SwiftUI

final class GameViewModel:ObservableObject {
    
    let columns: [GridItem] = [GridItem(.flexible()),
                               GridItem(.flexible()),
                               GridItem(.flexible()),]
    
    
    // Si le player joue alors Move sinon nil
    @Published  var moves:[Move?] = Array(repeating: nil, count: 9)
    @Published  var isGameBoardDisabled = false
    @Published  var alertItem: AlertsItems?
    
    func processPlayerMove(for position: Int){
        if isSquareOccupied(in: moves, forIndex: position)
            // Si c'est true , return
        {return}
        moves[position] = Move(player: .human, boardIndex: position)
       
        
        // SIDE HUMAN
        // check for win condition or draw
        if checkWinCondition(for: .human, in: moves){
            alertItem = AlertContext.humanWin
            return
        }
        
        if checkForDraw(in: moves){
            alertItem = AlertContext.draw
            return
        }
        
        isGameBoardDisabled = true
        
        // SIDE AI
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
            let aIPosition = determineAIMovePosition(in: moves)
            moves[aIPosition] = Move(player: .aI, boardIndex: aIPosition)
            isGameBoardDisabled = false
            
            if checkWinCondition(for: .aI, in: moves){
                alertItem = AlertContext.aIWin
                 return
            }
            
                
                if checkForDraw(in: moves){
                    alertItem = AlertContext.draw
                    return
            }
        }
    }
    
    //----------------------------------------------------------------------
    // Emplacement déja occupé
    func isSquareOccupied(in moves: [Move?], forIndex index: Int)-> Bool{
        return moves.contains(where: { $0?.boardIndex == index})
    }
    //----------------------------------------------------------------------
    
    
    func determineAIMovePosition(in moves:[Move?]) -> Int{
        
        // if AI can win , then win
        let winPatterns: Set<Set<Int>> = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]
    
        let aIMoves = moves.compactMap {$0}.filter {$0.player == .aI}
        let aIPosition = Set(aIMoves.map {$0.boardIndex})
        
        for pattern in winPatterns {
            let winPosition = pattern.subtracting(aIPosition)
            
            if winPosition.count == 1 {
                let isAvailable = !isSquareOccupied(in: moves, forIndex: winPosition.first!)
                if isAvailable {return winPosition.first!}
            }
        }
        
        // if AI can't win , then block
        
        let humanMove = moves.compactMap {$0}.filter {$0.player == .human}
        let humanPosition = Set(humanMove.map {$0.boardIndex})
        
        for pattern in winPatterns {
            let winPosition = pattern.subtracting(humanPosition)
            
            if winPosition.count == 1 {
                let isAvailable = !isSquareOccupied(in: moves, forIndex: winPosition.first!)
                if isAvailable {return winPosition.first!}
            }
        }
        
        // if AI can't block , then take the middle rectangle
        let centerRectangle = 4
        if !isSquareOccupied(in: moves, forIndex: centerRectangle){
            return centerRectangle
        }
        
        
        // if AI can't take the middle square , take randomly available rectangle
        
        var movePositon = Int.random(in: 0..<9)
        
        while isSquareOccupied(in: moves, forIndex: movePositon){
            movePositon = Int.random(in: 0..<9)
        }
        return movePositon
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
    
    
    //----------------------------------------------------------------------
    
    func checkWinCondition(for player: Player, in moves: [Move?])-> Bool {
        let winPatterns: Set<Set<Int>> = [[0,1,2],[3,4,5],[6,7,8],[0,3,6],[1,4,7],[2,5,8],[0,4,8],[2,4,6]]
        
        //compactMap = remove all the nils AND filtre tous les humains
        let playerMoves = moves.compactMap {$0}.filter {$0.player == player}
        //Donne tout les positions
        let playerPosition = Set(playerMoves.map {$0.boardIndex})
        
        
        for pattern in winPatterns where pattern.isSubset(of: playerPosition) { return true }
        
        return false
    }
    
    //----------------------------------------------------------------------
    
    
    //----------------------------------------------------------------------
    func checkForDraw(in moves: [Move?]) ->Bool {
        return moves.compactMap { $0 }.count == 9
    }
    
    
    //----------------------------------------------------------------------
    
    func resetGame(){
        moves = Array(repeating: nil, count: 9)
    }
}
