//
//  CharactherDetailViewController.swift
//  RickandMortyBook
//
//  Created by Yea on 20.08.2022.
//  Updated from secondVC.
//

import UIKit

class CharactherDetailViewController: UIViewController {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var jobLabel: UILabel!

    var selectedCharacter: CharactherModel?

    override func viewDidLoad() {
        super.viewDidLoad()
        configureView()
    }

    private func configureView() {
        guard let selectedCharacter = selectedCharacter else { return }

        title = selectedCharacter.name
        nameLabel.text = selectedCharacter.name
        jobLabel.text = "\(selectedCharacter.detailText)\nLocation: \(selectedCharacter.location.name)"
        jobLabel.numberOfLines = 0
        imageView.contentMode = .scaleAspectFit
        loadImage(from: selectedCharacter.image)
    }

    private func loadImage(from imageURL: String) {
        guard let url = URL(string: imageURL) else { return }

        URLSession.shared.dataTask(with: url) { [weak self] data, _, _ in
            guard let data = data,
                  let image = UIImage(data: data) else {
                return
            }

            DispatchQueue.main.async {
                self?.imageView.image = image
            }
        }.resume()
    }
}
