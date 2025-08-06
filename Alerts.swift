//
//  Alerts.swift
//  Tic-Tac-Toe
//
//  Created by Lipari  on 27/02/2022.
//

import SwiftUI

struct AlertsItems: Identifiable{
    let id = UUID()
    var title: Text
    var message: Text
    var buttonTitle: Text
}

struct AlertContext {
   static let humanWin    = AlertsItems(title: Text("Tu as gagné"),
                                  message: Text("Tu es un génie mon pote"),
                                  buttonTitle: Text("Bravo !"))
    
   static let aIWin    = AlertsItems(title: Text("Tu as perdu"),
                                  message: Text("Qiara Win"),
                                  buttonTitle: Text("Revanche"))
    
  static  let draw    = AlertsItems(title: Text("Tu as fait match nul"),
                                  message: Text("Beau match !"),
                                  buttonTitle: Text("Essayer à nouveau"))
}
