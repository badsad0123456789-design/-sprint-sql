package main

import "fmt"

func main() {
	dollar := 30

	getDollarValue := func() int {
		return dollar
	}

	fmt.Println(getDollarValue())

	dollar = 70

	fmt.Println(getDollarValue())
	// 	first, second := 1, 2

	// 	var multiplier func(x, y int) int

	// 	multiplier = func(x, y int) int { return x * y }
	// 	fmt.Println(multiplier(first, second))

	// 	divider := func(x, y int) int { return x / y }
	// 	fmt.Println(divider(second, first))

	// 	// sumFunc := func(x, y int) int {
	// 	// 	return x + y
	// 	// }

	// 	// substractFunc := func(x, y int) int {
	// 	// 	return x - y
	// 	// }

	// 	// fmt.Println(calculate(first, second, sumFunc))
	// 	// fmt.Println(calculate(second, first, substractFunc))

	// 	divideBy2 := createDivider(2)
	// 	divideBy10 := createDivider(10)

	// 	fmt.Println(divideBy2(100))
	// 	fmt.Println(divideBy10(100))
	// }

	// func calculate(x, y int, action func(x, y int) int) int {
	// 	return action(x, y)
	// }

	// func createDivider(divider int /* 2 */) func(x int) int {
	// 	divderFunc := func(x int) int {
	// 		return x / divider /* 2 */
	// 	}
	// 	return divderFunc
}
