//
//  PeliculasViewController.swift
//  PuntitosPro
//
//  Created by jos on 1/05/25.
//

import UIKit

let peliculasList = [
    
    PeliculaData(categoria: "Ciencia y ficcion", imagenPelicula: ["endgame","lacabana","dune","paddington"], tituloPelicula: ["End Game","La cabaña","Dune","Paddington"]),
    
    PeliculaData(categoria: "Terror", imagenPelicula: ["doctorsueno","lugar","niño","alien"], tituloPelicula: ["Doctor Sueño","Un Lugar Tranquilo","El niño","Alien"]),
    
    PeliculaData(categoria: "Aventura", imagenPelicula: ["dune","endgame","alien","paddington"], tituloPelicula: ["Dune","End Game","Alien","Paddington"])

]

class PeliculasViewController: UIViewController {
    
    
    @IBOutlet weak var PeliculasTableView: UITableView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
    }
}
    
extension PeliculasViewController: UITableViewDelegate , UITableViewDataSource {
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 1
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = PeliculasTableView.dequeueReusableCell(withIdentifier: "CategoriaCell", for: indexPath) as! PeliculasTableViewCell
        
        cell.PeliculasCollectionView.tag = indexPath.section
        cell.PeliculasCollectionView.reloadData()
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        return peliculasList.count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return peliculasList[section].categoria
    }
    func tableView(_ tableView: UITableView, willDisplayHeaderView view: UIView, forSection section: Int) {
        view.tintColor = .systemBackground // fondo blanco o modo oscuro automático
        if let header = view as? UITableViewHeaderFooterView {
            header.textLabel?.textColor = .label // color dinámico para texto (oscuro o claro)
            header.textLabel?.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        }
        
    }
}
    
    
    
    
    
    
    
    
    

