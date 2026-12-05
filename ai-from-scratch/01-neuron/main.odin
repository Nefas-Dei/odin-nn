package main

import "core:fmt"

//calculte the weighted sum of a neuron

calculte_neuron :: proc(
	roast, milk: f64,
	roast_weight, milk_weight: f64,
	bias: f64,
) -> f64 {
	z := (roast * roast_weight) +
	(milk * milk_weight) +
	bias

	return z
}

main :: proc(){
	roast: f64 = 0.8
	milk: f64 = 0.2

	roast_weight: f64 = 4.0
	milk_weight: f64 = -6.0

	bias: f64 = 0.0

	result := calculte_neuron(
		roast,
		milk,
		roast_weight,
		milk_weight,
		bias,
	)

	fmt.println("Neuron output:", result)

	// Neuron output: 2
}
