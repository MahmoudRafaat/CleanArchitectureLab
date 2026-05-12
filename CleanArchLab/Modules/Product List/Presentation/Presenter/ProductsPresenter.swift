//
//  ProductsPresenter.swift
//  VIPERDemo
//
//  Created by Esraa Hassan on 11/05/2026.
//

import Foundation

class ProductsPresenter: ProductsPresenterProtocol {
    weak var view: ProductsViewProtocol?
    private let useCase: ProductListUseCaseProtocol

    init(useCase: ProductListUseCaseProtocol) {
        self.useCase = useCase
    }
    
    func viewDidLoad() {
        view?.showLoading()
        Task { [weak self] in
            guard let self = self else { return }
            do {
                let products = try await useCase.execute()
                          let viewModel = products.map { $0.toViewModel() }
                          await updateUI(viewModel)
            } catch {
                await MainActor.run {
                    self.view?.hideLoading()
                    print("Error: \(error)")
                }
            }
        }
    }
    
    @MainActor
    func updateUI(_ items: [ProductViewModel]) {
        view?.hideLoading()
        view?.reloadTable(with: items)
    }
}
