### A Pluto.jl notebook ###
# v0.20.19

using Markdown
using InteractiveUtils

# ╔═╡ 2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e
# Environment Setup
begin
    import Pkg
    Pkg.activate(temp=true)
    Pkg.add([
        Pkg.PackageSpec(name="LinearAlgebra"),
        Pkg.PackageSpec(name="Test"),
        Pkg.PackageSpec(name="PlutoUI"),
        Pkg.PackageSpec(name="Random")
    ])

    using LinearAlgebra
    using Random
    using Test
    using PlutoUI

    Random.seed!(42)  # For reproducibility
end

# ╔═╡ 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d
md"""
# Day 01: Semiring Algebra & Module Theory

**Date:** 2025-10-02 | **Total Time:** ~180 minutes

## 🎯 Learning Objectives
By the end of this session, you will:
- Understand semiring axioms and how they differ from rings
- Implement algebraic traits in Julia using multiple dispatch
- Build bilinear forms as the foundation for attention scoring
- Create property-based tests for algebraic structures

## 📚 Prerequisites Check
Before starting, you should understand:
- Basic algebra (addition, multiplication, distributivity)
- Julia basics (functions, structs, multiple dispatch)

## 🗓️ Today's Schedule
| Section | Topic | Time |
|---------|-------|------|
| Setup | Environment & Packages | 5 min |
| Reading | Goodman (1999) Semiring Parsing | 15 min |
| Section 1 | Semiring Axioms & Implementation | 40 min |
| Exercise 1 | Property Testing | 20 min |
| Section 2 | Modules over Semirings | 35 min |
| Exercise 2 | Vector Space Operations | 20 min |
| Section 3 | Bilinear Forms | 30 min |
| Exercise 3 | Dot Product Implementation | 15 min |
"""

# ╔═╡ 3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f
md"""
## 📖 Required Reading & Resources

### When to Read What:
1. **Goodman (1999) "Semiring Parsing"** - [Citation: Computational Linguistics 25(4)]
   - 📍 Read NOW before Section 1
   - Focus on: Section 2 (Semiring definitions) and Section 3.1 (Examples)
   - Time: ~10 minutes

2. **Julia Multiple Dispatch Guide**
   - 📍 Read before Exercise 1
   - Focus on: Abstract types and method dispatch
   - Time: ~5 minutes

### Key Questions While Reading:
- What operations must a semiring have?
- Why don't semirings require subtraction?
- How do semirings relate to dynamic programming?
"""

# ╔═╡ 4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a
md"""
## Section 1: Semiring Axioms & Implementation (≈ 40 minutes)

### What You'll Learn:
- The five axioms that define a semiring
- How to encode algebraic structures as Julia traits

### 📚 Read First:
**Now read Goodman (1999), Sections 2-3** focusing on the formal semiring definition

### Guiding Questions While Reading:
- What's the difference between a semiring and a ring?
- Why is the tropical semiring useful for finding shortest paths?
- How does the probability semiring work?
"""

# ╔═╡ 92dbb0b4-feb9-44fb-8e4e-0e45abed4307
md"""
### 🤔 Before We Code: Quick Check
1. What do you predict happens if we forget the additive identity (zero)?
2. Why might the lack of subtraction be useful in neural networks?
3. How does distributivity connect addition and multiplication?
"""

# ╔═╡ 622eeae9-dff5-4f9d-a950-4737a49ce58a
# PROBE - Socratic activation with heavy scaffolding (Week 1)
md"""
### Building Our First Semiring

**THINK-ALOUD MODEL:**
"When I approach implementing a semiring, I ask myself:
- What are my two operations (⊕ and ⊗)?
- What are the identity elements for each?
- How do I verify the axioms hold?"

**STRUCTURED TEMPLATE:**
UNDERSTAND
□ A semiring needs: (S, ⊕, ⊗, 0, 1)
□ ⊕ is associative and commutative with identity 0
□ ⊗ is associative with identity 1
□ ⊗ distributes over ⊕
□ 0 annihilates under ⊗

PLAN
□ Define abstract type for semiring
□ Implement operations as generic functions
□ Create concrete implementations
□ Test all axioms
"""

