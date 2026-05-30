import Foundation

protocol EndPoint{
    var baseUrl : String {get}
    var path : String {get}
    var method : String {get}
}
