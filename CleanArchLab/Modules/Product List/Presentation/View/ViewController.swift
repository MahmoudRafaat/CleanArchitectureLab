//
//  ViewController.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import UIKit

protocol ProductsViewProtocol: AnyObject {
    func showLoading()
    func hideLoading()
    func reloadTable(with items: [ProductViewModel])
}
import UIKit

class ViewController: UITableViewController, ProductsViewProtocol {

    var presenter: ProductsPresenterProtocol?
    
    private var productsList: [ProductViewModel] = []

    override func viewDidLoad() {
        super.viewDidLoad()
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        presenter?.viewDidLoad()
    }

    // MARK: - ProductsViewProtocol
    func showLoading() {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.startAnimating()
        tableView.backgroundView = indicator
    }
    
    func hideLoading() {
        tableView.backgroundView = nil
    }
    
    func reloadTable(with items: [ProductViewModel]) {
        self.productsList = items
        self.tableView.reloadData()
    }
    
    // MARK: - Table view data source
    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return productsList.count
    }
    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let product = productsList[indexPath.row]
        
        var content = cell.defaultContentConfiguration()
        content.text = product.title
        content.secondaryText = product.priceTxt
        cell.contentConfiguration = content
        
        return cell
    }
}