# ╔═╡ eaeb18ca-921b-4f4f-9173-6454265b9af8
begin
    # Abstract semiring interface
    abstract type Semiring end

    # Generic operations (to be specialized)
    ⊕(a::T, b::T) where T<:Semiring = error("⊕ not implemented for $T")
    ⊗(a::T, b::T) where T<:Semiring = error("⊗ not implemented for $T")
    zero(::Type{T}) where T<:Semiring = error("zero not implemented for $T")
    one(::Type{T}) where T<:Semiring = error("one not implemented for $T")

    # STARTER CODE - Complete the RealSemiring
    struct RealSemiring <: Semiring
        value::Float64
    end

    # TODO: Implement the operations for RealSemiring
    # Step 1: Define ⊕ as standard addition
    ⊕(a::RealSemiring, b::RealSemiring) = RealSemiring(a.value + b.value)

    # Step 2: Define ⊗ as standard multiplication
    ⊗(a::RealSemiring, b::RealSemiring) = # TODO: Complete this line

    # Step 3: Define the additive identity (zero)
    Base.zero(::Type{RealSemiring}) = # TODO: What value makes a ⊕ zero = a?

    # Step 4: Define the multiplicative identity (one)
    Base.one(::Type{RealSemiring}) = # TODO: What value makes a ⊗ one = a?
end

# ╔═╡ 4c693a7d-f282-41d4-b1d8-dbd3f2a28170
# INTERVENE - Theory box targeting common misconceptions
md"""
### 💡 Theory: Why No Subtraction?

**Common Misconception:** "Semirings are just broken rings"
**Reality:** Semirings are more general and appear naturally in many contexts

Consider paths in a graph:
- You can combine paths (addition)
- You can extend paths (multiplication)
- But you can't "subtract" a path!

The **tropical semiring** (ℝ ∪ {∞}, min, +) is perfect for shortest paths:
```
a ⊕ b = min(a, b)  # Choose shorter path
a ⊗ b = a + b      # Concatenate path lengths
```

**Key Insight:** Many algorithms (Dijkstra, Viterbi, Forward-Backward) are just semiring computations with different (⊕, ⊗) choices!

**Bridging Analogy:** Think of semirings like one-way streets - you can go forward (add/multiply) but not backward (subtract/divide).
"""

# ╔═╡ 78334dad-8bfe-4f40-9891-8312edea9fb2
md"""
### 🎯 Self-Monitoring
- Can you explain why 0 ⊗ a = 0 must hold?
- What would break if ⊕ wasn't commutative?
- How would you verify these properties for 1000 random values?
"""

# ╔═╡ 7921e1bb-ef01-4e69-ab91-2bd30b831df8
md"""
## Section 2: Modules over Semirings (≈ 35 minutes)

### What You'll Learn:
- How vectors form modules over semirings
- Scalar multiplication and vector addition in this context

### 📚 Context:
A **module** over a semiring is like a vector space, but using semiring operations instead of field operations.
"""

# ╔═╡ 6c88235a-22e8-408c-8c98-cc648aef7e06
md"""
### Building Semimodules

In attention, our queries, keys, and values are vectors that form a semimodule over our chosen semiring. Let's implement this structure.
"""

# ╔═╡ d067bb2a-cd1e-474d-be31-c590c3fda369
md"""
## Section 3: Bilinear Forms - The Heart of Attention (≈ 30 minutes)

### What You'll Learn:
- Bilinear forms as similarity measures
- Connection to dot products and attention scoring

### Key Concept:
A **bilinear form** B: V × V → S takes two vectors and produces a scalar using the semiring operations.
"""

# ╔═╡ 81d8bb80-4891-4f9b-a793-e85e644dec7c
md"""
### 💡 Theory: Why Bilinear Forms?

In standard attention, the scoring function is:
```
score(q, k) = q^T k / √d
```

This is a bilinear form! In our algebraic framework:
- **Real semiring**: Standard dot product → softmax attention
- **Log semiring**: Log-domain computation → numerical stability
- **Tropical semiring**: Max of sums → hard attention

The bilinear form is what makes attention "pay attention" - it measures similarity between queries and keys.
"""

