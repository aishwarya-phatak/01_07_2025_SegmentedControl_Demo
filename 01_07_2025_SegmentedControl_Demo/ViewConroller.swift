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
    @IBOutlet var nonVegMenuItemsContainerView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
//        let vegMenuItemsViewController = VegMenuItemsViewController()
//        let nonVegMenuItemsViewController = NonVegMenuItemsViewController()
        
    }
    
    @IBAction func segmentSelection(_ sender: UISegmentedControl) {
        
        print(sender.selectedSegmentIndex)
        
        if menuItemSegmentedControl.selectedSegmentIndex == 0 {
            vegetarianMenuItemsContainerView.isHidden = false
            nonVegMenuItemsContainerView.isHidden = true
        }else{
            vegetarianMenuItemsContainerView.isHidden = true
            nonVegMenuItemsContainerView.isHidden = false
        }
    }
    
}
