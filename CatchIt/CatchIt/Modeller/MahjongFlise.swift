//
//  MahjongFlise.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import Foundation

/// Mahjong tile type (挪威语: Flise = Tile)
enum FliseType: String, Codable {
    case dtesi  // 筒
    case oisbh  // 万
    case tunko  // 条
    case voiue  // 特殊牌
}

/// Mahjong tile model (挪威语: MahjongFlise = Mahjong Tile)
struct MahjongFlise: Codable, Equatable, Hashable {
    let type: FliseType
    let verdi: Int  // 挪威语: value
    let bildeNavn: String  // 挪威语: image name

    init(type: FliseType, verdi: Int) {
        self.type = type
        self.verdi = verdi
        self.bildeNavn = "\(type.rawValue)-\(verdi)"
    }

    static func == (lhs: MahjongFlise, rhs: MahjongFlise) -> Bool {
        return lhs.type == rhs.type && lhs.verdi == rhs.verdi
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(type)
        hasher.combine(verdi)
    }
}

/// Game mode (挪威语: SpillModus = Game Mode)
enum SpillModus: String, Codable {
    case tidsbegrenset  // 挪威语: time limited (时间模式)
    case uendelig       // 挪威语: infinite (无限模式)

    var visningsNavn: String {  // 挪威语: display name
        switch self {
        case .tidsbegrenset:
            return "Time Mode"
        case .uendelig:
            return "Infinite Mode"
        }
    }

    var beskrivelse: String {  // 挪威语: description
        switch self {
        case .tidsbegrenset:
            return "Score as much as possible in 120 seconds!"
        case .uendelig:
            return "Play endlessly and beat your best score!"
        }
    }
}

/// Score record (挪威语: Poengrekord = Score Record)
struct Poengrekord: Codable {
    let modus: SpillModus  // 挪威语: mode
    let poeng: Int         // 挪威语: score
    let dato: Date         // 挪威语: date
    let spilltid: TimeInterval?  // 挪威语: play time

    init(modus: SpillModus, poeng: Int, dato: Date = Date(), spilltid: TimeInterval? = nil) {
        self.modus = modus
        self.poeng = poeng
        self.dato = dato
        self.spilltid = spilltid
    }
}
