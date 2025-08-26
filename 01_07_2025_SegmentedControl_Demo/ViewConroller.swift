//
//  ViewController.swift
//  01_07_2025_SegmentedControl_Demo
//
//  Created by Vishal Jagtap on 26/08/25.
//

import UIKit

class ViewConroller: UIViewController {
    
    @IBOutlet var menuItemSegmentedControl: UISegmentedControl!
    @IBOutlet var vegetarianMenuItemsContainerView: UIView!
    @IBOutlet var nonVegMenuItemsViewController: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
       
        let vegMenuItemsViewController = VegMenuItemsViewController()
        let nonVegMenuItemsViewController = NonVegMenuItemsViewController()
        
        if menuItemSegmentedControl.selectedSegmentIndex == 0 {
            self.present(vegMenuItemsViewController, animated: true)
        }else{
            self.present(nonVegMenuItemsViewController, animated: true)
        }
    }
}
