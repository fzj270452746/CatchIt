//
//  SpillSkjerm.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Game screen view controller (挪威语: SpillSkjerm = Game Screen)
class SpillSkjerm: UIViewController {

    // MARK: - Egenskaper (Properties)

    private let spillLeder: SpillLeder  // 挪威语: game manager
    private var øvreFliseVisninger: [FliseVisning] = []  // 挪威语: upper tile views
    private var nedreFliseVisninger: [FliseVisning] = []  // 挪威语: lower tile views

    // MARK: - UI Komponenter (UI Components)

    private let bakgrunnsGradient: CAGradientLayer = CyberpunkTema.delt.opprettHovedGradient()

    private let topBar: UIView = {  // 挪威语: top bar
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.kortBakgrunn.withAlphaComponent(0.9)
        return visning
    }()

    private let tilbakeKnapp: UIButton = {  // 挪威语: back button
        let knapp = UIButton(type: .system)
        knapp.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        knapp.tintColor = CyberpunkTema.delt.neonBlå
        return knapp
    }()

    private let poengEtikett: UILabel = {  // 挪威语: score label
        let etikett = UILabel()
        etikett.text = "SCORE: 0"
        etikett.textColor = CyberpunkTema.delt.neonGrønn
        etikett.font = CyberpunkTema.delt.spillSkrift(størrelse: 20)
        etikett.textAlignment = .center
        return etikett
    }()

    private let tidEtikett: UILabel = {  // 挪威语: time label
        let etikett = UILabel()
        etikett.text = "120.0s"
        etikett.textColor = CyberpunkTema.delt.neonOransje
        etikett.font = CyberpunkTema.delt.spillSkrift(størrelse: 20)
        etikett.textAlignment = .center
        return etikett
    }()

    private let øvreRutenett: UIView = {  // 挪威语: upper grid
        let visning = UIView()
        visning.backgroundColor = .clear
        return visning
    }()

    private let nedreRutenett: UIView = {  // 挪威语: lower grid
        let visning = UIView()
        visning.backgroundColor = .clear
        return visning
    }()

    private let rutenettSeparator: UIView = {  // 挪威语: grid separator
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.neonRosa.withAlphaComponent(0.5)
        return visning
    }()

    private lazy var startKnapp: UIButton = {  // 挪威语: start button
        let knapp = UIButton(type: .system)
        knapp.setTitle("START", for: .normal)
        knapp.setTitleColor(.white, for: .normal)
        knapp.titleLabel?.font = CyberpunkTema.delt.tittelSkrift(størrelse: 32)
        knapp.backgroundColor = CyberpunkTema.delt.knappBakgrunn
        knapp.layer.cornerRadius = 20
        knapp.layer.borderWidth = 3
        knapp.layer.borderColor = CyberpunkTema.delt.neonGrønn.cgColor
        CyberpunkTema.delt.leggTilNeonGlød(til: knapp, farge: CyberpunkTema.delt.neonGrønn, radius: 15)
        knapp.addTarget(self, action: #selector(startKnappTrykket), for: .touchUpInside)
        return knapp
    }()

    private let instruksjonEtikett: UILabel = {  // 挪威语: instruction label
        let etikett = UILabel()
        etikett.text = "Press START to begin!"
        etikett.textColor = .white
        etikett.font = CyberpunkTema.delt.normalSkrift(størrelse: 16)
        etikett.textAlignment = .center
        return etikett
    }()

    // MARK: - Initialisering (Initialization)

    init(modus: SpillModus) {
        self.spillLeder = SpillLeder(modus: modus)
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Livssyklus (Lifecycle)

    override func viewDidLoad() {
        super.viewDidLoad()
        spillLeder.delegat = self
        konfigurerVisning()
        opprettFliseVisninger()

        // Skjul tid-etikett for uendelig modus (挪威语: Hide time label for infinite mode)
        tidEtikett.isHidden = spillLeder.modus == .uendelig
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bakgrunnsGradient.frame = view.bounds
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {  // 挪威语: configure view
        view.layer.insertSublayer(bakgrunnsGradient, at: 0)

        view.addSubview(topBar)
        topBar.addSubview(tilbakeKnapp)
        topBar.addSubview(poengEtikett)
        topBar.addSubview(tidEtikett)

        view.addSubview(øvreRutenett)
        view.addSubview(rutenettSeparator)
        view.addSubview(nedreRutenett)
        view.addSubview(instruksjonEtikett)
        view.addSubview(startKnapp)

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

        poengEtikett.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().offset(-10)
        }

        tidEtikett.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-16)
            make.bottom.equalToSuperview().offset(-10)
        }

        let rutenettStørrelse = min(view.bounds.width - 40, (view.bounds.height - 120) / 2.5)  // 挪威语: grid size

        øvreRutenett.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(topBar.snp.bottom).offset(20)
            make.width.height.equalTo(rutenettStørrelse)
        }

