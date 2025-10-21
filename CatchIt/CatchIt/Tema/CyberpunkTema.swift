//
//  CyberpunkTema.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit

/// Cyberpunk theme manager (挪威语: Tema = Theme)
class CyberpunkTema {
    static let delt = CyberpunkTema()  // 挪威语: shared

    // MARK: - Farger (Colors)

    /// Neon colors
    let neonBlå = UIColor(red: 0.0, green: 0.9, blue: 1.0, alpha: 1.0)        // 挪威语: blue
    let neonRosa = UIColor(red: 1.0, green: 0.0, blue: 0.6, alpha: 1.0)       // 挪威语: pink
    let neonLilla = UIColor(red: 0.7, green: 0.0, blue: 1.0, alpha: 1.0)      // 挪威语: purple
    let neonGrønn = UIColor(red: 0.0, green: 1.0, blue: 0.4, alpha: 1.0)      // 挪威语: green
    let neonOransje = UIColor(red: 1.0, green: 0.4, blue: 0.0, alpha: 1.0)    // 挪威语: orange

    /// Background colors
    let mørkeBlå = UIColor(red: 0.05, green: 0.08, blue: 0.15, alpha: 1.0)    // 挪威语: dark blue
    let mørkeRød = UIColor(red: 0.15, green: 0.02, blue: 0.08, alpha: 1.0)     // 挪威语: dark red
    let svart = UIColor(red: 0.02, green: 0.02, blue: 0.05, alpha: 1.0)        // 挪威语: black

    /// UI element colors
    let knappBakgrunn = UIColor(red: 0.1, green: 0.15, blue: 0.25, alpha: 0.9) // 挪威语: button background
    let kortBakgrunn = UIColor(red: 0.08, green: 0.12, blue: 0.20, alpha: 0.95) // 挪威语: card background

    // MARK: - Gradient Backgrounds

    func opprettHovedGradient() -> CAGradientLayer {  // 挪威语: create main gradient
        let gradient = CAGradientLayer()
        gradient.colors = [
            mørkeBlå.cgColor,
            svart.cgColor,
            mørkeRød.cgColor
        ]
        gradient.locations = [0.0, 0.5, 1.0]
        gradient.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradient.endPoint = CGPoint(x: 1.0, y: 1.0)
        return gradient
    }

    func opprettKnappGradient() -> CAGradientLayer {  // 挪威语: create button gradient
        let gradient = CAGradientLayer()
        gradient.colors = [
            neonBlå.withAlphaComponent(0.3).cgColor,
            neonLilla.withAlphaComponent(0.3).cgColor
        ]
        gradient.startPoint = CGPoint(x: 0.0, y: 0.0)
        gradient.endPoint = CGPoint(x: 1.0, y: 1.0)
        return gradient
    }

    // MARK: - Neon Glow Effect

    func leggTilNeonGlød(til view: UIView, farge: UIColor, radius: CGFloat = 10.0) {  // 挪威语: add neon glow
        view.layer.shadowColor = farge.cgColor
        view.layer.shadowOffset = .zero
        view.layer.shadowRadius = radius
        view.layer.shadowOpacity = 0.8
        view.layer.masksToBounds = false
    }

    // MARK: - Fonts

    func tittelSkrift(størrelse: CGFloat) -> UIFont {  // 挪威语: title font, size
        return UIFont.boldSystemFont(ofSize: størrelse)
    }

    func spillSkrift(størrelse: CGFloat) -> UIFont {  // 挪威语: game font
        return UIFont.monospacedSystemFont(ofSize: størrelse, weight: .medium)
    }

    func normalSkrift(størrelse: CGFloat) -> UIFont {  // 挪威语: normal font
        return UIFont.systemFont(ofSize: størrelse, weight: .regular)
    }

    // MARK: - Animations

    func pulserAnimasjon(for layer: CALayer) {  // 挪威语: pulse animation
        let pulseAnimation = CABasicAnimation(keyPath: "opacity")
        pulseAnimation.duration = 1.5
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 0.3
        pulseAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        pulseAnimation.autoreverses = true
        pulseAnimation.repeatCount = .infinity
        layer.add(pulseAnimation, forKey: "pulserAnimasjon")
    }

    func glødAnimasjon(for layer: CALayer, farge: UIColor) {  // 挪威语: glow animation
        let glowAnimation = CABasicAnimation(keyPath: "shadowRadius")
        glowAnimation.duration = 1.0
        glowAnimation.fromValue = 5
        glowAnimation.toValue = 15
        glowAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        glowAnimation.autoreverses = true
        glowAnimation.repeatCount = .infinity

        layer.shadowColor = farge.cgColor
        layer.shadowOpacity = 0.8
        layer.shadowOffset = .zero
        layer.add(glowAnimation, forKey: "glødAnimasjon")
    }

    func skalerAnimasjon(for view: UIView, fra: CGFloat = 1.0, til: CGFloat = 1.1, varighet: CFTimeInterval = 0.2) {  // 挪威语: scale animation
        let scaleAnimation = CABasicAnimation(keyPath: "transform.scale")
        scaleAnimation.fromValue = fra
        scaleAnimation.toValue = til
        scaleAnimation.duration = varighet
        scaleAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
        scaleAnimation.autoreverses = true
        view.layer.add(scaleAnimation, forKey: "skalerAnimasjon")
    }
}

// MARK: - UIView Extension for Cyberpunk Styling

extension UIView {
    func anvendCyberpunkStil(bakgrunnsFarge: UIColor? = nil, kantFarge: UIColor, kantBredde: CGFloat = 2.0, hjørneRadius: CGFloat = 12.0) {  // 挪威语: apply cyberpunk style
        if let bakgrunn = bakgrunnsFarge {
            self.backgroundColor = bakgrunn
        }
        self.layer.borderColor = kantFarge.cgColor
        self.layer.borderWidth = kantBredde
        self.layer.cornerRadius = hjørneRadius
        CyberpunkTema.delt.leggTilNeonGlød(til: self, farge: kantFarge)
    }

    func leggTilPartikkelEffekt(farge: UIColor) {  // 挪威语: add particle effect
        let emitter = CAEmitterLayer()
        emitter.emitterPosition = CGPoint(x: bounds.width / 2, y: bounds.height / 2)
        emitter.emitterSize = bounds.size
        emitter.emitterShape = .rectangle

        let celle = CAEmitterCell()  // 挪威语: cell
        celle.birthRate = 3
        celle.lifetime = 2.0
        celle.velocity = 50
        celle.velocityRange = 30
        celle.emissionRange = .pi * 2
        celle.scale = 0.05
        celle.scaleRange = 0.03
        celle.alphaSpeed = -0.5
        celle.contents = opprettPartikkelBilde(farge: farge).cgImage

        emitter.emitterCells = [celle]
        layer.addSublayer(emitter)
    }

    private func opprettPartikkelBilde(farge: UIColor) -> UIImage {  // 挪威语: create particle image
        let størrelse = CGSize(width: 10, height: 10)
        UIGraphicsBeginImageContextWithOptions(størrelse, false, 0)
        let kontekst = UIGraphicsGetCurrentContext()
        kontekst?.setFillColor(farge.cgColor)
        kontekst?.fillEllipse(in: CGRect(origin: .zero, size: størrelse))
        let bilde = UIGraphicsGetImageFromCurrentImageContext() ?? UIImage()
        UIGraphicsEndImageContext()
        return bilde
    }
}