# ╔═╡ 20110fc2-cf01-4027-937f-5ad4ec377885
md"""
## 🏋️ Deliberate Practice Session

**Target Success Rate:** 60-70% (optimal challenge zone)
**Practice Design:** Interleaved topics, spaced retrieval, contextual variation
"""

# ╔═╡ a140bddb-4f2f-49d6-8d3b-57952f01918f
md"""
### 🔄 Retrieval Practice (5 minutes) - No Notes!
Before we start new exercises, retrieve what you learned:
1. Write the five semiring axioms from memory
2. Explain why semirings don't need subtraction
3. What's the relationship between a semiring and its semimodule?
"""

# ╔═╡ 842eecbb-c106-4ff9-857e-774191fb5424
md"""
### Exercise Set A: Foundation (≈ 20 minutes)
**Goal:** Build fluency with semiring implementations
**Success Target:** 70-80%
"""

# ╔═╡ 86238b3c-27c9-47ca-a9c5-c13f4df6b299
begin
    # Exercise 1A: Implement the Tropical Semiring
    struct TropicalSemiring <: Semiring
        value::Float64  # Use -Inf for "zero"
    end

    # TODO: Implement tropical operations
    # Remember: ⊕ is min, ⊗ is +
    # Week 1 scaffolding: 70% complete
    ⊕(a::TropicalSemiring, b::TropicalSemiring) = TropicalSemiring(min(a.value, b.value))
    ⊗(a::TropicalSemiring, b::TropicalSemiring) = # TODO: What operation extends paths?
    Base.zero(::Type{TropicalSemiring}) = TropicalSemiring(Inf)  # Infinity is identity for min
    Base.one(::Type{TropicalSemiring}) = # TODO: What's identity for addition?

    # Test your implementation
    @testset "Tropical Semiring" begin
        a = TropicalSemiring(3.0)
        b = TropicalSemiring(5.0)
        @test (a ⊕ b).value == 3.0  # min(3,5) = 3
        @test_skip (a ⊗ b).value == 8.0  # Will work when you complete TODO
    end
end

# ╔═╡ a5366d69-bec0-497f-bce0-35eab0c57de7
# Exercise 1B: Debug this buggy implementation
begin
    struct LogSemiring <: Semiring
        log_value::Float64  # Stores log(actual_value)
    end

    # This implementation has bugs. Find and fix them!
    ⊕(a::LogSemiring, b::LogSemiring) = LogSemiring(a.log_value + b.log_value)  # Bug!
    ⊗(a::LogSemiring, b::LogSemiring) = LogSemiring(a.log_value * b.log_value)  # Bug!

    md"""
    ### 🐛 Debug Challenge
    The LogSemiring above has errors. Can you:
    1. Identify what's wrong?
    2. Explain why it fails?
    3. Fix it correctly?

    Hint: In log space, log(a*b) = log(a) + log(b) and log(a+b) = ?
    """
end

# ╔═╡ 7fe09fb6-539f-45e5-8d93-3e02b6668664
md"""
### Exercise Set B: Extension (≈ 15 minutes)
**Goal:** Apply concepts in novel contexts
**Success Target:** 50-60%
"""

# ╔═╡ 10623e59-3e9d-4d4b-be7e-3fa395df7d7a
begin
    # Exercise 2: Property-based testing
    function verify_semiring_axioms(::Type{T}, test_values) where T<:Semiring
        results = Dict{String, Bool}()

        for _ in 1:100  # Run 100 random tests
            a, b, c = rand(test_values, 3)
            z = zero(T)
            o = one(T)

            # TODO: Check associativity of ⊕
            results["⊕ associative"] = # TODO: Test (a ⊕ b) ⊕ c == a ⊕ (b ⊕ c)

            # TODO: Check commutativity of ⊕
            results["⊕ commutative"] = # TODO: Complete this test

            # TODO: Add more axiom checks
        end

        return results
    end

    md"""
    ### 💭 Strategy Exploration
    Implement property-based testing for semirings. This tests our axioms with random values to ensure they hold universally.
    """
