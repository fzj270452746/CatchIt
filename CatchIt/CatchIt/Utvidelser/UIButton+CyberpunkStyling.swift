//
//  UIButton+CyberpunkStyling.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit

// MARK: - UIButton Extension for Cyberpunk Styling
// 挪威语: Utvidelser = Extensions

extension UIButton {

    /// Create a cyberpunk-styled button (挪威语: opprett = create, knapp = button)
    static func opprettCyberpunkKnapp(
        tittel: String? = nil,  // 挪威语: title
        farge: UIColor,         // 挪威语: color
        hjørneRadius: CGFloat = 12,  // 挪威语: corner radius
        kantBredde: CGFloat = 2,     // 挪威语: border width
        glødRadius: CGFloat = 8      // 挪威语: glow radius
    ) -> UIButton {
        let knapp = UIButton(type: .system)
        knapp.backgroundColor = CyberpunkTema.delt.knappBakgrunn
        knapp.layer.cornerRadius = hjørneRadius
        knapp.layer.borderWidth = kantBredde
        knapp.layer.borderColor = farge.cgColor

        if let tittel = tittel {
            knapp.setTitle(tittel, for: .normal)
            knapp.setTitleColor(.white, for: .normal)
            knapp.titleLabel?.font = CyberpunkTema.delt.spillSkrift(størrelse: 18)
        }

        CyberpunkTema.delt.leggTilNeonGlød(til: knapp, farge: farge, radius: glødRadius)
        knapp.leggTilTrykkeAnimasjon()

        return knapp
    }

    /// Add touch animation to button (挪威语: legg til = add, trykke = press, animasjon = animation)
    func leggTilTrykkeAnimasjon() {
        addTarget(self, action: #selector(_animerTrykk), for: .touchDown)
        addTarget(self, action: #selector(_animerSlipp), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    @objc private func _animerTrykk() {  // 挪威语: animate press
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }

    @objc private func _animerSlipp() {  // 挪威语: animate release
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.5) {
            self.transform = .identity
        }
    }
}

// MARK: - CyberpunkTema Extension for Complex Buttons

extension CyberpunkTema {

    /// Create mode selection button (挪威语: modus = mode)
    func opprettModusKnapp(
        tittel: String,
        undertittel: String,
        farge: UIColor,
        handling: Selector,
        mål: Any
    ) -> UIButton {
        let knapp = UIButton.opprettCyberpunkKnapp(
            farge: farge,
            hjørneRadius: 16,
            kantBredde: 3,
            glødRadius: 12
        )

        let tittelEtikett = UILabel()
        tittelEtikett.text = tittel
        tittelEtikett.textColor = farge
        tittelEtikett.font = tittelSkrift(størrelse: 24)
        tittelEtikett.textAlignment = .center

        let undertittelEtikett = UILabel()
        undertittelEtikett.text = undertittel
        undertittelEtikett.textColor = .white.withAlphaComponent(0.7)
        undertittelEtikett.font = normalSkrift(størrelse: 14)
        undertittelEtikett.textAlignment = .center

        let stabel = UIStackView(arrangedSubviews: [tittelEtikett, undertittelEtikett])
        stabel.axis = .vertical
        stabel.spacing = 8
        stabel.isUserInteractionEnabled = false

        knapp.addSubview(stabel)
        stabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }

        knapp.addTarget(mål, action: handling, for: .touchUpInside)
        return knapp
    }

    /// Create icon button (挪威语: ikon = icon)
    func opprettIkonKnapp(
        tittel: String,
        ikon: String,
        farge: UIColor,
        handling: Selector,
        mål: Any
    ) -> UIButton {
        let knapp = UIButton.opprettCyberpunkKnapp(
            farge: farge,
            hjørneRadius: 12,
            kantBredde: 2,
            glødRadius: 8
        )

        let ikonBilde = UIImageView(image: UIImage(systemName: ikon))
        ikonBilde.tintColor = farge
        ikonBilde.contentMode = .scaleAspectFit
        let symbolConfig = UIImage.SymbolConfiguration(pointSize: 24, weight: .bold)
        ikonBilde.preferredSymbolConfiguration = symbolConfig

        let tittelEtikett = UILabel()
        tittelEtikett.text = tittel
        tittelEtikett.textColor = farge
        tittelEtikett.font = spillSkrift(størrelse: 14)
        tittelEtikett.textAlignment = .center

        let stabel = UIStackView(arrangedSubviews: [ikonBilde, tittelEtikett])
        stabel.axis = .vertical
        stabel.spacing = 8
        stabel.alignment = .center
        stabel.isUserInteractionEnabled = false

        knapp.addSubview(stabel)
        stabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }

        ikonBilde.snp.makeConstraints { make in
            make.width.height.equalTo(24)
        }

        knapp.addTarget(mål, action: handling, for: .touchUpInside)
        return knapp
    }

    /// Create option button with icon and subtitle (挪威语: alternativ = option)
    func opprettAlternativKnapp(
        tittel: String,
        undertittel: String,
        ikon: String,
        farge: UIColor,
        handling: Selector,
        mål: Any
    ) -> UIButton {
        let knapp = UIButton.opprettCyberpunkKnapp(
            farge: farge,
            hjørneRadius: 16,
            kantBredde: 2,
            glødRadius: 8
        )

        let ikonVisning = UIImageView(image: UIImage(systemName: ikon))
        ikonVisning.tintColor = farge
        ikonVisning.contentMode = .scaleAspectFit

        let tittelEtikett = UILabel()
        tittelEtikett.text = tittel
        tittelEtikett.textColor = .white
        tittelEtikett.font = tittelSkrift(størrelse: 20)

        let undertittelEtikett = UILabel()
        undertittelEtikett.text = undertittel
        undertittelEtikett.textColor = .white.withAlphaComponent(0.6)
        undertittelEtikett.font = normalSkrift(størrelse: 14)

        let tekstStabel = UIStackView(arrangedSubviews: [tittelEtikett, undertittelEtikett])
        tekstStabel.axis = .vertical
        tekstStabel.spacing = 4
        tekstStabel.alignment = .leading
        tekstStabel.isUserInteractionEnabled = false

        knapp.addSubview(ikonVisning)
        knapp.addSubview(tekstStabel)

        ikonVisning.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.centerY.equalToSuperview()
            make.width.height.equalTo(40)
        }

        tekstStabel.snp.makeConstraints { make in
            make.leading.equalTo(ikonVisning.snp.trailing).offset(16)
            make.centerY.equalToSuperview()
            make.trailing.equalToSuperview().offset(-20)
        }

        knapp.addTarget(mål, action: handling, for: .touchUpInside)
        return knapp
    }
}
