//
//  TopplisteSkjerm.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import UIKit
import SnapKit

/// Leaderboard screen (挪威语: TopplisteSkjerm = Leaderboard Screen)
class TopplisteSkjerm: UIViewController {

    // MARK: - Egenskaper (Properties)

    private var valgtModus: SpillModus = .tidsbegrenset  // 挪威语: selected mode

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
        etikett.text = "LEADERBOARD"
        etikett.textColor = CyberpunkTema.delt.neonBlå
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 32)
        etikett.textAlignment = .center
        return etikett
    }()

    private lazy var modusVelger: UISegmentedControl = {  // 挪威语: mode selector
        let items = ["Time Mode", "Infinite Mode"]
        let control = UISegmentedControl(items: items)
        control.selectedSegmentIndex = 0
        control.backgroundColor = CyberpunkTema.delt.knappBakgrunn
        control.selectedSegmentTintColor = CyberpunkTema.delt.neonBlå.withAlphaComponent(0.3)
        control.setTitleTextAttributes([.foregroundColor: UIColor.white, .font: CyberpunkTema.delt.spillSkrift(størrelse: 14)], for: .normal)
        control.setTitleTextAttributes([.foregroundColor: CyberpunkTema.delt.neonBlå, .font: CyberpunkTema.delt.spillSkrift(størrelse: 14)], for: .selected)
        control.addTarget(self, action: #selector(modusEndret), for: .valueChanged)
        return control
    }()

    private let topplisteTabell: UITableView = {  // 挪威语: leaderboard table
        let tabell = UITableView(frame: .zero, style: .plain)
        tabell.backgroundColor = .clear
        tabell.separatorStyle = .none
        tabell.showsVerticalScrollIndicator = false
        tabell.register(PoengrekordCelle.self, forCellReuseIdentifier: "PoengrekordCelle")
        return tabell
    }()

    private let tomDataEtikett: UILabel = {  // 挪威语: empty data label
        let etikett = UILabel()
        etikett.text = "No records yet.\nPlay a game to set a record!"
        etikett.textAlignment = .center
        etikett.textColor = .white.withAlphaComponent(0.5)
        etikett.font = CyberpunkTema.delt.normalSkrift(størrelse: 16)
        etikett.numberOfLines = 0
        etikett.isHidden = true
        return etikett
    }()

    private var rekorder: [Poengrekord] = []  // 挪威语: records

    // MARK: - Livssyklus (Lifecycle)

    override func viewDidLoad() {
        super.viewDidLoad()
        konfigurerVisning()
        lastInnRekorder()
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

        view.addSubview(modusVelger)
        view.addSubview(topplisteTabell)
        view.addSubview(tomDataEtikett)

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

        modusVelger.snp.makeConstraints { make in
            make.top.equalTo(topBar.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(44)
        }

        topplisteTabell.snp.makeConstraints { make in
            make.top.equalTo(modusVelger.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(20)
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-20)
        }

        tomDataEtikett.snp.makeConstraints { make in
            make.center.equalTo(topplisteTabell)
        }

        topplisteTabell.delegate = self
        topplisteTabell.dataSource = self

        CyberpunkTema.delt.leggTilNeonGlød(til: tittelEtikett, farge: CyberpunkTema.delt.neonBlå, radius: 10)
    }

    // MARK: - Data Lasting (Data Loading)

    private func lastInnRekorder() {  // 挪威语: load records
        rekorder = PoengrekordLagring.delt.hentAlleRekorder(for: valgtModus)
        topplisteTabell.reloadData()
        tomDataEtikett.isHidden = !rekorder.isEmpty
    }

    // MARK: - Handlinger (Actions)

    @objc private func tilbakeTrykket() {
        dismiss(animated: true)
    }

    @objc private func modusEndret(_ sender: UISegmentedControl) {  // 挪威语: mode changed
        valgtModus = sender.selectedSegmentIndex == 0 ? .tidsbegrenset : .uendelig
        lastInnRekorder()
    }
}

// MARK: - UITableViewDataSource

extension TopplisteSkjerm: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return rekorder.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let celle = tableView.dequeueReusableCell(withIdentifier: "PoengrekordCelle", for: indexPath) as! PoengrekordCelle
        let rekord = rekorder[indexPath.row]
        celle.konfigurerMedRekord(rekord, rangering: indexPath.row + 1)
        return celle
    }
}

// MARK: - UITableViewDelegate

extension TopplisteSkjerm: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
}

// MARK: - PoengrekordCelle (Score Record Cell)

class PoengrekordCelle: UITableViewCell {

    private let containerVisning: UIView = {  // 挪威语: container view
        let visning = UIView()
        visning.backgroundColor = CyberpunkTema.delt.kortBakgrunn.withAlphaComponent(0.8)
        visning.layer.cornerRadius = 12
        visning.layer.borderWidth = 2
        return visning
    }()

    private let rangeringEtikett: UILabel = {  // 挪威语: ranking label
        let etikett = UILabel()
        etikett.textAlignment = .center
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 28)
        return etikett
    }()

    private let poengEtikett: UILabel = {
        let etikett = UILabel()
        etikett.textAlignment = .left
        etikett.textColor = CyberpunkTema.delt.neonGrønn
        etikett.font = CyberpunkTema.delt.spillSkrift(størrelse: 24)
        return etikett
    }()

    private let datoEtikett: UILabel = {
        let etikett = UILabel()
        etikett.textAlignment = .right
        etikett.textColor = .white.withAlphaComponent(0.6)
        etikett.font = CyberpunkTema.delt.normalSkrift(størrelse: 12)
        return etikett
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        konfigurerCelle()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func konfigurerCelle() {  // 挪威语: configure cell
        backgroundColor = .clear
        selectionStyle = .none

        contentView.addSubview(containerVisning)
        containerVisning.addSubview(rangeringEtikett)
        containerVisning.addSubview(poengEtikett)
        containerVisning.addSubview(datoEtikett)

        containerVisning.snp.makeConstraints { make in
            make.edges.equalToSuperview().inset(UIEdgeInsets(top: 6, left: 0, bottom: 6, right: 0))
        }

        rangeringEtikett.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(20)
            make.centerY.equalToSuperview()
            make.width.equalTo(50)
        }

        poengEtikett.snp.makeConstraints { make in
            make.leading.equalTo(rangeringEtikett.snp.trailing).offset(10)
            make.centerY.equalToSuperview().offset(-8)
        }

        datoEtikett.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-20)
            make.centerY.equalToSuperview()
        }
    }

    func konfigurerMedRekord(_ rekord: Poengrekord, rangering: Int) {  // 挪威语: configure with record
        rangeringEtikett.text = "#\(rangering)"
        poengEtikett.text = "\(rekord.poeng) pts"

        let datoFormater = DateFormatter()  // 挪威语: date formatter
        datoFormater.dateFormat = "MMM d, yyyy"
        datoEtikett.text = datoFormater.string(from: rekord.dato)

        // Sett farge basert på rangering (挪威语: Set color based on ranking)
        let farge: UIColor
        switch rangering {
        case 1:
            farge = CyberpunkTema.delt.neonGrønn
        case 2:
            farge = CyberpunkTema.delt.neonBlå
        case 3:
            farge = CyberpunkTema.delt.neonLilla
        default:
            farge = CyberpunkTema.delt.neonBlå.withAlphaComponent(0.5)
        }

        rangeringEtikett.textColor = farge
        containerVisning.layer.borderColor = farge.cgColor

        if rangering <= 3 {
            CyberpunkTema.delt.leggTilNeonGlød(til: containerVisning, farge: farge, radius: 6)
        }
    }
}
