//
//  ListadoViewController.swift
//  PuntitosPro
//
//  Created by jos on 4/05/25.
//

import UIKit

class ListadoViewController: UIViewController , UICollectionViewDataSource , UICollectionViewDelegate{

    
 
    @IBOutlet weak var collectionView: UICollectionView!
    
 
    // Array de nombres de imágenes locales (debes tenerlas en tus Assets)
    let imageNames = [
        "alien", "doctorsueno", "dune",
        "endgame", "lacabana", "lugar",
        "tiburoncito", "doctorsueno", "dune",
        "endgame", "lacabana", "lugar",
        "tiburoncito"
    ]

    override func viewDidLoad() {
        super.viewDidLoad()

        let layout = WaterfallLayout()
        layout.delegate = self
        layout.sectionInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        layout.minimumLineSpacing = 8.0
        layout.minimumInteritemSpacing = 8.0
        collectionView.collectionViewLayout = layout

        collectionView.dataSource = self
        collectionView.delegate = self

        collectionView.register(UINib(nibName: "ListadoPintCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ListadoPintCollectionViewCell")


    }

    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return imageNames.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ListadoPintCollectionViewCell", for: indexPath) as! ListadoPintCollectionViewCell
        let imageName = imageNames[indexPath.item]
        cell.titleLabel.text = "Receta \(indexPath.item + 1)"
        cell.imageView.image = UIImage(named: imageName)
        return cell
    }
}


// MARK: - WaterfallLayoutDelegate

extension ListadoViewController: WaterfallLayoutDelegate {
    func collectionViewLayout(for section: Int) -> WaterfallLayout.Layout {
        return .waterfall(column: 2, distributionMethod: .balanced)
    }

    func collectionView(_ collectionView: UICollectionView, layout: WaterfallLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let randomHeight = CGFloat(Int.random(in: 180...280)) // Altura variable estilo Pinterest
        return CGSize(width: 150, height: randomHeight)
    }
}
