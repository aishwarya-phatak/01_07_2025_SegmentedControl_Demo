//
//  NonVegMenuItemsViewController.swift
//  01_07_2025_SegmentedControl_Demo
//
//  Created by Vishal Jagtap on 26/08/25.
//

import UIKit

class NonVegMenuItemsViewController: UIViewController {

    @IBOutlet var nonVegMenuItemsTableView: UITableView!
    var reuseIdentifierForNonVegMenuItemCell = "NonVegMenuItemCell"
    
    var nonvVegMenuItems = ["Fish Curry","Fish Curry","Fish Curry",
                            "Fish Curry","Fish Curry","Fish Curry",
                            "Fish Curry","Fish Curry","Fish Curry",
                            "Fish Curry","Fish Curry","Fish Curry",
                            "Fish Curry","Fish Curry"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initializeTableView()
    }
    
    func initializeTableView(){
        nonVegMenuItemsTableView.dataSource = self
        nonVegMenuItemsTableView.delegate = self
    }
}

extension NonVegMenuItemsViewController : UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let nonVegMenuItemCell = self.nonVegMenuItemsTableView.dequeueReusableCell(withIdentifier: reuseIdentifierForNonVegMenuItemCell, for: indexPath)
        nonVegMenuItemCell.textLabel?.text = self.nonvVegMenuItems[indexPath.row]
        return nonVegMenuItemCell
    }
}

extension NonVegMenuItemsViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60.0
    }
}
