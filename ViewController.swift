//
//  ViewController.swift
//  RickandMortyBook
//
//  Created by Yea on 20.08.2022.
//  Updated to load Rick and Morty API data.
//

import UIKit

class ViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    @IBOutlet weak var tableView: UITableView!

    private var characters = [CharactherModel]()
    private var chosenCharacter: CharactherModel?
    private let characterURL = URL(string: "https://rickandmortyapi.com/api/character")!

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Rick and Morty"
        tableView.dataSource = self
        tableView.delegate = self
        fetchCharacters()
    }

    private func fetchCharacters() {
        URLSession.shared.dataTask(with: characterURL) { [weak self] data, _, error in
            guard let self = self else { return }

            if let error = error {
                self.showError(error.localizedDescription)
                return
            }

            guard let data = data else {
                self.showError("Character data could not be loaded.")
                return
            }

            do {
                let response = try JSONDecoder().decode(CharacterResponse.self, from: data)
                DispatchQueue.main.async {
                    self.characters = response.results
                    self.tableView.reloadData()
                }
            } catch {
                self.showError(error.localizedDescription)
            }
        }.resume()
    }

    private func showError(_ message: String) {
        DispatchQueue.main.async {
            let alert = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default))
            self.present(alert, animated: true)
        }
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = UITableViewCell(style: .subtitle, reuseIdentifier: "characterCell")
        let character = characters[indexPath.row]
        cell.textLabel?.text = character.name
        cell.detailTextLabel?.text = character.detailText
        cell.accessoryType = .disclosureIndicator
        return cell
    }

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        characters.count
    }

    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        chosenCharacter = characters[indexPath.row]
        performSegue(withIdentifier: "CharactherDetailViewController", sender: nil)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "CharactherDetailViewController",
           let destinationVC = segue.destination as? CharactherDetailViewController {
            destinationVC.selectedCharacter = chosenCharacter
        }
    }
}
