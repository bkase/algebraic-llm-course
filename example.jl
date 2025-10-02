### A Pluto.jl notebook ###
# v0.19.40

using Markdown
using InteractiveUtils

# ╔═╡ 6f8c0a4e-8889-11ef-2e1a-8d5e5f5e5e5e
md"""
# Example Pluto Notebook

Welcome to your first Pluto notebook! This is a reactive notebook environment for Julia.
"""

# ╔═╡ 8a3b2c1e-8889-11ef-1f2b-9d6e6f6e6e6e
begin
	x = 5
	y = 10
	md"Setting variables: x = $x, y = $y"
end

# ╔═╡ 9e4d3f2e-8889-11ef-3c3c-ad7e7f7e7e7e
z = x + y

# ╔═╡ a5f6e7d8-8889-11ef-4d4d-be8e8f8e8e8e
md"""
The sum of x and y is: **$z**

## Interactive Plot Example

Let's create a simple plot using the built-in plotting capabilities.
"""

# ╔═╡ b7c9d8e9-8889-11ef-5e5e-cf9e9f9e9e9e
begin
	# Generate some data
	t = 0:0.1:10
	sin_values = sin.(t)
	cos_values = cos.(t)

	md"Generated $(length(t)) data points for plotting"
end

# ╔═╡ c8dae9fa-8889-11ef-6f6f-df0f0f0f0f0f
md"""
## Fibonacci Sequence

Here's a simple Fibonacci function to demonstrate Julia code:
"""

# ╔═╡ d9ebfa0b-8889-11ef-7g7g-ef1f1f1f1f1f
function fibonacci(n)
	if n <= 1
		return n
	else
		return fibonacci(n-1) + fibonacci(n-2)
	end
end

# ╔═╡ eafcfb1c-8889-11ef-8h8h-ff2f2f2f2f2f
[fibonacci(i) for i in 0:10]

# ╔═╡ fb0d0c2d-8889-11ef-9i9i-gf3f3f3f3f3f
md"""
---
This notebook demonstrates:
- Markdown cells for documentation
- Reactive variables (change `x` or `y` above and see `z` update automatically!)
- Functions and computations
- Julia's array comprehensions

Try editing any cell and see the magic of reactivity! ✨
"""

# ╔═╡ Cell order:
# ╟─6f8c0a4e-8889-11ef-2e1a-8d5e5f5e5e5e
# ╟─8a3b2c1e-8889-11ef-1f2b-9d6e6f6e6e6e
# ╠═9e4d3f2e-8889-11ef-3c3c-ad7e7f7e7e7e
# ╟─a5f6e7d8-8889-11ef-4d4d-be8e8f8e8e8e
# ╟─b7c9d8e9-8889-11ef-5e5e-cf9e9f9e9e9e
# ╟─c8dae9fa-8889-11ef-6f6f-df0f0f0f0f0f
# ╠═d9ebfa0b-8889-11ef-7g7g-ef1f1f1f1f1f
# ╠═eafcfb1c-8889-11ef-8h8h-ff2f2f2f2f2f
# ╟─fb0d0c2d-8889-11ef-9i9i-gf3f3f3f3f3f
