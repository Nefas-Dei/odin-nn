# LEARN WHILE DO

## What a Neural Network Actually is

### A Neural Network is like a Group of Taste-Testers

Imagine you are trying to predict whether a mystery cup of coffee will taste **great** or **terriable**, based on 2 sliders:

1. Roast darkness (from light to dark)
2. Milkiness (from black to very milk)

A tiny neural Network is juat **layers of simple decision-makers** (called neurons or nodes) passing guesses forward:

- **Input Layer (The Facts)**: Holds your numbers, rost = `0.8` and milk = `0.2`.
- **Hidden Layer (The Taste-Testers)**: Each testers look at the numbers, multiplies each one by how much that tester cares about it(called a **weight**), adds a persional starting bias (called a **bias**), and squishes or filters the result through a simple rule (called an **activation function**) like "only pass a positive signal if you're exicited enough."
- **Outer Layer (The Final Verdict)**: Takes the tester's opinions and produces the final predictions. For example, `0.76` (pretty confident it's good).

> **Note:**
>
> - The input layer doesn't usually perform decisions; it receives the input features.
> - Each neuron calculates a weighted sum, adds its bias, and applies an activation function.
> - The output layer produces the prediction. For binary classification, a sigmoid output can represent a probability.

---

## How It Learns

### The Trial-and-Error Loop

At first, all weights are random guesses, so the network is terrible at predicting. Like humans learning for networks happen in a look:

1. **Guess (Forward Pass)**: Feed in an example whose true answer you already know.
2. **Check the Mistake (Loss)**: Compare the network's guess to the real answer. Big miss -> big error; close guess -> small error.
3. **Blame & Adjust (Backpropagation + Update)**: Work backward from output to see which weights pushed the guess the wrong way, and nudge those weights slightly in better direction. It can learn from mistakes unlike humans and Gemini.
4. **Repeat**: Do this hundreds or thousands of times until the guesses get reliable. They say repeatation is the key of success but who will bother execpt a neural network.

> **Note:**
>
> - Backpropagation calculates gradients indicating how changing each parameter affects the loss. An optimiser uses those gradients to update weights and biases.
> - Backpropagation calculates how the network should change. Gradient descent actually changes it.

---

![Schematics of an artificial neuron.](image.png)

4 ingredients of artificial neuron:

1. Inputs: x1, x2
2. Weights: w1, w2
3. Bias: b
4. Activation Function: f

> Note:
> The weights of an input node is indicative of the strength of this node.
>
> The bias gives the ability to shift the activation curve up and down. It does not depend on any input.

The calculation is:

$$z = w_1 x_1 + w_2 x_2 + b$$

---

Imagine one taste-tester who loves 'dark roast' and dislikes lots of milk.

- **Dark roast**: if the coffee is dark, the tester gives a thumbs-up
- **Milk**: If there is lots of milk, the tester frowns
- **Decision**: The tester weights 'dark roast' afainst 'too much milk' to decide if the cup tastes good

+/ If this taste-tasster gets a cup that is very dark and has almost no milk, what will be their reaction?

+/ The tester gets a cup that is very dark, so they want to say positive but there's a lot of milk in it too.

- **Dark roast pull**: Wants to push the score up.
- **Heavy milk pull** Wants to pull the score down

How will he decide whether the final call leans toward?

In a neural network, the taste-tester doesn't sip a real cup; it uses number to weigh the pulls:

- **+ve weight**: Adds points toward score up (love dark roast)
- **-ve weight**: Subtracts points toward score down (dislike lots of milk)
- **Adding them up**: The tester adds those points together to see which side wins overall.

_Eg_:

- dark roast adds `+4` points
- milk subtracts `-6` points

when we combine `+4` and `-6` leaving `-2`. A -ve score means the tester predicts the coffee tastes bad.

Suppose the coffee actually tasted great in real life, even through the tester gave it a bad score (`-2`).

If we were adjusting how much this taster cares about milk (`-6`). would we make that milk penalty less harsh (closer to `0`) or even harsher (like `-10`).


---

| Type | Name | Value |
|---|---|---:|
| Input | Roast darkness | 0.8 |
| Input | Milkiness | 0.2 |
| Weight | 1 | +4 |
| Weight | 2 | -6 |
| Bias | — | 0 |

$$ z = (0.8 *4) + (0.2 *-6) + 0$$
$$ z = 3.2 - 1.2 = 2.0$$

This is the weighted sum, before applying an activation function.

> The neuron hasn't decided whether the coffee is good yet, it has only calculated a weighted sum.



