//
//  ViewController.swift
//  CleanAsWeCan
//
//  Created by Moaz on 30/05/2026.
//

import UIKit

class ViewController: UIViewController {
    private var viewModel : ProductsListViewModelProtocol?
    
    @IBOutlet var tableView: UITableView!
    var activityIndicator : UIActivityIndicatorView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        activityIndicator = UIActivityIndicatorView(style: .large)
        activityIndicator.center = view.center
        view.addSubview(activityIndicator)
        
        self.viewModel = ProductsListViewModel(productsListUseCase: ProductsListUseCase(repo: ProductsRepository(remoteDataSource: ProductsListRemoteDataSource(networkClient: NetworkClient()))))
        
        self.viewModel?.bindLoadingState = { [weak self] isLoading in
            isLoading ? self?.activityIndicator.startAnimating()
                      : self?.activityIndicator.stopAnimating()
        }
        
        self.viewModel?.bindLoadProducts = { [weak self] in
            print("✅ Products count: \(self?.viewModel?.getProductsLength() ?? 0)")
            self?.tableView.reloadData()
        }
        
        self.viewModel?.bindOnError = { [weak self] message in
            self?.showAlert(message: message)
        }
        
        self.viewModel?.fetchProducts()
    }
    
    func showAlert(message: String) {
           let alert = UIAlertController(
               title: "Error",
               message: message,
               preferredStyle: .alert
           )
           alert.addAction(UIAlertAction(title: "OK", style: .default))
           present(alert, animated: true)
       }


}

extension ViewController : UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: ProductTableViewCell.identifier, for: indexPath) as! ProductTableViewCell
        
        guard let product = self.viewModel?.getProductAt(index: indexPath.row) else {return UITableViewCell()}
        
        cell.setup(product: product)
        return cell
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        1
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel?.getProductsLength() ?? 0
    }
}



