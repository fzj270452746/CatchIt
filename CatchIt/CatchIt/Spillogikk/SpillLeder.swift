//
//  SpillLeder.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import Foundation

/// Game state (挪威语: SpillTilstand = Game State)
enum SpillTilstand {
    case ikkeBegynt     // 挪威语: not started
    case pågår          // 挪威语: ongoing
    case pause          // 挪威语: pause
    case avsluttet      // 挪威语: finished
}

/// Game manager protocol (挪威语: SpillLederDelegat = Game Manager Delegate)
protocol SpillLederDelegat: AnyObject {
    func spillDidOppdaterPoeng(_ poeng: Int)  // 挪威语: game did update score
    func spillDidOppdaterTid(_ tid: TimeInterval)  // 挪威语: game did update time
    func spillDidViseNyFlise(_ flise: MahjongFlise, vedIndeks indeks: Int)  // 挪威语: game did show new tile at index
    func spillDidSkjuleFlise(vedIndeks indeks: Int)  // 挪威语: game did hide tile
    func spillDidFullføre(medPoeng poeng: Int)  // 挪威语: game did complete with score
    func spillDidVisFeil(vedIndeks indeks: Int)  // 挪威语: game did show error
}

/// Main game logic manager (挪威语: SpillLeder = Game Manager)
class SpillLeder {
    // MARK: - Egenskaper (Properties)

    weak var delegat: SpillLederDelegat?
    private(set) var modus: SpillModus
    private(set) var tilstand: SpillTilstand = .ikkeBegynt
    private(set) var poeng: Int = 0  // 挪威语: score
    private(set) var gjenværendeTid: TimeInterval = 120.0  // 挪威语: remaining time

    private var alleFliser: [MahjongFlise] = []  // 挪威语: all tiles
    private var øvreRutenettFliser: [MahjongFlise] = []  // 挪威语: upper grid tiles
    private var nedreRutenettFliser: [MahjongFlise] = []  // 挪威语: lower grid tiles

    private var nåværendeFliser: [MahjongFlise] = []  // 挪威语: current tiles (支持多张)
    private var nåværendeØvreIndekser: [Int] = []  // 挪威语: current upper indices (多个索引)

    private var tidtaker: Timer?  // 挪威语: timer
    private var spillStartTid: Date?  // 挪威语: game start time
    private var automatiskFliseTimer: Timer?  // 挪威语: automatic tile timer

    private let poengPerRiktig = 5  // 挪威语: points per correct
    private let poengPerFeil = 5    // 挪威语: points per error

    // 难度等级配置 (挪威语: difficulty level configuration)
    private let vanskelighetsgrad: [(poengTerskel: Int, antallFliser: Int)] = [  // 挪威语: difficulty levels (score threshold, tile count)
        (0, 1),      // 0-49分: 1张牌
        (50, 2),     // 50-149分: 2张牌
        (150, 3),    // 150-299分: 3张牌
        (300, 4),    // 300-499分: 4张牌
        (500, 5)     // 500+分: 5张牌
    ]

    // MARK: - Initialisering (Initialization)

    init(modus: SpillModus) {
        self.modus = modus
        opprettAlleFliser()
        stokkeOgFordelFliser()  // 初始化时就分配牌组
    }

    // MARK: - Offentlige Metoder (Public Methods)

    func startSpill() {  // 挪威语: start game
        tilstand = .pågår
        poeng = 0
        spillStartTid = Date()

        // 不要重新洗牌！上下网格必须一致
        // stokkeOgFordelFliser() - 已在init中调用

        if modus == .tidsbegrenset {
            gjenværendeTid = 120.0
            startTidtaker()
        }

        visNesteFlise()
    }

    func stoppSpill() {  // 挪威语: stop game
        tilstand = .avsluttet
        tidtaker?.invalidate()
        automatiskFliseTimer?.invalidate()
        tidtaker = nil
        automatiskFliseTimer = nil
    }