end

# ╔═╡ 1bf3b99d-a49c-49f9-8b4b-4cfa29ad5b7e
md"""
### Exercise Set C: Stretch Zone (≈ 10 minutes)
**Goal:** Push boundaries, embrace productive struggle
**Success Target:** 30-40% (errors are learning!)
**Note:** These are meant to be hard. Struggle is the point.
"""

# ╔═╡ 198026dd-30b0-40a0-b217-9729097e5244
begin
    # Exercise 3: Design a new semiring for attention
    md"""
    ### 🚀 Transfer Challenge
    Design a semiring that would give different attention behavior:

    1. **Bounded Semiring**: Values in [0,1], ⊕ = max, ⊗ = min
    2. **Fuzzy Semiring**: For uncertainty, ⊕ = probabilistic OR, ⊗ = probabilistic AND
    3. **Your own**: Invent a semiring for a specific use case

    What attention behavior would each produce?
    """

    # Stretch implementation space
    struct BoundedSemiring <: Semiring
        value::Float64
        function BoundedSemiring(v)
            new(clamp(v, 0.0, 1.0))
        end
    end

    # TODO: How would you define ⊕ and ⊗ for bounded values?
    # What would this mean for attention patterns?
end

# ╔═╡ c565723a-30e6-42f5-b834-5d77662a5cf0
md"""
### 📅 Spaced Review Schedule
Mark today's date. Review this material:
- Tomorrow (2025-10-03)
- 2025-10-05 (3 days)
- 2025-10-09 (1 week)
- 2025-10-16 (2 weeks)
- 2025-11-02 (1 month)

Track your success rate at each review!
"""

# ╔═╡ 162e556b-bb37-4109-bae8-c533cbcd4504
md"""
## 🎯 Knowledge Check

### Hinge-Point Question
**Question:** What's the key difference between a semiring and a ring?

A) Semirings have two operations while rings have one
B) Semirings lack additive inverses (no subtraction)
C) Semirings are always commutative
D) Semirings require division

<details>
<summary>Answer & Explanation</summary>

**Correct: B**

A semiring (S, ⊕, ⊗, 0, 1) has:
- Two operations (like a ring)
- NO requirement for additive inverses

This makes semirings more general. Examples:
- Natural numbers ℕ form a semiring (can't subtract to get negatives)
- Tropical semiring has no additive inverses for min operation
- This is why semirings appear naturally in optimization and graphs
</details>

### Quick Self-Assessment
Rate your understanding (1-5):
- [ ] I can list the five semiring axioms
- [ ] I can implement a new semiring in Julia
- [ ] I understand why attention uses bilinear forms
- [ ] I can explain modules over semirings
"""

# ╔═╡ 03b05f64-fc21-4e25-8aeb-5cb5394ffd74
md"""
## 📝 Mini Quiz (5 minutes)

1. **Conceptual:** Why does the tropical semiring use min and + as operations?
2. **Application:** Given RealSemiring values [2,3,4], compute (2⊕3)⊗4
3. **Derivation:** Prove that 0⊗a = 0 must hold in any semiring
"""

# ╔═╡ 3d6c1105-1f84-4253-b0ea-7ff299f4cd9b
md"""
### Solutions:
<details>
<summary>Click to reveal</summary>

1. Min selects the best (shortest) path, + combines path lengths
2. (2⊕3)⊗4 = 5⊗4 = 20 (using standard + and ×)
3. Proof: 0⊗a = (0⊕0)⊗a = (0⊗a)⊕(0⊗a), so 0⊗a = 0
</details>
"""

