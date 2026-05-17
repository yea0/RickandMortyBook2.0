//
//  CharactherModel.swift
//  RickandMortyBook
//
//  Created by Yea on 21.08.2022.
//  Updated to use Rick and Morty API data.
//

import Foundation

struct CharacterResponse: Codable {
    let results: [CharactherModel]
}

struct CharacterPlace: Codable {
    let name: String
}

class CharactherModel: Codable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let gender: String
    let origin: CharacterPlace
    let location: CharacterPlace
    let image: String

    var detailText: String {
        "\(status) - \(species) - \(gender)"
    }
}
