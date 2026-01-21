package main

import "fmt"

func main() {
	for i := 0; i < 10; i++ {
		// fmt.Println(i)
	}
	sum := 1
	for sum < 20 {
		sum += sum
		// fmt.Println(sum)
	}

	for sum <= 100 {
		sum += 1
		// fmt.Println(sum)
	}
	for i := 0; i <= 20; i++ {
		if %2 == 1 {
			continue
		}
	}
}