# ╔═╡ 17b90aff-30af-4358-b10c-680f4945e801
md"""
## 🔄 Synthesis & Metacognitive Reflection

### Performance Calibration
Rate your understanding and track your accuracy:

### 📊 Quick Self-Assessment
1. **Conceptual Understanding** (1-10): ___
2. **Implementation Confidence** (1-10): ___
3. **Transfer Readiness** (1-10): ___

Now test yourself (no notes!):
- Can you write the semiring axioms from memory? ✓/✗
- Can you explain why no subtraction is needed? ✓/✗
- Can you identify when NOT to use the real semiring? ✓/✗

**Actual vs Perceived:** Did your confidence match your performance?

### Metacognitive Analysis

#### What Worked Well?
- Which thinking strategy helped most today?
- At what moment did the concept "click"?
- What scaffolding was most useful?

#### Where Did You Struggle?
- What type of difficulty was it?
  - [ ] Conceptual (didn't understand why)
  - [ ] Procedural (didn't know how)
  - [ ] Factual (missing prerequisite knowledge)
- What would help next time?

#### Learning Process Insights
- "The hardest part was understanding why we need distributivity because..."
- "I had an 'aha!' moment when I realized semirings are everywhere in algorithms..."
- "If I taught this, I would emphasize the connection to optimization problems..."

### Today's Key Takeaways:
1. **Algebraic Foundation:** Semirings provide the minimal structure needed for attention
2. **Numerical Practice:** Different semirings give different computational properties
3. **Theoretical Connection:** Many algorithms are just semiring computations in disguise
4. **Meta-Learning:** Abstract algebra becomes concrete through implementation

### Debugging Your Understanding
If something isn't clear:
1. **Identify the gap:** Is it notation, concept, or application?
2. **Trace back:** Where did confusion start?
3. **Try alternatives:**
   - Re-read with different focus
   - Work a simpler example
   - Explain to rubber duck
   - Draw a diagram

### Preparation for Transfer
How might you apply today's learning to:
- A different data type (e.g., graphs instead of vectors)?
- A different domain (e.g., parsing instead of attention)?
- A harder constraint (e.g., distributed computation)?

### 🚀 Preview & Preparation for Day 02:
Tomorrow builds on today by implementing actual attention using our semiring framework.

**Pre-thinking questions:**
1. How might different semirings affect attention patterns?
2. What numerical issues might arise with exponentials?
3. What would break if we used the tropical semiring for attention?
"""

# ╔═╡ 7ebb2096-d36d-4850-8134-f793b2e40ef0
md"""
## 📚 Solutions

<details>
<summary>Complete RealSemiring Solution</summary>
"""

# ╔═╡ c9eb0a27-c806-49c6-869c-b77d99c18317
begin
    # Complete solution
    struct RealSemiringSolution <: Semiring
        value::Float64
    end

    ⊕(a::RealSemiringSolution, b::RealSemiringSolution) =
        RealSemiringSolution(a.value + b.value)
    ⊗(a::RealSemiringSolution, b::RealSemiringSolution) =
        RealSemiringSolution(a.value * b.value)
    Base.zero(::Type{RealSemiringSolution}) = RealSemiringSolution(0.0)
    Base.one(::Type{RealSemiringSolution}) = RealSemiringSolution(1.0)

    md"""
    The complete implementation uses standard arithmetic operations.
    """
end

# ╔═╡ a5260881-f560-4d00-90a6-c7fbbc4ec11d
md"""
</details>

<details>
<summary>Complete TropicalSemiring Solution</summary>
"""

# ╔═╡ f6cf32cc-a381-4c00-9852-ee238a3ae883
begin
    struct TropicalSemiringSolution <: Semiring
        value::Float64
    end

    ⊕(a::TropicalSemiringSolution, b::TropicalSemiringSolution) =
        TropicalSemiringSolution(min(a.value, b.value))
    ⊗(a::TropicalSemiringSolution, b::TropicalSemiringSolution) =
        TropicalSemiringSolution(a.value + b.value)
    Base.zero(::Type{TropicalSemiringSolution}) = TropicalSemiringSolution(Inf)
    Base.one(::Type{TropicalSemiringSolution}) = TropicalSemiringSolution(0.0)

    md"""
    The tropical semiring uses min for ⊕ (selecting best path) and + for ⊗ (combining costs).
    """
end

