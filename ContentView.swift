import SwiftUI
import Combine

final class ParkingLotViewModel: ObservableObject{
  @Published var cars: [Int] = []
  @Published var results: [[Int]: Int] = [:]
  
  func parkCars() {
	 self.cars = Array(Array(1...12).shuffled().prefix(4))
  }
  
  func bestRoofingForCars(carsToCover: Int) {
	 
	 let sortedCars = cars.sorted()
	 
	 var combination: [[Int]: Int] = [:]
	 
	 let _ = (sortedCars.indices).compactMap { index in
		let nextIndex = index + carsToCover - 1
		
		guard nextIndex < sortedCars.count else {
		  return nil
		}
		
		let lastCar = sortedCars[nextIndex]
		let length = lastCar - sortedCars[index] + 1
		combination[[sortedCars[index], lastCar]] = length
		return length
	 }.min() ?? 0
	 
	 if let best = combination.min(by: { $0.value < $1.value }) {
		self.results = [best.key: best.value]
	 } else {
		self.results = [:]
	 }
  }
}

struct ContentView: View {
  @StateObject private var vm = ParkingLotViewModel()
  var body: some View {
	 VStack(spacing: 15){
		Spacer()
		ZStack{
//		  Cars
		  HStack {
			 ForEach(1..<13){i in
				ZStack(alignment: .bottom){
				  Rectangle()
					 .stroke()
				  
				  if vm.cars.contains(where: {$0 == i}){
					 Image(systemName: "car.top.radiowaves.rear")
						.font(.largeTitle)
						.transition(.move(edge: .top).combined(with: .opacity))
						.scaledToFit()
				  }
				}
				.containerRelativeFrame(.horizontal, count: 12, spacing: 10)
			 }
		  }
		  
//		  ROOF
		  ForEach(Array(vm.results.keys), id: \.first){ item in
			 HStack{
				ForEach(1..<13){i in
				  ZStack{
					 if let first = item.first, let second = item.last{
						if (first...second).contains(i){
						  Rectangle()
							 .fill(
								Color.red.opacity(0.5)
							 )
						}else{
						  Color.clear
						}
					 }else{
						Color.clear
					 }
				  }
				  .containerRelativeFrame(.horizontal, count: 12, spacing: 10)
				}
			 }
		  }
		  .frame(height: 55)
		  .frame(maxWidth: .infinity)
		  .aspectRatio(6, contentMode: .fit)
		  
		  
		}
		.frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
		.aspectRatio(6, contentMode: .fit)
		.padding(.horizontal, 10)
		
		Spacer()
		Button{
		  withAnimation{
			 vm.parkCars()
		  }
		}label: {
		  Text("Park Cars")
			 .font(.headline.weight(.bold))
			 .fontDesign(.monospaced)
		}
		Button{
		  withAnimation{
			 vm.bestRoofingForCars(carsToCover: 3)
		  }
		}label: {
		  Text("Find best roofing")
			 .foregroundStyle(.red)
			 .font(.headline.weight(.bold))
			 .fontDesign(.monospaced)
		}
	 }
  }
}
