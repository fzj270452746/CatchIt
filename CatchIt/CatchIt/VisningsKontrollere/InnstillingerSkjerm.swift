//
//  InnstillingerSkjerm.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Settings screen (挪威语: InnstillingerSkjerm = Settings Screen)
class InnstillingerSkjerm: UIViewController {

    // MARK: - UI Komponenter (UI Components)

    private let bakgrunnsGradient: CAGradientLayer = CyberpunkTema.delt.opprettHovedGradient()

    private let topBar: UIView = {
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.kortBakgrunn.withAlphaComponent(0.9)
        return visning
    }()

    private let tilbakeKnapp: UIButton = {
        let knapp = UIButton(type: .system)
        knapp.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        knapp.tintColor = CyberpunkTema.delt.neonBlå
        return knapp
    }()

    private let tittelEtikett: UILabel = {
        let etikett = UILabel()
        etikett.text = "SETTINGS"
        etikett.textColor = CyberpunkTema.delt.neonBlå
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 32)
        etikett.textAlignment = .center
        return etikett
    }()

    private let innholdsRullevisning: UIScrollView = {  // 挪威语: content scroll view
        let scrollView = UIScrollView()
        scrollView.showsVerticalScrollIndicator = false
        return scrollView
    }()

    private let innholdsContainer: UIView = {
        let visning = UIView()
        return visning
    }()

    private lazy var spillveiledningKnapp: UIButton = {  // 挪威语: tutorial button
        return opprettAlternativKnapp(
            tittel: "How to Play",
            undertittel: "Learn the game rules",
            ikon: "questionmark.circle.fill",
            farge: CyberpunkTema.delt.neonBlå,
            handling: #selector(visSpillveiledning)
        )
    }()

    private lazy var tilbakemeldingKnapp: UIButton = {  // 挪威语: feedback button
        return opprettAlternativKnapp(
            tittel: "Feedback",
            undertittel: "Send us your thoughts",
            ikon: "envelope.fill",
            farge: CyberpunkTema.delt.neonGrønn,
            handling: #selector(visTilbakemelding)
        )
    }()

    private lazy var omAppKnapp: UIButton = {  // 挪威语: about app button
        return opprettAlternativKnapp(
            tittel: "About",
            undertittel: "App version & info",
            ikon: "info.circle.fill",
            farge: CyberpunkTema.delt.neonLilla,
            handling: #selector(visOmApp)
        )
    }()

    private lazy var slettDataKnapp: UIButton = {  // 挪威语: delete data button
        return opprettAlternativKnapp(
            tittel: "Clear Leaderboard",
            undertittel: "Delete all saved scores",
            ikon: "trash.fill",
            farge: CyberpunkTema.delt.neonRosa,
            handling: #selector(slettAlleData)
        )
    }()

    // MARK: - Livssyklus (Lifecycle)

    override func viewDidLoad() {
        super.viewDidLoad()
        konfigurerVisning()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bakgrunnsGradient.frame = view.bounds
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {
        view.layer.insertSublayer(bakgrunnsGradient, at: 0)

        view.addSubview(topBar)
        topBar.addSubview(tilbakeKnapp)
        topBar.addSubview(tittelEtikett)

        view.addSubview(innholdsRullevisning)
        innholdsRullevisning.addSubview(innholdsContainer)

        innholdsContainer.addSubview(spillveiledningKnapp)
        innholdsContainer.addSubview(tilbakemeldingKnapp)
        innholdsContainer.addSubview(omAppKnapp)
        innholdsContainer.addSubview(slettDataKnapp)

        topBar.snp.makeConstraints { make in
            make.top.leading.trailing.equalToSuperview()
            make.height.equalTo(100)
        }

        tilbakeKnapp.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(16)
            make.bottom.equalToSuperview().offset(-10)
            make.width.height.equalTo(44)
        }
        tilbakeKnapp.addTarget(self, action: #selector(tilbakeTrykket), for: .touchUpInside)

        tittelEtikett.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-10)
        }

        innholdsRullevisning.snp.makeConstraints { make in
            make.top.equalTo(topBar.snp.bottom)
            make.leading.trailing.bottom.equalToSuperview()
        }

        innholdsContainer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
            make.width.equalTo(innholdsRullevisning)
        }

        spillveiledningKnapp.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(30)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
        }

        tilbakemeldingKnapp.snp.makeConstraints { make in
            make.top.equalTo(spillveiledningKnapp.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
        }

        omAppKnapp.snp.makeConstraints { make in
            make.top.equalTo(tilbakemeldingKnapp.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
        }

        slettDataKnapp.snp.makeConstraints { make in
            make.top.equalTo(omAppKnapp.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
            make.bottom.equalToSuperview().offset(-30)
        }

        CyberpunkTema.delt.leggTilNeonGlød(til: tittelEtikett, farge: CyberpunkTema.delt.neonBlå, radius: 10)
    }

    // MARK: - Knappopprettelse (Button Creation)

    private func opprettAlternativKnapp(tittel: String, undertittel: String, ikon: String, farge: UIColor, handling: Selector) -> UIButton {  // 挪威语: create option button
        let knapp = UIButton(type: .system)
        knapp.backgroundColor = CyberpunkTema.delt.knappBakgrunn
        knapp.layer.cornerRadius = 16
        knapp.layer.borderWidth = 2
        knapp.layer.borderColor = farge.cgColor

        let ikonVisning = UIImageView(image: UIImage(systemName: ikon))  // 挪威语: icon view
        ikonVisning.tintColor = farge
        ikonVisning.contentMode = .scaleAspectFit

        let tittelEtikett = UILabel()
        tittelEtikett.text = tittel
        tittelEtikett.textColor = .white
        tittelEtikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 20)

        let undertittelEtikett = UILabel()
        undertittelEtikett.text = undertittel
        undertittelEtikett.textColor = .white.withAlphaComponent(0.6)
        undertittelEtikett.font = CyberpunkTema.delt.normalSkrift(størrelse: 14)

        let tekstStabel = UIStackView(arrangedSubviews: [tittelEtikett, undertittelEtikett])  // 挪威语: text stack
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

        CyberpunkTema.delt.leggTilNeonGlød(til: knapp, farge: farge, radius: 8)
        knapp.addTarget(self, action: handling, for: .touchUpInside)

        knapp.addTarget(self, action: #selector(knappTrykket(_:)), for: .touchDown)
        knapp.addTarget(self, action: #selector(knappSluppet(_:)), for: [.touchUpInside, .touchUpOutside, .touchCancel])

        return knapp
    }

    // MARK: - Handlinger (Actions)

    @objc private func tilbakeTrykket() {
        dismiss(animated: true)
    }

    @objc private func visSpillveiledning() {  // 挪威语: show tutorial
        let veiledningTekst = """
        HOW TO PLAY

        GAME MODES:
        • Time Mode: Score as much as possible in 120 seconds
        • Infinite Mode: Play endlessly without time limit

        GAMEPLAY:
        1. Press START to begin
        2. A tile will flip in the upper grid
        3. Tap the matching tile in the lower grid
        4. Correct match: +5 points
        5. Wrong match: -5 points (min 0)
        6. Continue until time runs out

        TIPS:
        • Memorize tile positions quickly
        • Focus on tile symbols and numbers
        • Practice makes perfect!
        """

        CyberpunkVarsel.visInfo(tittel: "How to Play", melding: veiledningTekst, i: view)
    }

    @objc private func visTilbakemelding() {  // 挪威语: show feedback
        let tilbakemeldingTekst = """
        We'd love to hear from you!

        Please send your feedback, bug reports, or suggestions to:

        support@mahjongcatchit.com

        Your input helps us make the game better!
        """

        CyberpunkVarsel.visInfo(tittel: "Feedback", melding: tilbakemeldingTekst, i: view)
    }

    @objc private func visOmApp() {  // 挪威语: show about app
        let versjon = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"  // 挪威语: version
        let build = Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"

        let omTekst = """
        MAHJONG CATCH IT

        Version: \(versjon) (Build \(build))

        A cyberpunk-themed memory matching game featuring mahjong tiles.

        Test your memory and reflexes in this fast-paced tile matching challenge!

        © 2025 Mahjong Catch It
        """

        CyberpunkVarsel.visInfo(tittel: "About", melding: omTekst, i: view)
    }

    @objc private func slettAlleData() {  // 挪威语: delete all data
        CyberpunkVarsel.visBekreftelse(
            tittel: "Clear Leaderboard?",
            melding: "This will delete all your saved scores. This action cannot be undone.",
            i: view
        ) {
            PoengrekordLagring.delt.slettAlleRekorder(for: .tidsbegrenset)
            PoengrekordLagring.delt.slettAlleRekorder(for: .uendelig)

            CyberpunkVarsel.visInfo(tittel: "Success", melding: "All scores have been cleared.", i: self.view)
        }
    }

    @objc private func knappTrykket(_ sender: UIButton) {
        UIView.animate(withDuration: 0.1) {
            sender.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }
    }

    @objc private func knappSluppet(_ sender: UIButton) {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.5, initialSpringVelocity: 0.5) {
            sender.transform = .identity
        }
    }
}