# ╔═╡ aa671388-ac64-47e8-aa83-1427718caa07
# DIAGNOSE - Immediate testing with varied contexts
@testset "RealSemiring Properties" begin
    # Create test values
    a = RealSemiring(2.0)
    b = RealSemiring(3.0)
    c = RealSemiring(4.0)
    z = zero(RealSemiring)
    o = one(RealSemiring)

    # Associativity of ⊕
    @test (a ⊕ b) ⊕ c == a ⊕ (b ⊕ c)

    # Commutativity of ⊕
    @test a ⊕ b == b ⊕ a

    # Identity for ⊕
    @test a ⊕ z == a

    # Associativity of ⊗
    @test_skip (a ⊗ b) ⊗ c == a ⊗ (b ⊗ c)  # Will work when you complete TODO

    # Identity for ⊗
    @test_skip a ⊗ o == a  # Will work when you complete TODO

    # Distributivity
    @test_skip a ⊗ (b ⊕ c) == (a ⊗ b) ⊕ (a ⊗ c)  # Will work when you complete TODO

    # Annihilation
    @test_skip a ⊗ z == z  # Will work when you complete TODO
end

# ╔═╡ 91105947-136e-4dc8-8107-7da0a6bc09fe
begin
    # Semimodule vectors
    struct SemimoduleVector{T<:Semiring}
        components::Vector{T}
    end

    # Vector addition using semiring ⊕
    function Base.:+(v1::SemimoduleVector{T}, v2::SemimoduleVector{T}) where T
        @assert length(v1.components) == length(v2.components) "Vectors must have same dimension"
        # TODO: Implement vector addition using ⊕
        # HINT: Use comprehension or map with ⊕
        SemimoduleVector([v1.components[i] ⊕ v2.components[i]
                         for i in 1:length(v1.components)])
    end

    # Scalar multiplication using semiring ⊗
    function Base.:*(s::T, v::SemimoduleVector{T}) where T<:Semiring
        # TODO: Implement scalar multiplication
        # HINT: Multiply each component by s using ⊗
        SemimoduleVector([s ⊗ c for c in v.components])
    end
end

# ╔═╡ d75bf37f-f73b-4e1e-92af-20e283903311
# Test semimodule operations
@testset "Semimodule Operations" begin
    v1 = SemimoduleVector([RealSemiring(1.0), RealSemiring(2.0)])
    v2 = SemimoduleVector([RealSemiring(3.0), RealSemiring(4.0)])
    s = RealSemiring(2.0)

    # Vector addition
    v3 = v1 + v2
    @test v3.components[1].value ≈ 4.0
    @test v3.components[2].value ≈ 6.0

    # Scalar multiplication (when implemented)
    v4 = s * v1
    @test_skip v4.components[1].value ≈ 2.0
    @test_skip v4.components[2].value ≈ 4.0
end

# ╔═╡ f020d03b-59ad-419f-846f-a6e069ab29d5
begin
    # Bilinear form (dot product in semiring)
    function bilinear_form(v1::SemimoduleVector{T}, v2::SemimoduleVector{T}) where T<:Semiring
        @assert length(v1.components) == length(v2.components) "Vectors must have same dimension"

        # TODO: Implement dot product using ⊗ for multiplication and ⊕ for sum
        # Step 1: Multiply corresponding components with ⊗
        products = [v1.components[i] ⊗ v2.components[i]
                   for i in 1:length(v1.components)]

        # Step 2: Sum using ⊕ (fold/reduce)
        # TODO: Complete this reduction
        # HINT: Start with zero(T) and repeatedly apply ⊕
        result = zero(T)
        for p in products
            result = result ⊕ p
        end
        return result
    end

    # Convenience dot product notation
    Base.:⋅(v1::SemimoduleVector{T}, v2::SemimoduleVector{T}) where T = bilinear_form(v1, v2)
end

