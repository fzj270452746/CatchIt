//
//  PoengrekordLagring.swift
//  CatchIt
//
//  Created by Hades on 10/19/25.
//

import Foundation

/// Score storage manager (挪威语: PoengrekordLagring = Score Record Storage)
class PoengrekordLagring {
    static let delt = PoengrekordLagring()  // 挪威语: shared

    private let brukerstandarder = UserDefaults.standard  // 挪威语: user defaults
    private let tidsbegrensetNøkkel = "tidsbegrensetToppoeng"  // 挪威语: time limited key
    private let uendeligNøkkel = "uendeligToppoeng"  // 挪威语: infinite key

    private init() {}

    // MARK: - Lagre Poeng (Save Score)

    func lagrePoeng(_ rekord: Poengrekord) {  // 挪威语: save score
        let nøkkel = hentNøkkel(for: rekord.modus)
        var rekorder = hentAlleRekorder(for: rekord.modus)

        rekorder.append(rekord)
        // Sorter etter høyeste poeng først (挪威语: Sort by highest score first)
        rekorder.sort { $0.poeng > $1.poeng }
        // Behold bare topp 10 (挪威语: Keep only top 10)
        rekorder = Array(rekorder.prefix(10))

        if let kodetData = try? JSONEncoder().encode(rekorder) {  // 挪威语: encoded data
            brukerstandarder.set(kodetData, forKey: nøkkel)
        }
    }

    // MARK: - Hente Rekorder (Fetch Records)

    func hentAlleRekorder(for modus: SpillModus) -> [Poengrekord] {  // 挪威语: get all records
        let nøkkel = hentNøkkel(for: modus)

        guard let data = brukerstandarder.data(forKey: nøkkel),
              let rekorder = try? JSONDecoder().decode([Poengrekord].self, from: data) else {
            return []
        }

        return rekorder
    }

    func hentToppoeng(for modus: SpillModus) -> Int {  // 挪威语: get top score
        let rekorder = hentAlleRekorder(for: modus)
        return rekorder.first?.poeng ?? 0
    }

    func hentBrukerRangering(poeng: Int, for modus: SpillModus) -> Int? {  // 挪威语: get user ranking
        let rekorder = hentAlleRekorder(for: modus)
        guard let indeks = rekorder.firstIndex(where: { $0.poeng <= poeng }) else {
            return rekorder.isEmpty ? 1 : nil
        }
        return indeks + 1
    }

    // MARK: - Slett Data (Delete Data)

    func slettAlleRekorder(for modus: SpillModus) {  // 挪威语: delete all records
        let nøkkel = hentNøkkel(for: modus)
        brukerstandarder.removeObject(forKey: nøkkel)
    }

    // MARK: - Hjelpemetoder (Helper Methods)

    private func hentNøkkel(for modus: SpillModus) -> String {  // 挪威语: get key
        switch modus {
        case .tidsbegrenset:
            return tidsbegrensetNøkkel
        case .uendelig:
            return uendeligNøkkel
        }
    }
}
