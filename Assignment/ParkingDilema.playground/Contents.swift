import UIKit

var greeting = "Hello, playground"



let cars: [Int] = (0...3).map({ _ in
  let random = Int.random(in: 1...12)
  return random
})





func bestRoofingForCars(parkedCars: [Int], carsToCover: Int) -> Int {
  let sortedCars = parkedCars.sorted()
//  `combination` - is optional we don't need it to find minimum lenght
  var combination: [[Int]: Int] = [:]
  
  let minLenght = (sortedCars.indices).compactMap({ index in
	 let nextIndex = index + (carsToCover - 1)
	 guard nextIndex < sortedCars.count else {return nil}

//	 Counting combination lenght
	 let lastCar = sortedCars[index + (carsToCover - 1)]
	 let lenght = lastCar - sortedCars[index] + 1
	 
//	 ----optional------
	 combination[[sortedCars[index], lastCar]] = lenght
//	 ------------------
	 return lenght
  }).min() ?? 0
  
  return minLenght
}


print(bestRoofingForCars(parkedCars: cars, carsToCover: 3))