# ╔═╡ 65185321-c3b6-4d01-9184-ee368bfb9fab
# Test bilinear form
@testset "Bilinear Form Properties" begin
    v1 = SemimoduleVector([RealSemiring(1.0), RealSemiring(2.0)])
    v2 = SemimoduleVector([RealSemiring(3.0), RealSemiring(4.0)])

    # Dot product
    dot_result = v1 ⋅ v2
    @test dot_result.value ≈ 11.0  # 1*3 + 2*4 = 11

    # Bilinearity: Linear in first argument
    s = RealSemiring(2.0)
    @test_skip (s * v1) ⋅ v2 == s ⊗ (v1 ⋅ v2)
end

# ╔═╡ a9a2a139-3e83-4575-bd4a-332ade49b773
md"""
</details>

<details>
<summary>LogSemiring Debug Solution</summary>

The bugs in LogSemiring:
1. ⊕ should compute log(exp(a) + exp(b)), not a + b
2. ⊗ should compute a + b (since log(xy) = log(x) + log(y))

Correct implementation uses logsumexp for numerical stability:
```julia
⊕(a::LogSemiring, b::LogSemiring) =
    LogSemiring(logsumexp(a.log_value, b.log_value))
⊗(a::LogSemiring, b::LogSemiring) =
    LogSemiring(a.log_value + b.log_value)
```
</details>
"""

# ╔═╡ Cell order:
# ╠═1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d
# ╠═2b3c4d5e-6f7a-8b9c-0d1e-2f3a4b5c6d7e
# ╠═3c4d5e6f-7a8b-9c0d-1e2f-3a4b5c6d7e8f
# ╠═4d5e6f7a-8b9c-0d1e-2f3a-4b5c6d7e8f9a
# ╠═92dbb0b4-feb9-44fb-8e4e-0e45abed4307
# ╠═622eeae9-dff5-4f9d-a950-4737a49ce58a
# ╠═eaeb18ca-921b-4f4f-9173-6454265b9af8
# ╠═aa671388-ac64-47e8-aa83-1427718caa07
# ╠═4c693a7d-f282-41d4-b1d8-dbd3f2a28170
# ╠═78334dad-8bfe-4f40-9891-8312edea9fb2
# ╠═7921e1bb-ef01-4e69-ab91-2bd30b831df8
# ╠═6c88235a-22e8-408c-8c98-cc648aef7e06
# ╠═91105947-136e-4dc8-8107-7da0a6bc09fe
# ╠═d75bf37f-f73b-4e1e-92af-20e283903311
# ╠═d067bb2a-cd1e-474d-be31-c590c3fda369
# ╠═f020d03b-59ad-419f-846f-a6e069ab29d5
# ╠═81d8bb80-4891-4f9b-a793-e85e644dec7c
# ╠═65185321-c3b6-4d01-9184-ee368bfb9fab
# ╠═20110fc2-cf01-4027-937f-5ad4ec377885
# ╠═a140bddb-4f2f-49d6-8d3b-57952f01918f
# ╠═842eecbb-c106-4ff9-857e-774191fb5424
# ╠═86238b3c-27c9-47ca-a9c5-c13f4df6b299
# ╠═a5366d69-bec0-497f-bce0-35eab0c57de7
# ╠═7fe09fb6-539f-45e5-8d93-3e02b6668664
# ╠═10623e59-3e9d-4d4b-be7e-3fa395df7d7a
# ╠═1bf3b99d-a49c-49f9-8b4b-4cfa29ad5b7e
# ╠═198026dd-30b0-40a0-b217-9729097e5244
# ╠═c565723a-30e6-42f5-b834-5d77662a5cf0
# ╠═162e556b-bb37-4109-bae8-c533cbcd4504
# ╠═03b05f64-fc21-4e25-8aeb-5cb5394ffd74
# ╠═3d6c1105-1f84-4253-b0ea-7ff299f4cd9b
# ╠═17b90aff-30af-4358-b10c-680f4945e801
# ╠═7ebb2096-d36d-4850-8134-f793b2e40ef0
# ╠═c9eb0a27-c806-49c6-869c-b77d99c18317
# ╠═a5260881-f560-4d00-90a6-c7fbbc4ec11d
# ╠═f6cf32cc-a381-4c00-9852-ee238a3ae883
# ╠═a9a2a139-3e83-4575-bd4a-332ade49b773