        rutenettSeparator.snp.makeConstraints { make in
            make.top.equalTo(øvreRutenett.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.height.equalTo(2)
        }

        nedreRutenett.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(rutenettSeparator.snp.bottom).offset(20)
            make.width.height.equalTo(rutenettStørrelse)
        }

        startKnapp.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(200)
            make.height.equalTo(80)
        }

        instruksjonEtikett.snp.makeConstraints { make in
            make.top.equalTo(startKnapp.snp.bottom).offset(20)
            make.centerX.equalToSuperview()
        }
    }

    private func opprettFliseVisninger() {  // 挪威语: create tile views
        let mellomrom: CGFloat = 4  // 挪威语: spacing

        // Opprett 16 øvre flisevisninger med bakside (挪威语: Create 16 upper tile views with back)
        for i in 0..<16 {
            let fliseVisning = FliseVisning()
            fliseVisning.visFliseBakside()
            øvreRutenett.addSubview(fliseVisning)
            øvreFliseVisninger.append(fliseVisning)

            let rad = i / 4  // 挪威语: row (0-3)
            let kolonne = i % 4  // 挪威语: column (0-3)

            fliseVisning.snp.makeConstraints { make in
                // Bredde og høyde: 1/4 av container minus mellomrom
                make.width.equalToSuperview().multipliedBy(0.24)
                make.height.equalToSuperview().multipliedBy(0.24)

                // Posisjonering basert på tidligere elementer
                if kolonne > 0 {
                    make.leading.equalTo(øvreFliseVisninger[i - 1].snp.trailing).offset(mellomrom)
                } else {
                    make.leading.equalToSuperview().offset(mellomrom)
                }

                if rad > 0 {
                    make.top.equalTo(øvreFliseVisninger[i - 4].snp.bottom).offset(mellomrom)
                } else {
                    make.top.equalToSuperview().offset(mellomrom)
                }
            }
        }

        // Opprett 16 nedre flisevisninger (挪威语: Create 16 lower tile views)
        for i in 0..<16 {
            let fliseVisning = FliseVisning()
            fliseVisning.tag = i
            fliseVisning.isUserInteractionEnabled = true
            let tap = UITapGestureRecognizer(target: self, action: #selector(nedreFliseTrykket(_:)))
            fliseVisning.addGestureRecognizer(tap)

            let flise = spillLeder.hentNedreFlise(vedIndeks: i)
            fliseVisning.konfigurerMedFlise(flise)

            nedreRutenett.addSubview(fliseVisning)
            nedreFliseVisninger.append(fliseVisning)

            let rad = i / 4
            let kolonne = i % 4

            fliseVisning.snp.makeConstraints { make in
                make.width.equalToSuperview().multipliedBy(0.24)
                make.height.equalToSuperview().multipliedBy(0.24)

                if kolonne > 0 {
                    make.leading.equalTo(nedreFliseVisninger[i - 1].snp.trailing).offset(mellomrom)
                } else {
                    make.leading.equalToSuperview().offset(mellomrom)
                }

                if rad > 0 {
                    make.top.equalTo(nedreFliseVisninger[i - 4].snp.bottom).offset(mellomrom)
                } else {
                    make.top.equalToSuperview().offset(mellomrom)
                }
            }
        }
    }

    // MARK: - Handlinger (Actions)

    @objc private func startKnappTrykket() {  // 挪威语: start button pressed
        startKnapp.isHidden = true
        instruksjonEtikett.isHidden = true
        spillLeder.startSpill()
    }

    @objc private func tilbakeTrykket() {  // 挪威语: back pressed
        if spillLeder.tilstand == .pågår {
            CyberpunkVarsel.visBekreftelse(
                tittel: "Exit Game?",
                melding: "Your progress will be lost.",
                i: view
            ) { [weak self] in
                self?.spillLeder.stoppSpill()
                self?.dismiss(animated: true)
            }
        } else {
            dismiss(animated: true)
        }
    }

    @objc private func nedreFliseTrykket(_ gesture: UITapGestureRecognizer) {  // 挪威语: lower tile tapped
        guard let fliseVisning = gesture.view as? FliseVisning else { return }
        spillLeder.velgFlise(vedIndeks: fliseVisning.tag)
    }
}

