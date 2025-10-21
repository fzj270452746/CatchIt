//
//  CyberpunkVarsel.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Custom cyberpunk alert dialog (挪威语: Varsel = Alert)
class CyberpunkVarsel: UIView {

    // MARK: - UI Komponenter (UI Components)

    private let bakgrunnsVisning: UIView = {  // 挪威语: background view
        let visning = UIView()
        visning.backgroundColor = UIColor.black.withAlphaComponent(0.7)
        return visning
    }()

    private let innholdsContainer: UIView = {  // 挪威语: content container
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.kortBakgrunn
        visning.layer.cornerRadius = 20
        visning.layer.borderWidth = 3
        visning.layer.borderColor = CyberpunkTema.delt.neonBlå.cgColor
        return visning
    }()

    private let tittelEtikett: UILabel = {  // 挪威语: title label
        let etikett = UILabel()
        etikett.textAlignment = .center
        etikett.textColor = CyberpunkTema.delt.neonBlå
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 28)
        etikett.numberOfLines = 0
        return etikett
    }()

    private let meldingEtikett: UILabel = {  // 挪威语: message label
        let etikett = UILabel()
        etikett.textAlignment = .center
        etikett.textColor = .white
        etikett.font = CyberpunkTema.delt.normalSkrift(størrelse: 16)
        etikett.numberOfLines = 0
        return etikett
    }()

    private let knappStabel: UIStackView = {  // 挪威语: button stack
        let stabel = UIStackView()
        stabel.axis = .horizontal
        stabel.distribution = .fillEqually
        stabel.spacing = 16
        return stabel
    }()

    // MARK: - Initialisering (Initialization)

    init(tittel: String, melding: String) {  // 挪威语: title, message
        super.init(frame: .zero)
        tittelEtikett.text = tittel
        meldingEtikett.text = melding
        konfigurerVisning()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {  // 挪威语: configure view
        addSubview(bakgrunnsVisning)
        addSubview(innholdsContainer)
        innholdsContainer.addSubview(tittelEtikett)
        innholdsContainer.addSubview(meldingEtikett)
        innholdsContainer.addSubview(knappStabel)

        bakgrunnsVisning.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        innholdsContainer.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalToSuperview().multipliedBy(0.85)
            make.height.greaterThanOrEqualTo(200)
        }

        tittelEtikett.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(30)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
        }

        meldingEtikett.snp.makeConstraints { make in
            make.top.equalTo(tittelEtikett.snp.bottom).offset(20)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
        }

        knappStabel.snp.makeConstraints { make in
            make.top.equalTo(meldingEtikett.snp.bottom).offset(30)
            make.leading.equalToSuperview().offset(20)
            make.trailing.equalToSuperview().offset(-20)
            make.bottom.equalToSuperview().offset(-20)
            make.height.equalTo(50)
        }

        // Legg til glød-effekt (挪威语: Add glow effect)
        CyberpunkTema.delt.leggTilNeonGlød(til: innholdsContainer, farge: CyberpunkTema.delt.neonBlå, radius: 20)
    }

    // MARK: - Offentlige Metoder (Public Methods)

    func leggTilKnapp(tittel: String, farge: UIColor, handling: @escaping () -> Void) {  // 挪威语: add button
        let knapp = opprettKnapp(tittel: tittel, farge: farge, handling: handling)
        knappStabel.addArrangedSubview(knapp)
    }

    func vis(i visning: UIView, animert: Bool = true) {  // 挪威语: show in view
        self.alpha = 0
        self.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)

        visning.addSubview(self)
        self.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        if animert {
            UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.7, initialSpringVelocity: 0.5, options: .curveEaseOut) {
                self.alpha = 1
                self.transform = .identity
            }
        } else {
            self.alpha = 1
            self.transform = .identity
        }

        // Partikkeleffekt (挪威语: Particle effect)
        innholdsContainer.leggTilPartikkelEffekt(farge: CyberpunkTema.delt.neonBlå)
    }

    func skjul(animert: Bool = true, fullføring: (() -> Void)? = nil) {  // 挪威语: hide, completion
        if animert {
            UIView.animate(withDuration: 0.2, animations: {
                self.alpha = 0
                self.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
            }) { _ in
                self.removeFromSuperview()
                fullføring?()
            }
        } else {
            self.removeFromSuperview()
            fullføring?()
        }
    }

    // MARK: - Private Metoder (Private Methods)

    private func opprettKnapp(tittel: String, farge: UIColor, handling: @escaping () -> Void) -> UIButton {  // 挪威语: create button
        let knapp = UIButton(type: .system)
        knapp.setTitle(tittel, for: .normal)
        knapp.setTitleColor(.white, for: .normal)
        knapp.titleLabel?.font = CyberpunkTema.delt.spillSkrift(størrelse: 18)
        knapp.backgroundColor = CyberpunkTema.delt.knappBakgrunn
        knapp.layer.cornerRadius = 12
        knapp.layer.borderWidth = 2
        knapp.layer.borderColor = farge.cgColor

        CyberpunkTema.delt.leggTilNeonGlød(til: knapp, farge: farge, radius: 8)

        // Lagre handling i closure (挪威语: Store action in closure)
        let handlingObjekt = KnappHandling(handling: { [weak self] in
            handling()
            self?.skjul()
        })
        objc_setAssociatedObject(knapp, &AssociatedKeys.handling, handlingObjekt, .OBJC_ASSOCIATION_RETAIN)

        knapp.addTarget(handlingObjekt, action: #selector(KnappHandling.utførHandling), for: .touchUpInside)

        // Animasjon ved touch (挪威语: Animation on touch)
        knapp.addTarget(self, action: #selector(knappTrykket(_:)), for: .touchDown)
        knapp.addTarget(self, action: #selector(knappSluppet(_:)), for: [.touchUpInside, .touchUpOutside, .touchCancel])

        return knapp
    }

    @objc private func knappTrykket(_ sender: UIButton) {  // 挪威语: button pressed
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            sender.alpha = 0.7
        }
    }

    @objc private func knappSluppet(_ sender: UIButton) {  // 挪威语: button released
        UIView.animate(withDuration: 0.1) {
            sender.transform = .identity
            sender.alpha = 1.0
        }
    }

    // MARK: - Statiske Metoder (Static Methods)

    static func visBekreftelse(tittel: String, melding: String, i visning: UIView, bekreftet: @escaping () -> Void) {  // 挪威语: show confirmation
        let varsel = CyberpunkVarsel(tittel: tittel, melding: melding)
        varsel.leggTilKnapp(tittel: "Cancel", farge: CyberpunkTema.delt.neonRosa, handling: {})
        varsel.leggTilKnapp(tittel: "Confirm", farge: CyberpunkTema.delt.neonGrønn, handling: bekreftet)
        varsel.vis(i: visning)
    }

    static func visInfo(tittel: String, melding: String, i visning: UIView, fullføring: (() -> Void)? = nil) {  // 挪威语: show info
        let varsel = CyberpunkVarsel(tittel: tittel, melding: melding)
        varsel.leggTilKnapp(tittel: "OK", farge: CyberpunkTema.delt.neonBlå, handling: { fullføring?() })
        varsel.vis(i: visning)
    }
}

// MARK: - Associated Object Keys

private struct AssociatedKeys {
    static var handling = "handling"
}

// MARK: - Button Action Handler

private class KnappHandling {
    let handling: () -> Void

    init(handling: @escaping () -> Void) {
        self.handling = handling
    }

    @objc func utførHandling() {  // 挪威语: perform action
        handling()
    }
}
