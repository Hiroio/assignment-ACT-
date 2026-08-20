

var greeting = "Hello, ACT!"
print(greeting)

let example: [[Int]] = [[5, 4, 4], [4, 3, 4], [3, 2, 4], [2, 2, 2], [3, 3, 4], [1, 4 ,4], [4, 1, 1]]


func contriesSort(grid: [[Int]]) -> Int{
//  `contriesArray` - // if we want see countries
  var contriesArray = Array(
		repeating: Array(repeating: "", count: grid[0].count),
		count: grid.count
  )
  // `visited` - if we need just a number
  var visited = Array(
		repeating: Array(repeating: false, count: grid[0].count),
		count: grid.count
  )
  
  var contries: Int = 0
  
  for row in grid.indices{
	 for column in grid[row].indices{
		if visited[row][column] != true {
		  contries += 1
		  findNeighbours(row: row, col: column, color: grid[row][column], contrie: "C\(contries)")
		}
	 }
  }
  
  
  
  func findNeighbours(row: Int, col: Int, color: Int, contrie: String){
	 // check the boundries
	 guard row >= 0,
			 row < grid.count,
				col >= 0,
			 col < grid[0].count
	 else { return }
	 
	 // checking to not repeat the cheaking XD
	 guard !visited[row][col] else{
		return
	 }
	 
	 // different color means: get away! Wait your queu
	 guard grid[row][col] == color else { return }
	 
	 visited[row][col]  = true
	 contriesArray[row][col] = contrie
 
	 // recursion
	 for direction in DirectionEnum.allCases{
		let data = direction.getDataForNextCheckUp(row: row, col: col)
		findNeighbours(row: data.row, col: data.col, color: color, contrie: contrie)
	 }
  }
  
  // Swift way for directions, you can also simply write the recursion manually in the function
  enum DirectionEnum: String, CaseIterable{
	 case up, down, left, right
	 
	 func getDataForNextCheckUp(row: Int, col: Int) -> (row: Int, col: Int){
		var nextRow = row
		var nextCol = col
		switch self {
		case .up:
		  nextRow -= 1
		case .down:
		  nextRow += 1
		case .left:
		  nextCol -= 1
		case .right:
		  nextCol += 1
		}
		return (nextRow, nextCol)
	 }
  }
  
  for i in contriesArray{
	 print(i)
  }
  return contries
}


print(contriesSort(grid: example))
