import UIKit
protocol Coordinating:AnyObject{func showLead(_ lead:Lead)}
final class AppCoordinator:Coordinating{weak var navigationController:UINavigationController?;init(navigationController:UINavigationController?){self.navigationController = navigationController};func showLead(_ lead:Lead){let alert = UIAlertController(title:lead.name,message:"\(lead.company) • \(lead.stage)",preferredStyle:.alert);alert.addAction(UIAlertAction(title:"OK",style:.default));navigationController?.topViewController?.present(alert,animated:true)}}
