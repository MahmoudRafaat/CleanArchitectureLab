//
//  ProductRouter.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//
import UIKit

class ProductRouter {
    static func createModule() -> UIViewController {
        // storyboard
        // view
        // Core (NW Client)
        // Data (API/DataSource + Repo)
        
        // Domain (useCase)
        
        // Presentation
        
        // set the presenter inside view
        // set the view inside the presneter
        
        // return view
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        
        guard let view = storyboard.instantiateViewController(withIdentifier: "Table") as? ViewController else {
            fatalError("error")
        }
        
        let networkClient = NetworkClient()
        
        let apiDataSource = ProductsAPIDataSource(apiClient: networkClient)
        let repository = ProductsRepository(api: apiDataSource)
        
        let useCase = ProductListUseCase(repository: repository)
        
        let presenter = ProductsPresenter(useCase: useCase)
        
        view.presenter = presenter
        presenter.view = view
        
        return view
    }
}
