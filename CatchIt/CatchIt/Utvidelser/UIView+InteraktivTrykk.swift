//
//  UIView+InteraktivTrykk.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit

// MARK: - UIView Extension for Interactive Touch Feedback
// 挪威语: Interaktiv Trykk = Interactive Press

extension UIView {

    /// Enable interactive touch feedback with scale animation
    /// 挪威语: aktiver = enable, tilbakemelding = feedback
    func aktiverInteraktivTilbakemelding(
        skala: CGFloat = 0.92,  // 挪威语: scale
        endreAlpha: Bool = true  // 挪威语: change alpha
    ) {
        isUserInteractionEnabled = true

        // Store configuration in associated objects
        objc_setAssociatedObject(self, &AssocierteNøkler.skala, skala, .OBJC_ASSOCIATION_RETAIN)
        objc_setAssociatedObject(self, &AssocierteNøkler.endreAlpha, endreAlpha, .OBJC_ASSOCIATION_RETAIN)
    }

    /// Apply cyberpunk border styling
    /// 挪威语: bruk = apply, kant = border, styling = styling
    func brukCyberpunkKant(
        farge: UIColor,
        hjørneRadius: CGFloat = 12,
        kantBredde: CGFloat = 2,
        glødRadius: CGFloat = 8
    ) {
        layer.cornerRadius = hjørneRadius
        layer.borderWidth = kantBredde
        layer.borderColor = farge.cgColor
        CyberpunkTema.delt.leggTilNeonGlød(til: self, farge: farge, radius: glødRadius)
    }
}

// MARK: - Associated Object Keys
private struct AssocierteNøkler {  // 挪威语: Associated Keys
    static var skala = "skala"
    static var endreAlpha = "endreAlpha"
}

// MARK: - Interactive View Base Class

/// Base class for views with interactive touch feedback
/// 挪威语: Interaktiv = Interactive, Visning = View
class InteraktivVisning: UIView {

    private let skala: CGFloat
    private let endreAlpha: Bool

    init(skala: CGFloat = 0.92, endreAlpha: Bool = true) {
        self.skala = skala
        self.endreAlpha = endreAlpha
        super.init(frame: .zero)
        isUserInteractionEnabled = true
    }

    required init?(coder: NSCoder) {
        self.skala = 0.92
        self.endreAlpha = true
        super.init(coder: coder)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: self.skala, y: self.skala)
            if self.endreAlpha {
                self.alpha = 0.8
            }
        }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesEnded(touches, with: event)
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
            self.alpha = 1.0
        }
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesCancelled(touches, with: event)
        UIView.animate(withDuration: 0.1) {
            self.transform = .identity
            self.alpha = 1.0
        }
    }
}
