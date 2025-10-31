//
//  FavoritesViewController.swift
//  Navigation
//
//  Created by Artem Apokin on 24.10.2025.
//

import UIKit
import StorageService

class FavoritesViewController: UITableViewController {
    
    private var favorites: [FPost] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        self.title = "Избранное"
        view.backgroundColor = .systemBackground
        
        tuneTableView()

    }

    private func tuneTableView() {
        
        tableView.rowHeight = UITableView.automaticDimension
        tableView.estimatedRowHeight = 200.0
        
        tableView.tableHeaderView = UIView()
        tableView.tableFooterView = UIView()
        
        // Указываем, с какими классами ячеек будет работать таблица

        tableView.register(
            FavoritePostTableViewCell.self,
            forCellReuseIdentifier: "FavoritePostCell"
        )
        
        // Указываем основные делегаты таблицы
        tableView.dataSource = self
        tableView.delegate = self
        
        
        navigationItem.rightBarButtonItem = UIBarButtonItem(image: UIImage(systemName: "folder.badge.plus"), style: .plain, target: self, action: #selector(didTapAddPost))
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        favorites = FavoritesDataManager.shared.fetchPosts()
        tableView.reloadData()
    }
    
    
    @objc private func didTapAddPost() {
        let posts = Post.make()
        guard let post = posts.first else { return }
        let image = UIImage(named: post.image) ?? UIImage(named: "profile")
        guard let dataImage = image?.pngData() else { return }

        
        FavoritesDataManager.shared.savePost(text: post.description,
                                             author: post.author, image: dataImage, id: post.id)
            
        
        favorites = FavoritesDataManager.shared.fetchPosts()
        tableView.reloadData()
    

    }
    
    // MARK: - Table view data source


    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return favorites.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "FavoritePostCell", for: indexPath) as? FavoritePostTableViewCell else {
            fatalError("could not dequeueReusableCell")
        }

        cell.update(favorites[indexPath.row])

        return cell
    }


    
    // Override to support conditional editing of the table view.
    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        return true
    }
    

    
    // Override to support editing the table view.
    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            
            FavoritesDataManager.shared.deletePost(favorites[indexPath.row])
            favorites = FavoritesDataManager.shared.fetchPosts()
            
            
            tableView.deleteRows(at: [indexPath], with: .fade)
        } else if editingStyle == .insert {
            // Create a new instance of the appropriate class, insert it into the array, and add a new row to the table view
        }    
    }
    

    /*
    // Override to support rearranging the table view.
    override func tableView(_ tableView: UITableView, moveRowAt fromIndexPath: IndexPath, to: IndexPath) {

    }
    */

    /*
    // Override to support conditional rearranging of the table view.
    override func tableView(_ tableView: UITableView, canMoveRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the item to be re-orderable.
        return true
    }
    */


}
