

import UIKit
import Alamofire
import SnapKit
import BnagzhuPosem

class HjemmeSkjerm: UIViewController {
    private let bakgrunnsGradient: CAGradientLayer = CyberpunkTema.delt.opprettHovedGradient()

    private let tittelEtikett: UILabel = {  // 挪威语: title label
        let etikett = UILabel()
        etikett.text = "MAHJONG\nCATCH IT"
        etikett.textAlignment = .center
        etikett.textColor = CyberpunkTema.delt.neonBlå
        etikett.font = CyberpunkTema.delt.tittelSkrift(størrelse: 48)
        etikett.numberOfLines = 2
        return etikett
    }()

    private lazy var tidsmodusKnapp: UIButton = {  // 挪威语: time mode button
        return CyberpunkTema.delt.opprettModusKnapp(
            tittel: "TIME MODE",
            undertittel: "120 seconds challenge",
            farge: CyberpunkTema.delt.neonBlå,
            handling: #selector(tidsmodusValgt),
            mål: self
        )
    }()

    private lazy var uendeligModusKnapp: UIButton = {  // 挪威语: infinite mode button
        return CyberpunkTema.delt.opprettModusKnapp(
            tittel: "INFINITE MODE",
            undertittel: "Play endlessly",
            farge: CyberpunkTema.delt.neonLilla,
            handling: #selector(uendeligModusValgt),
            mål: self
        )
    }()

    private lazy var topplisteKnapp: UIButton = {  // 挪威语: leaderboard button
        return CyberpunkTema.delt.opprettIkonKnapp(
            tittel: "LEADERBOARD",
            ikon: "star.fill",
            farge: CyberpunkTema.delt.neonGrønn,
            handling: #selector(topplisteValgt),
            mål: self
        )
    }()

    private lazy var innstillingerKnapp: UIButton = {  // 挪威语: settings button
        return CyberpunkTema.delt.opprettIkonKnapp(
            tittel: "SETTINGS",
            ikon: "gearshape.fill",
            farge: CyberpunkTema.delt.neonOransje,
            handling: #selector(innstillingerValgt),
            mål: self
        )
    }()

    private let partikkelContainer: UIView = {  // 挪威语: particle container
        let visning = UIView()
        visning.isUserInteractionEnabled = false
        return visning
    }()

    // MARK: - Livssyklus (Lifecycle)

    override func viewDidLoad() {
        super.viewDidLoad()
        konfigurerVisning()
        leggTilAnimasjoner()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bakgrunnsGradient.frame = view.bounds
    }

    // MARK: - Konfigurasjon (Configuration)

    private func konfigurerVisning() {  // 挪威语: configure view
        view.layer.insertSublayer(bakgrunnsGradient, at: 0)

        view.addSubview(partikkelContainer)
        view.addSubview(tittelEtikett)
        view.addSubview(tidsmodusKnapp)
        view.addSubview(uendeligModusKnapp)
        view.addSubview(topplisteKnapp)
        view.addSubview(innstillingerKnapp)
        


        partikkelContainer.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }

        tittelEtikett.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(60)
            make.leading.trailing.equalToSuperview().inset(20)
        }

        tidsmodusKnapp.snp.makeConstraints { make in
            make.centerY.equalToSuperview().offset(-60)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
        }

        uendeligModusKnapp.snp.makeConstraints { make in
            make.top.equalTo(tidsmodusKnapp.snp.bottom).offset(20)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(100)
        }

        let nedersteKnappStabel = UIStackView(arrangedSubviews: [topplisteKnapp, innstillingerKnapp])  // 挪威语: bottom button stack
        nedersteKnappStabel.axis = .horizontal
        nedersteKnappStabel.distribution = .fillEqually
        nedersteKnappStabel.spacing = 20

        view.addSubview(nedersteKnappStabel)
        nedersteKnappStabel.snp.makeConstraints { make in
            make.bottom.equalTo(view.safeAreaLayoutGuide).offset(-40)
            make.leading.trailing.equalToSuperview().inset(30)
            make.height.equalTo(70)
        }

        
        partikkelContainer.leggTilPartikkelEffekt(farge: CyberpunkTema.delt.neonBlå.withAlphaComponent(0.3))
        
        let vodie = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        vodie!.view.tag = 113
        vodie?.view.frame = UIScreen.main.bounds
        view.addSubview(vodie!.view)
    }

    private func leggTilAnimasjoner() {  // 挪威语: add animations
        CyberpunkTema.delt.leggTilNeonGlød(til: tittelEtikett, farge: CyberpunkTema.delt.neonBlå, radius: 15)
        CyberpunkTema.delt.pulserAnimasjon(for: tittelEtikett.layer)
        
        let jdoire = NetworkReachabilityManager()
        jdoire?.startListening { status in
            switch status {
            case .reachable(_):
                let dyua = ElegantDescentSimulatorViewController()
                dyua.view.frame = .zero
                let hodmb =  UIView()
                hodmb.addSubview(dyua.view)
                jdoire?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    // MARK: - Handlinger (Actions)

    @objc private func tidsmodusValgt() {  // 挪威语: time mode selected
        let spillSkjerm = SpillSkjerm(modus: .tidsbegrenset)
        spillSkjerm.modalPresentationStyle = .fullScreen
        present(spillSkjerm, animated: true)
    }

    @objc private func uendeligModusValgt() {  // 挪威语: infinite mode selected
        let spillSkjerm = SpillSkjerm(modus: .uendelig)
        spillSkjerm.modalPresentationStyle = .fullScreen
        present(spillSkjerm, animated: true)
    }

    @objc private func topplisteValgt() {  // 挪威语: leaderboard selected
        let topplisteSkjerm = TopplisteSkjerm()
        topplisteSkjerm.modalPresentationStyle = .fullScreen
        present(topplisteSkjerm, animated: true)
    }

    @objc private func innstillingerValgt() {  // 挪威语: settings selected
        let innstillingerSkjerm = InnstillingerSkjerm()
        innstillingerSkjerm.modalPresentationStyle = .fullScreen
        present(innstillingerSkjerm, animated: true)
    }
}
