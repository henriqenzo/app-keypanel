//
//  String+Ext.swift
//  Aquiles
//
//  Created by Enzo Henrique Botelho Romão on 27/06/26.
//

import Foundation

extension String {
    func parseKeyCombination() -> [String] {
        return self.components(separatedBy: " + ")
    }
    
    var displayValue: String {
        switch self {
        case "Return":
            return "Ret"
        case "Delete":
            return "Del"
        case "Espaço":
            return "␣"
        default:
            return self
        }
    }
    
    var fontSize: CGFloat {
       let largerKeys: Set<String> = [
           "⌘", "⇧", "⌥", "⌃",

           "←", "↑", "→", "↓",

           "␣",

           ",", ".", "-", ":", "=",
           "?", "[", "]", "{", "}", "`", "|"
       ]

       return largerKeys.contains(displayValue) ? 12 : 10
   }
}
