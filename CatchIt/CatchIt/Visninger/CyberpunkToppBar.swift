//
//  CyberpunkToppBar.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Reusable cyberpunk-styled top navigation bar (挪威语: ToppBar = TopBar)
class CyberpunkToppBar: UIView {

    // MARK: - UI Komponenter (UI Components)

    private let containerVisning: UIView = {  // 挪威语: container view
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.kortBakgrunn.withAlphaComponent(0.9)
        return visning
    }()

    let tilbakeKnapp: UIButton = {  // 挪威语: back button
        let knapp = UIButton(type: .system)
        knapp.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        knapp.tintColor = CyberpunkTema.delt.neonBlå
        return knapp
    }()

    let tittelEtikett: UILabel = {  // 挪威语: title label
        let etikett = UILabel()
        etikett.textAlignment = .center
        etikett.textColor = CyberpunkTema.delt.neonBlå
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 32)
        return etikett
    }()

    var tilbakeHandling: (() -> Void)?  // 挪威语: back action

    // MARK: - Initialisering (Initialization)

    init(tittel: String) {
        super.init(frame: .zero)
        tittelEtikett.text = tittel
        konfigurerVisning()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {
        addSubview(containerVisning)
        containerVisning.addSubview(tilbakeKnapp)
        containerVisning.addSubview(tittelEtikett)

        containerVisning.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        tilbakeKnapp.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.bottom.equalToSuperview().offset(-10)
            make.width.height.equalTo(44)
        }

        tittelEtikett.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-10)
        }

        tilbakeKnapp.addTarget(self, action: #selector(tilbakeTrykket), for: .touchUpInside)
    }

    // MARK: - Offentlige Metoder (Public Methods)

    func konfigurerConstraints(i overordnetVisning: UIView) {  // 挪威语: configure constraints in parent view
        self.snp.makeConstraints { make in
            make.top.leading.trailing.equalTo(overordnetVisning)
            make.height.equalTo(100)
        }
    }

    @objc private func tilbakeTrykket() {
        tilbakeHandling?()
    }
}