    func velgFlise(vedIndeks indeks: Int) {  // 挪威语: select tile at index
        guard tilstand == .pågår else { return }
        guard !nåværendeFliser.isEmpty, !nåværendeØvreIndekser.isEmpty else { return }

        let valgtFlise = nedreRutenettFliser[indeks]

        // 检查是否匹配任何一张当前显示的牌
        if let matchIndex = nåværendeFliser.firstIndex(of: valgtFlise) {
            // Riktig svar (挪威语: Correct answer)
            let øvreIndeks = nåværendeØvreIndekser[matchIndex]

            poeng += poengPerRiktig
            delegat?.spillDidOppdaterPoeng(poeng)
            delegat?.spillDidSkjuleFlise(vedIndeks: øvreIndeks)

            // 从当前显示的牌中移除这张
            nåværendeFliser.remove(at: matchIndex)
            nåværendeØvreIndekser.remove(at: matchIndex)

            // 如果所有牌都匹配完了，显示下一组
            if nåværendeFliser.isEmpty {
                // 取消自动切换timer
                automatiskFliseTimer?.invalidate()

                // Vis neste flise etter kort forsinkelse
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) { [weak self] in
                    self?.visNesteFlise()
                }
            }
        } else {
            // Feil svar (挪威语: Wrong answer)
            poeng = max(0, poeng - poengPerFeil)
            delegat?.spillDidOppdaterPoeng(poeng)
            delegat?.spillDidVisFeil(vedIndeks: indeks)
        }
    }

    func hentNedreFlise(vedIndeks indeks: Int) -> MahjongFlise {  // 挪威语: get lower tile
        return nedreRutenettFliser[indeks]
    }

    // MARK: - Private Metoder (Private Methods)

    private func beregnAntallFliser() -> Int {  // 挪威语: calculate number of tiles
        // 根据当前分数确定应该翻几张牌
        for nivå in vanskelighetsgrad.reversed() {
            if poeng >= nivå.poengTerskel {
                return nivå.antallFliser
            }
        }
        return 1  // 默认1张
    }

    private func opprettAlleFliser() {  // 挪威语: create all tiles
        alleFliser.removeAll()

        // Dtesi (筒) 1-9
        for verdi in 1...9 {
            alleFliser.append(MahjongFlise(type: .dtesi, verdi: verdi))
        }

        // Oisbh (万) 1-9
        for verdi in 1...9 {
            alleFliser.append(MahjongFlise(type: .oisbh, verdi: verdi))
        }

        // Tunko (条) 1-9
        for verdi in 1...9 {
            alleFliser.append(MahjongFlise(type: .tunko, verdi: verdi))
        }

        // Voiue (特殊牌) 1-7
        for verdi in 1...7 {
            alleFliser.append(MahjongFlise(type: .voiue, verdi: verdi))
        }
    }

    private func stokkeOgFordelFliser() {  // 挪威语: shuffle and distribute tiles
        // Velg 16 tilfeldige unike fliser (挪威语: Select 16 random unique tiles)
        let stokkedeFliser = alleFliser.shuffled().prefix(16)
        øvreRutenettFliser = Array(stokkedeFliser).shuffled()
        nedreRutenettFliser = Array(stokkedeFliser).shuffled()
    }

    private func visNesteFlise() {  // 挪威语: show next tile(s)
        guard tilstand == .pågår else { return }

        // 先隐藏之前的所有牌
        for forrigeIndeks in nåværendeØvreIndekser {
            delegat?.spillDidSkjuleFlise(vedIndeks: forrigeIndeks)
        }

        // 清空当前牌数据
        nåværendeFliser.removeAll()
        nåværendeØvreIndekser.removeAll()

        // 根据分数计算应该显示几张牌
        let antallFliser = beregnAntallFliser()

        // 随机选择不重复的索引
        var tilgjengeligeIndekser = Array(0..<16)  // 挪威语: available indices
        tilgjengeligeIndekser.shuffle()

        for i in 0..<antallFliser {
            let indeks = tilgjengeligeIndekser[i]
            let flise = øvreRutenettFliser[indeks]

            nåværendeØvreIndekser.append(indeks)
            nåværendeFliser.append(flise)

            delegat?.spillDidViseNyFlise(flise, vedIndeks: indeks)
        }

        // 启动3秒自动切换timer (挪威语: Start 3-second auto-switch timer)
        automatiskFliseTimer?.invalidate()
        automatiskFliseTimer = Timer.scheduledTimer(withTimeInterval: 3.0, repeats: false) { [weak self] _ in
            self?.visNesteFlise()
        }
    }

    private func startTidtaker() {  // 挪威语: start timer
        tidtaker = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            guard let self = self else { return }

            self.gjenværendeTid -= 0.1

            if self.gjenværendeTid <= 0 {
                self.gjenværendeTid = 0
                self.avsluttSpill()
            }

            self.delegat?.spillDidOppdaterTid(self.gjenværendeTid)
        }
    }

    private func avsluttSpill() {  // 挪威语: finish game
        tilstand = .avsluttet
        tidtaker?.invalidate()
        automatiskFliseTimer?.invalidate()
        delegat?.spillDidFullføre(medPoeng: poeng)
    }

    deinit {
        stoppSpill()
    }
}
