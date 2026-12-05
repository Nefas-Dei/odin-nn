# LEARN WHILE DO

| Odin Syntax | Meaning                               |
| ----------- | ------------------------------------- |
| :=          | Declare a variable and infer its type |
| =           | Assign a new value                    |
| ::          | Declare a constant                    |
| proc        | Declare a procedure (function)        |

Odin uses f32 and f64 for floating point numbers. We'll use f64 for now because our calculations involve decimal values.

```odin
roast: f64 = 0.8
milk: f64 = 0.2

roast_weight: f64 = 4.0
milk weight: f64 = -6.0

bias: f64 = 0.0
```

We explicitly declare types because a neural network works with numerical data, and we should understand the types of data we're manipulating rather than blindly relying on inference.

## First odin Implementaion

[ai-from-scratch/01-neuron/main.odin](./ai-from-scratch/01-neuron/main.odin)

### Understanding

1. **Package declararation**
```odin
package main
```
> Odin organizes code into packages, Our execution belongs to the `main` package.

2. **Import**
```odin
import "core:fmt"
```
> We're importing odin's formatting packages so we can print results.

3. **Procedures declaration**
```odin
calculate_neuraon :: proc{...} -> f64
```
> This is the mathematical equation translated into code.

4. **Return**
```odin
result z
```
> This sends the calculated result back to whoever called the procedure.