// MARK: - SpillLederDelegat

extension SpillSkjerm: SpillLederDelegat {
    func spillDidOppdaterPoeng(_ poeng: Int) {  // 挪威语: game did update score
        poengEtikett.text = "SCORE: \(poeng)"
        CyberpunkTema.delt.skalerAnimasjon(for: poengEtikett, til: 1.2, varighet: 0.15)
    }

    func spillDidOppdaterTid(_ tid: TimeInterval) {  // 挪威语: game did update time
        tidEtikett.text = String(format: "%.1fs", tid)

        if tid <= 10 && tid > 0 {
            tidEtikett.textColor = CyberpunkTema.delt.neonRosa
            CyberpunkTema.delt.pulserAnimasjon(for: tidEtikett.layer)
        }
    }

    func spillDidViseNyFlise(_ flise: MahjongFlise, vedIndeks indeks: Int) {  // 挪威语: game did show new tile
        let fliseVisning = øvreFliseVisninger[indeks]
        fliseVisning.konfigurerMedFlise(flise)
        fliseVisning.visFliseForside()
    }

    func spillDidSkjuleFlise(vedIndeks indeks: Int) {  // 挪威语: game did hide tile
        let fliseVisning = øvreFliseVisninger[indeks]
        fliseVisning.visFliseBakside()
    }

    func spillDidFullføre(medPoeng poeng: Int) {  // 挪威语: game did complete with score
        // Lagre poeng hvis > 0 (挪威语: Save score if > 0)
        if poeng > 0 {
            let rekord = Poengrekord(modus: spillLeder.modus, poeng: poeng)
            PoengrekordLagring.delt.lagrePoeng(rekord)
        }

        // Vis resultat-dialog (挪威语: Show result dialog)
        let melding = poeng > 0 ? "Your final score: \(poeng)\nWell done!" : "Keep practicing!"
        CyberpunkVarsel.visInfo(
            tittel: "Game Over",
            melding: melding,
            i: view
        ) { [weak self] in
            self?.dismiss(animated: true)
        }
    }

    func spillDidVisFeil(vedIndeks indeks: Int) {  // 挪威语: game did show error
        let fliseVisning = nedreFliseVisninger[indeks]

        // Feil-animasjon (挪威语: Error animation)
        let originalBakgrunn = fliseVisning.backgroundColor
        UIView.animate(withDuration: 0.2, animations: {
            fliseVisning.backgroundColor = CyberpunkTema.delt.neonRosa.withAlphaComponent(0.5)
            fliseVisning.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
        }) { _ in
            UIView.animate(withDuration: 0.2) {
                fliseVisning.backgroundColor = originalBakgrunn
                fliseVisning.transform = .identity
            }
        }
    }
}
