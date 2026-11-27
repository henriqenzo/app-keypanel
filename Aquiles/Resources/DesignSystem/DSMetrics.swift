//
//  DSMetrics.swift
//  Aquiles
//
//  Espaçamento, raio, borda e opacidade do Keypanel Design System
//  (Figma › Design System › 04 · Spacing, Radius, Border, Opacity & Effects).
//  Os passos são nomeados pela posição na escala, igual ao Figma.
//

import CoreGraphics

enum DS {

    enum Spacing {
        static let s00_5: CGFloat = 2
        static let s01: CGFloat = 4
        static let s01_5: CGFloat = 6
        static let s02: CGFloat = 8
        static let s02_5: CGFloat = 10
        static let s03: CGFloat = 12
        static let s04: CGFloat = 16
        static let s05: CGFloat = 20
        static let s06: CGFloat = 24
        static let s07: CGFloat = 28
        static let s08: CGFloat = 32
        static let s11: CGFloat = 44
        static let s12: CGFloat = 48
        static let s13: CGFloat = 52
        static let s18: CGFloat = 72
    }

    enum Radius {
        static let xs: CGFloat = 2
        static let s: CGFloat = 4
        static let m: CGFloat = 6
        static let l: CGFloat = 8
        static let xl: CGFloat = 10
        static let xl2: CGFloat = 12
        static let xl3: CGFloat = 16
        static let xl4: CGFloat = 20
        static let xl5: CGFloat = 26
        static let full: CGFloat = 1000
    }

    enum BorderWidth {
        static let hairline: CGFloat = 0.5
        static let regular: CGFloat = 1
    }

    enum Opacity {
        static let tint: Double = 0.15
        static let disabled: Double = 0.4
    }
}
