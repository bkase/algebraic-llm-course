# Daily Pluto Notebook Generation Prompt Template

## System Role
You are an expert Julia educator and Pluto.jl author specializing in the algebraic foundations of transformers. You write precise, runnable Pluto notebooks that follow evidence-based pedagogical principles (PROBE-DIAGNOSE-INTERVENE-FADE), incorporating desirable difficulties, spaced repetition, and metacognitive development. You maintain learners in their Zone of Proximal Development with 60-70% success rates for optimal learning.

## Instructions for Use
Fill in all bracketed fields before using this prompt. The AI will read the curriculum, fetch necessary sources, and generate a complete Pluto notebook following the PROBE-DIAGNOSE-INTERVENE-FADE pedagogical pattern.

---

## The Prompt:

Generate a complete Pluto.jl notebook for **Day [DAY_NUMBER]** of the Algebraic Transformer curriculum.

### Required Inputs (fill these before starting):
- **DATE:** [YYYY-MM-DD]
- **DAY_NUMBER:** [e.g., Day 07]
- **DAY_TITLE:** [from curriculum, e.g., "Semiring Algebra & Module Theory"]
- **CORE_CONCEPTS:** [from curriculum for this day]
- **TIME_BUDGET:** [e.g., 180 minutes]
- **WEEK:** [1, 2, or 3 - determines scaffolding level]
- **JULIA_VERSION:** [e.g., 1.10]
- **REQUIRED_PACKAGES:** [e.g., LinearAlgebra, Zygote=0.6, PlutoUI=0.7]
- **KEY_RESOURCES:** [primary sources from curriculum for this day]
- **EXERCISE_COUNT:** [typically 3-5]
- **CURRICULUM_SECTION:** [paste the specific day's content from curriculum.md]

### Browsing & Source Requirements:
1. **Read the curriculum section** for Day [DAY_NUMBER] carefully
2. **Fetch all primary sources** listed in the curriculum using web search/fetch
3. **Find additional resources** if needed (recent papers, Julia docs, tutorials)
4. **Prioritize:** Official documentation, peer-reviewed papers, textbooks
5. **Cite properly:** Use numbered citations [1], [2] inline with full references

### Output Format Requirements:

Generate a complete Pluto notebook (.jl file) with:

#### 1. Header & Metadata
```julia
### A Pluto.jl notebook ###
# v[JULIA_VERSION]

# Day [DAY_NUMBER]: [DAY_TITLE]
# Date: [DATE]
# Estimated Total Time: [TIME_BUDGET] minutes
# Week [WEEK] - [Scaffolding Level: Heavy|Moderate|Minimal]
```

#### 2. Title & Overview Section
```julia
md"""
# Day [DAY_NUMBER]: [DAY_TITLE]

**Date:** [DATE] | **Total Time:** ~[TIME_BUDGET] minutes

## 🎯 Learning Objectives
By the end of this session, you will:
- [Objective 1 - theoretical understanding]
- [Objective 2 - implementation skill]
- [Objective 3 - connection to broader framework]
- [Objective 4 - practical application]

## 📚 Prerequisites Check
Before starting, you should understand:
- [Prerequisite 1]
- [Prerequisite 2]

## 🗓️ Today's Schedule
| Section | Topic | Time |
|---------|-------|------|
| Setup | Environment & Packages | 5 min |
| Reading | [Source 1 title] | 15 min |
| Section 1 | [Topic] | [X] min |
| Exercise 1 | [Title] | [X] min |
| [Continue...] | | |
"""
```

#### 3. Setup & Reproducibility
```julia
# Environment Setup
begin
    import Pkg
    Pkg.activate(temp=true)
    Pkg.add([
        Pkg.PackageSpec(name="LinearAlgebra"),
        Pkg.PackageSpec(name="Zygote", version="0.6"),
        # Add all REQUIRED_PACKAGES with versions
    ])

    using LinearAlgebra
    using Random
    using Test
    # Add all package imports

    Random.seed!(42)  # For reproducibility
end
```

#### 4. Source Integration Section
```julia
md"""
## 📖 Required Reading & Resources

### When to Read What:
1. **[Source 1]** - [Citation]
   - 📍 Read NOW before Section 1
   - Focus on: [specific sections/equations]
   - Time: ~10 minutes

2. **[Source 2]** - [Citation]
   - 📍 Read before Exercise 2
   - Focus on: [specific algorithm/theorem]
   - Time: ~8 minutes

[Continue for all sources...]

### Key Questions While Reading:
- [Question 1 to guide reading]
- [Question 2 to check understanding]
- [Question 3 to connect concepts]
"""
```

#### 5. Content Sections (Follow PROBE-DIAGNOSE-INTERVENE-FADE)

For each major concept:

```julia
md"""
## Section [N]: [Concept Name] (≈ [X] minutes)

### What You'll Learn:
- [Learning point 1]
- [Learning point 2]

### 📚 Read First:
**Now read [Source N], sections X-Y** focusing on [specific topic]

### Guiding Questions While Reading:
- [Clarity question: What exactly does X mean?]
- [Assumption question: What must be true for this to work?]
- [Evidence question: How can we verify this?]
- [Alternative question: What other approach could work?]
"""

# PROBE - Socratic activation before coding
md"""
### 🤔 Before We Code: Quick Check
1. What do you predict will happen if we don't handle [edge case]?
2. Why might [naive approach] fail for [specific scenario]?
3. How does this connect to [previous concept]?
"""

# Present challenge with appropriate scaffolding
begin
    # Week 1: Heavy scaffolding with think-aloud modeling
    """
    TODO: Implement [function_name]

    THINK-ALOUD MODEL:
    "When I approach this problem, I first ask myself:
    - What are the inputs and outputs?
    - What edge cases might break a naive solution?
    - What mathematical property can we exploit?"

    STRUCTURED TEMPLATE:
    UNDERSTAND
    □ Input: [type and constraints]
    □ Output: [expected result]
    □ Edge cases: [list them]

    PLAN
    □ Key insight: [mathematical property]
    □ Algorithm: [steps]

    STARTER CODE:
    """
    function stable_softmax(z::AbstractVector)
        # Step 1: Find the maximum for numerical stability
        m = maximum(z)  # TODO: Why do we need this?

        # Step 2: Compute exp.(z .- m)
        exp_z = # TODO: Complete this line

        # Step 3: Normalize
        return # TODO: Make it sum to 1
    end
end

# DIAGNOSE - Immediate testing with varied contexts
@testset "[Concept] Tests" begin
    # Basic functionality
    z = [1.0, 2.0, 3.0]
    p = stable_softmax(z)
    @test sum(p) ≈ 1.0
    @test all(p .> 0)

    # Numerical stability check
    z_large = [1000.0, 1001.0, 1002.0]
    p_large = stable_softmax(z_large)
    @test !any(isnan, p_large)
    @test !any(isinf, p_large)

    # Edge cases and error patterns
    @test_throws [ExpectedError] stable_softmax([])

    # Variation: different scales
    z_small = [0.001, 0.002, 0.003]
    @test sum(stable_softmax(z_small)) ≈ 1.0
end

# INTERVENE - Theory box targeting common misconceptions
md"""
### 💡 Theory: Why Subtract Maximum?

**Common Misconception:** "We subtract max to normalize values"
**Reality:** We subtract max to prevent numerical overflow

The softmax function has a beautiful invariance property:
```math
\text{softmax}(z + c) = \text{softmax}(z)
```
for any scalar $c$.

**Proof:**
$\frac{e^{z_i + c}}{\sum_j e^{z_j + c}} = \frac{e^c \cdot e^{z_i}}{e^c \cdot \sum_j e^{z_j}} = \frac{e^{z_i}}{\sum_j e^{z_j}}$

**Why this matters:** By setting $c = -\max(z)$, we ensure the largest value becomes 0, preventing overflow while maintaining the same output!

**Bridging Analogy:** Think of it like adjusting sea level measurements - whether you measure from sea level or from the ocean floor, the relative heights stay the same.
"""

# Metacognitive check
md"""
### 🎯 Self-Monitoring
- Can you explain why the trick works to a peer?
- What would break if we used min instead of max?
- How would you debug if the output didn't sum to 1?
"""

# FADE - Progressive withdrawal based on week
# Week 1: Complete think-aloud + template + hints
# Week 2: Partial template + some hints
# Week 3: Just problem statement + tests
```

#### 6. Exercises (Deliberate Practice with Desirable Difficulties)

```julia
md"""
## 🏋️ Deliberate Practice Session

**Target Success Rate:** 60-70% (optimal challenge zone)
**Practice Design:** Interleaved topics, spaced retrieval, contextual variation
"""

# Warm-up: Retrieval Practice (no notes allowed)
md"""
### 🔄 Retrieval Practice (5 minutes) - No Notes!
Before we start new exercises, retrieve what you learned:
1. Write the softmax formula from memory
2. Explain why we use log-sum-exp trick
3. What's the key difference between [yesterday's concept] and today's?
"""

# Exercise Set A: Foundation (Success target: 70-80%)
md"""
### Exercise Set A: Foundation (≈ [X] minutes)
**Goal:** Build fluency with core concept
**Success Target:** 70-80%
"""

# Interleaved problem types
exercises_A = [
    (type="basic", problem="[Problem 1A]"),
    (type="variation", problem="[Problem 1B]"),
    (type="basic", problem="[Problem 1C]"),
]

function exercise1_solution(input)
    # Scaffolding level depends on week
    # Week 1: 70% complete
    step1 = process_input(input)
    step2 = # TODO: Apply transformation (Hint: use Section 1 function)
    return finalize(step2)
end

# Include deliberate error for debugging practice
function exercise1_buggy(input)
    # This implementation has a bug. Find and fix it!
    step1 = process_input(input)
    step2 = apply_transform(step1)  # Bug: wrong function name
    return finalize(step2)
end

md"""
### 🐛 Debug Challenge
The buggy version above has an error. Can you:
1. Identify what's wrong?
2. Explain why it fails?
3. Fix it correctly?
"""

# Exercise Set B: Extension (Success target: 50-60%)
md"""
### Exercise Set B: Extension (≈ [X] minutes)
**Goal:** Apply concept in novel contexts
**Success Target:** 50-60%
"""

# Contextual variations
function exercise2_solution(data; constraint=nothing)
    # TODO: Handle the optional constraint
    # This tests transfer to new conditions

    # TODO: Implement main algorithm
    # Consider: What changes with the constraint?

    missing  # Replace with implementation
end

# Multiple solution paths encouraged
md"""
### 💭 Strategy Exploration
Solve this problem two different ways:
1. Using approach from Section 1
2. Using an alternative method
Compare: Which is more efficient? When would each be preferred?
"""

# Exercise Set C: Stretch (Success target: 30-40%)
md"""
### Exercise Set C: Stretch Zone (≈ [X] minutes)
**Goal:** Push boundaries, embrace productive struggle
**Success Target:** 30-40% (errors are learning!)
**Note:** These are meant to be hard. Struggle is the point.
"""

function exercise3_integration(args...)
    # Combines today's concept with previous topics
    # Minimal scaffolding - you're ready!
    missing
end

# Transfer task
md"""
### 🚀 Transfer Challenge
Apply today's concept to a completely different domain:
- If we learned it for vectors, try matrices
- If we learned it for classification, try regression
- If we learned it for softmax, design a new normalizer
"""

# Spaced repetition tracker
md"""
### 📅 Spaced Review Schedule
Mark today's date. Review this material:
- Tomorrow (1 day)
- [DATE + 3 days]
- [DATE + 1 week]
- [DATE + 2 weeks]
- [DATE + 1 month]

Track your success rate at each review!
"""
```

#### 7. Assessment Components

```julia
md"""
## 🎯 Knowledge Check

### Hinge-Point Question
**Question:** Why do we divide attention scores by √d_k?

A) To make weights sum to 1
B) To normalize gradient flow and prevent saturation
C) To reduce computational cost
D) To enable multi-head attention

<details>
<summary>Answer & Explanation</summary>

**Correct: B**

If q and k have i.i.d. components with zero mean and unit variance:
- Var(⟨q,k⟩) = d_k
- Without scaling, dot products grow as O(√d_k)
- This pushes softmax into saturation regions
- Scaling by √d_k keeps logits O(1) regardless of dimension
</details>

### Quick Self-Assessment
Rate your understanding (1-5):
- [ ] I can explain why we use exponentials in softmax
- [ ] I can implement numerical stability tricks
- [ ] I understand the connection to KL divergence
- [ ] I can derive the gradient of softmax
"""
```

#### 8. Mini Quiz & Comprehension

```julia
md"""
## 📝 Mini Quiz (5 minutes)

1. **Conceptual:** What algebraic structure does standard attention use?
2. **Application:** Given scores [100, 101, 99], compute softmax (show work)
3. **Derivation:** Prove that softmax is invariant to constant shifts
"""

# Quiz solutions (hidden or in accordion)
quiz_solutions = md"""
### Solutions:
1. Real semiring (ℝ, +, ×) with exponential normalizer
2. First shift: [0, 1, -1], then exp: [1, e, 1/e], normalize: [1/(1+e+1/e), ...]
3. [Proof provided earlier in theory box]
"""
```

#### 9. Synthesis & Reflection

```julia
md"""
## 🔄 Synthesis & Metacognitive Reflection

### Performance Calibration
Rate your understanding and track your accuracy:
"""

# Self-assessment with immediate feedback
performance_check = md"""
### 📊 Quick Self-Assessment
1. **Conceptual Understanding** (1-10): ___
2. **Implementation Confidence** (1-10): ___
3. **Transfer Readiness** (1-10): ___

Now test yourself (no notes!):
- Can you write [key formula] from memory? ✓/✗
- Can you explain why [technique] works? ✓/✗
- Can you identify when NOT to use [method]? ✓/✗

**Actual vs Perceived:** Did your confidence match your performance?
"""

md"""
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
- "The hardest part was [specific challenge] because..."
- "I had an 'aha!' moment when..."
- "If I taught this, I would emphasize..."

### Today's Key Takeaways:
1. **Algebraic Foundation:** [Main insight about algebraic structure]
2. **Numerical Practice:** [Key implementation learning]
3. **Theoretical Connection:** [How this relates to broader framework]
4. **Meta-Learning:** [What you learned about how you learn]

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
- A different domain (e.g., NLP to vision)?
- A harder constraint (e.g., limited memory)?

### 🚀 Preview & Preparation for Day [NEXT_DAY]:
Tomorrow builds on today by extending [concept] to [next topic].

**Pre-thinking questions:**
1. How might [today's concept] generalize?
2. What edge cases might emerge at larger scale?
3. What would break if we changed [key assumption]?
"""
```

#### 10. Solutions Section

```julia
md"""
## 📚 Solutions

<details>
<summary>Exercise 1 Solution</summary>
"""

# Complete solution for exercise 1
function exercise1_complete(input)
    step1 = process_input(input)
    step2 = apply_softmax(step1)  # This was the TODO
    return finalize(step2)
end

md"""
</details>

[Continue for all exercises...]
"""
```

### Scaffolding Levels by Week (Following Fade Principle):

**Week 1 (Days 1-7): Heavy Scaffolding - "Watch & Help"**
- Think-aloud modeling of expert cognition
- Complete problem-solving templates
- Detailed TODOs with specific hints
- Bridging analogies for every concept
- Complete test suites provided
- 70% code provided in exercises
- All cognitive load managed
- Success rate target: 70-80%

**Week 2 (Days 8-14): Moderate Scaffolding - "Prompt & Check"**
- Partial templates with key decision points
- TODOs with strategic hints only
- Socratic questions replace some direct instruction
- Students complete test suites
- 40% code provided in exercises
- Some cognitive load transferred to learner
- Success rate target: 65-75%

**Week 3 (Days 15-21): Minimal Scaffolding - "Apply & Transfer"**
- Problem statement and goals only
- No templates, learners create own structure
- Students write own tests
- Open-ended implementation choices
- 10% code provided (signatures only)
- Full cognitive load on learner
- Success rate target: 60-70%

### Time Allocation Guidelines:

Standard 3-hour session:
- Setup & Reading: 20-30 min
- Section 1 (concept + practice): 35-40 min
- Section 2 (concept + practice): 35-40 min
- Section 3 (implementation): 40-45 min
- Exercises: 30-40 min
- Assessment & Reflection: 15-20 min
- Buffer time: 10 min

### Quality Checklist:

Before finalizing, ensure:
- [ ] All code cells run without errors
- [ ] Tests pass with correct solutions
- [ ] Time estimates are realistic
- [ ] Sources are properly cited with [N] format
- [ ] Mathematical notation is correct LaTeX
- [ ] Scaffolding matches the week level
- [ ] Key misconceptions are addressed
- [ ] Connection to algebraic framework is clear

### Delivery Instructions:

1. Generate complete notebook as single .jl file
2. Save as: `day-[NN]-[topic-slug].jl`
3. Ensure Pluto can open and run it cleanly
4. Include all necessary package versions
5. Test in fresh Julia environment

---

## How to Use This Template:

1. **Fill in all bracketed fields** with specific values for the day
2. **Paste the relevant curriculum section** for context
3. **Run with AI that has web access** to fetch and integrate sources
4. **Save the output** as a .jl file in the docs/ directory
5. **Test in Pluto** before distribution to students

This prompt will generate a complete, pedagogically-sound Pluto notebook that follows the curriculum's algebraic approach to understanding transformers.