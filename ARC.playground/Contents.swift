import UIKit


//Object lifetime & ARC
class Traveller{
    var name: String
    var destination: String?
    
    init(name: String) {
            self.name = name
        }
}
    func test(){
        let traveller1 = Traveller(name: "Lily")  //reference begins for traveler1, ref_count = 1
        //retain.............ref_count = 2
        let traveller2 = traveller1               //reference ends for traveler1, begins for traveller2
       //release ->  // swift compiler inserts a release operation immediately after the last use of traveler1 reference.............ref_count = 1
        traveller2.destination = "Vietnam" //reference ends for traveler2
        //release............ref_count = 0, object dellocates
        print("Done travelling")
        
    }





//Observed object lifetime
class Traveller2{
    var name: String
    var account: Account?
    func printSummary(){
        if let account = account{
            print("\(name) has \(account.point) points")
        }
    }
    
    
    init(name: String) {
            self.name = name
        }
}
class Account{
    var traveler: Traveller2
    var point: Int
    
    init(traveler: Traveller2, point:Int){
        self.traveler = traveler
        self.point = point
    }
}
func test2(){
    let traveler = Traveller2(name: "Lily")
    let account = Account(traveler:traveler, point: 1000)
    traveler.account = account
    traveler.printSummary()
}
