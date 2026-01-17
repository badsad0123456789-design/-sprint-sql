package main

import "fmt"

func main() {
	first, second := 1, 2

	var multiplier func(x, y int) int

	multiplier = func(x, y int) int { return x * y }
	fmt.Println(multiplier(first, second))

	divider := func(x, y int) int { return x / y }
	fmt.Println(divider(second, first))

	sumFunc := func(x, y int) int {
		return x + y
	}

	substractFunc := func(x, y int) int {
		return x - y
	}

	fmt.Println(calculate(first, second, sumFunc))
	fmt.Println(calculate(second, first, substractFunc))
}

func calculate(x, y int, action func(x, y int) int) int {
	return action(x, y)
}
