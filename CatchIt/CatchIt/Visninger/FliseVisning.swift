//
//  FliseVisning.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Mahjong tile view (挪威语: FliseVisning = Tile View)
class FliseVisning: UIView {

    // MARK: - UI Komponenter (UI Components)

    private let bildeVisning: UIImageView = {  // 挪威语: image view
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.clipsToBounds = true
        return imageView
    }()

    private let kantGlød: CALayer = {  // 挪威语: border glow
        let layer = CALayer()
        return layer
    }()

    private var nåværendeFlise: MahjongFlise?  // 挪威语: current tile

    // MARK: - Initialisering (Initialization)

    override init(frame: CGRect) {
        super.init(frame: frame)
        konfigurerVisning()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        konfigurerVisning()
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {  // 挪威语: configure view
        backgroundColor = CyberpunkTema.delt.kortBakgrunn
        layer.cornerRadius = 8
        layer.borderWidth = 2
        layer.borderColor = CyberpunkTema.delt.neonBlå.withAlphaComponent(0.5).cgColor

        addSubview(bildeVisning)
        bildeVisning.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(4)
        }

        isUserInteractionEnabled = true
    }

    // MARK: - Offentlige Metoder (Public Methods)

    func konfigurerMedFlise(_ flise: MahjongFlise) {  // 挪威语: configure with tile
        nåværendeFlise = flise
        bildeVisning.image = UIImage(named: flise.bildeNavn)

        // Sett farge basert på type (挪威语: Set color based on type)
        let kantFarge: UIColor
        switch flise.type {
        case .dtesi:
            kantFarge = CyberpunkTema.delt.neonBlå
        case .oisbh:
            kantFarge = CyberpunkTema.delt.neonGrønn
        case .tunko:
            kantFarge = CyberpunkTema.delt.neonLilla
        case .voiue:
            kantFarge = CyberpunkTema.delt.neonOransje
        }

        layer.borderColor = kantFarge.cgColor
        CyberpunkTema.delt.leggTilNeonGlød(til: self, farge: kantFarge, radius: 5)
    }

    func visFliseBakside() {  // 挪威语: show tile back
        bildeVisning.image = UIImage(named: "bgsui-cover")
        layer.borderColor = CyberpunkTema.delt.neonBlå.withAlphaComponent(0.5).cgColor

        // Flip-animasjon (挪威语: Flip animation)
        UIView.transition(with: self, duration: 0.3, options: .transitionFlipFromRight, animations: {
            // Animasjonen kjøres automatisk
        })
    }

    func visFliseForside() {  // 挪威语: show tile front
        guard let flise = nåværendeFlise else { return }

        // Flip-animasjon (挪威语: Flip animation)
        UIView.transition(with: self, duration: 0.3, options: .transitionFlipFromLeft, animations: {
            self.bildeVisning.image = UIImage(named: flise.bildeNavn)
        })

        // Oppdater kant-effekt (挪威语: Update border effect)
        let kantFarge: UIColor
        switch flise.type {
        case .dtesi:
            kantFarge = CyberpunkTema.delt.neonBlå
        case .oisbh:
            kantFarge = CyberpunkTema.delt.neonGrønn
        case .tunko:
            kantFarge = CyberpunkTema.delt.neonLilla
        case .voiue:
            kantFarge = CyberpunkTema.delt.neonOransje
        }

        layer.borderColor = kantFarge.cgColor
        CyberpunkTema.delt.leggTilNeonGlød(til: self, farge: kantFarge, radius: 8)
        CyberpunkTema.delt.glødAnimasjon(for: layer, farge: kantFarge)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.92, y: 0.92)
            self.alpha = 0.8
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
