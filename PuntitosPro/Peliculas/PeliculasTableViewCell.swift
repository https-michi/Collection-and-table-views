//
//  PeliculasTableViewCell.swift
//  PuntitosPro
//
//  Created by jos on 1/05/25.
//

import UIKit

class PeliculasTableViewCell: UITableViewCell {
    
    
    
    @IBOutlet weak var PeliculasCollectionView: UICollectionView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        PeliculasCollectionView.delegate = self
        PeliculasCollectionView.dataSource = self
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}

extension PeliculasTableViewCell : UICollectionViewDelegate , UICollectionViewDataSource {
  
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        
        return peliculasList[PeliculasCollectionView.tag].imagenPelicula.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = PeliculasCollectionView.dequeueReusableCell(withReuseIdentifier: "PeliculaCell", for: indexPath) as! PeliculasCollectionViewCell
        cell.peliculaImageView.image = UIImage(named: peliculasList[PeliculasCollectionView.tag].imagenPelicula[indexPath.row])
        
        cell.peliculaLabel.text = peliculasList[PeliculasCollectionView.tag].tituloPelicula[indexPath.row]
                    cell.layer.borderWidth = 0.5
        cell.layer.cornerRadius = 8
        cell.layer.borderWidth = 0
        cell.layer.shadowColor = UIColor.black.cgColor
        cell.layer.shadowOpacity = 0.1
        cell.layer.shadowOffset = CGSize(width: 0, height: 2)
        cell.layer.shadowRadius = 4
        cell.backgroundColor = .secondarySystemBackground
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        print ("se marca al darle click papu pro a la papupelicula \(peliculasList[PeliculasCollectionView.tag].tituloPelicula[indexPath.row])")
    }
    
}
