import Foundation
import UIKit

protocol AppRouterProtocol {
//    func nav
}
class AppRouter : AppRouterProtocol {
    static func createModule() -> UIViewController {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let view = storyboard.instantiateViewController(withIdentifier: "ViewController")
        
        return view
    }
}
