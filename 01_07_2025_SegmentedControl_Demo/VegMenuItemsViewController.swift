//
//  VegMenuItemsViewController.swift
//  01_07_2025_SegmentedControl_Demo
//
//  Created by Vishal Jagtap on 26/08/25.
//

import UIKit

class VegMenuItemsViewController: UIViewController {

    @IBOutlet var vegMenuItemsTableView: UITableView!
    var reuseIdentifierForVegMenuItemCell = "VegMenuItemCell"
    var vegMenuItems = ["Samosa",
                        "Kachori",
                        "Aloo Gobi",
                        "Palak Paneer",
                        "Momos",
                        "Vada Pav",
                        "Aloo Tikki",
                        "Palak Bhajis",
                        "Onion Bhajis",
                        "Paneer Tikki"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initializeTableView()
    }
    
    func initializeTableView(){
        vegMenuItemsTableView.dataSource = self
        vegMenuItemsTableView.delegate = self
    }
}

extension VegMenuItemsViewController : UITableViewDataSource{
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return 10
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let vegMenuItemCell = self.vegMenuItemsTableView.dequeueReusableCell(withIdentifier: reuseIdentifierForVegMenuItemCell, for: indexPath)
        vegMenuItemCell.textLabel?.text = self.vegMenuItems[indexPath.row]
        return vegMenuItemCell
    }
}

extension VegMenuItemsViewController : UITableViewDelegate{
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 60.0
    }
}
