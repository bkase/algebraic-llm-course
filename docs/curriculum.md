# The Algebraic Transformer Curriculum: A Comprehensive 21-Day Learning Path

## Executive Summary

This curriculum presents a revolutionary approach to understanding transformers through the lens of abstract algebra and mathematical foundations. By treating attention mechanisms as algebraic structures operating in different mathematical spaces, learners develop deep, transferable understanding that extends beyond implementation details to fundamental principles. The program synthesizes cutting-edge research (98 curated sources), transparent Julia implementations, and evidence-based pedagogical patterns to create an unparalleled learning experience.

## Core Philosophy: The Algebra-Geometry-Statistics Triad

The central insight driving this curriculum is that **every choice of algebraic structure for attention corresponds to a geometric interpretation and statistical principle**. Remarkably, **ReLU networks are literally tropical rational functions** operating in the max-plus semiring, with decision boundaries corresponding exactly to tropical hypersurfaces:

### The Fundamental Triad

| Algebraic Structure | Geometric Interpretation | Statistical Principle | Resulting Normalizer |
|-------------------|-------------------------|---------------------|---------------------|
| Real Semiring | Negative Entropy (KL Divergence) | Maximum Entropy | Softmax |
| Real Semiring | Squared Euclidean Distance | Closest Point Projection | Sparsemax |
| Real Semiring | Tsallis α-Potential | α-Entropy Maximization | Entmax-α |
| Log Semiring | Implicitly Negative Entropy | Log-Domain Probabilities | Log-Softmax |
| Tropical Semiring | Limit of KL as T→∞ | Hard Selection/Winner-Take-All | Argmax |

This framework transforms the study of attention from memorizing formulas to understanding the deep mathematical principles that govern neural network behavior.

### The Algebraic API Structure

At its core, attention decomposes into five algebraic components:

1. **Scalars (S):** Equipped with operations forming a semiring (e.g., (ℝ, +, ×))
2. **Vectors (V):** Form a (semi)module over the scalar semiring S
3. **Bilinear Form (B):** A map V × V → S providing similarity scoring
4. **Normalizer (N):** A map V → V converting scores to weights (probability simplex)
5. **Aggregator (A):** Computes weighted sum of value vectors using normalized weights

This minimal algebraic foundation enables systematic exploration of attention variants.

## Prerequisites & Target Audience

**Essential Prerequisites:**
- Linear algebra (vector spaces, matrix operations, eigenvalues)
- Single-variable calculus (derivatives, chain rule, optimization)
- Programming experience (preferably Julia, but Python/MATLAB acceptable)
- Basic probability theory (distributions, expectations, entropy)

**Target Audience:**
- Graduate students in mathematics/CS seeking deep understanding of transformers
- Researchers exploring novel attention mechanisms
- Engineers wanting to understand not just "how" but "why" transformers work
- Educators developing transformer courses with mathematical rigor

## The 21-Day Learning Journey

### Week 1: Algebraic Foundations & Baseline Implementation

#### Day 1: Semiring Algebra & Module Theory
**Core Concepts:** Semiring axioms, modules over semirings, bilinear forms
**Implementation:** Create algebraic traits in Julia (⊕, ⊗, zero, one)
**Key Resource:** Goodman (1999) on semirings in NLP algorithms
**Practice:** Prove semiring laws, implement QuickCheck-style property tests
**Assessment:** Hinge-point question on semiring vs ring distinctions

#### Day 2: Attention as Algebraic Operation
**Core Concepts:** Scaled dot-product attention, numerical stability, log-sum-exp trick
**Implementation:** Build generic attention(Q,K,V) using algebraic API
**Key Resources:**
- Vaswani et al. (2017) "Attention Is All You Need"
- Blanchard et al. (2021) on numerical stability
**Practice:** Manual softmax calculation, stability analysis
**Theory Box:** Derive softmax from KL-projection onto simplex
**Variance Box: Why divide by √d_k?** If q and k have i.i.d. zero-mean, unit-variance components, then Var(⟨q,k⟩) = d_k. Scaling by √d_k keeps logits O(1), prevents softmax saturation at large d_k, and stabilizes gradients.

#### Day 3: Transformer Block Assembly
**Core Concepts:** Multi-head attention, residual connections, layer normalization, positional encodings, initialization, activations
**Implementation:** Complete transformer block using algebraic components; add positional encodings (sinusoidal or RoPE); choose GELU/ReLU activations; use Xavier/He initialization for MLP layers
**Key Resources:**
- Ba et al. (2016) on LayerNorm
- Su et al. (2021) on RoPE and sinusoidal position encodings
- Hendrycks & Gimpel (2016) GELU; He et al. (2015) initialization
- TransformersLite.jl tutorial by Lior Sinai
**Practice:** Dimension tracking exercises, forward pass verification; compare sinusoidal vs RoPE on a toy task
**Milestone Check:** Working single-layer transformer with positional encodings

#### Day 4: Automatic Differentiation & Backpropagation
**Core Concepts:** Reverse-mode AD, custom gradient rules, chain rule
**Implementation:** Hand-derive attention gradients, verify with Zygote.jl; implement custom rrules (ChainRulesCore) for `logsumexp` and, later, surrogate gradients for `argmax`/top-k
**Key Resources:**
- Zygote.jl documentation
- Karpathy's micrograd for conceptual understanding
**Practice:** Gradient checking with finite differences
**Assessment:** Two-tier question on reverse vs forward-mode AD

#### Day 5: Training Loop & Optimization
**Core Concepts:** SGD, Adam optimizer, loss functions, overfitting, instrumentation
**Implementation:** Complete training pipeline with logging and safeguards: track loss, gradient norms, parameter norms; enable anomaly/NaN detection; optional gradient clipping; log attention entropy and support size when using sparse normalizers
**Key Resources:**
- Kingma & Ba (2015) on Adam
- Princeton COS324 notes on optimization
**Practice:** Learning rate exploration, convergence analysis; instrument training with simple plots (loss, grad norms)
**Deliverable:** Overfit toy dataset, save baseline checkpoint

#### Day 6: Information Theory Deep Dive
**Core Concepts:** Cross-entropy, KL divergence, maximum entropy principle
**Theory Focus:** Prove softmax as maximum entropy solution
**Key Resources:**
- Cover & Thomas information theory
- Fenchel-Young loss framework papers
**Practice:** Derive entropy gradients, information bottleneck analysis
**Output:** Theory notebook: "The Information Geometry of Attention"

#### Day 7: Week 1 Milestone & Synthesis
**Deliverable:** "Algebraic Transformer Baseline" report
**Components:**
- Working implementation with tests
- Training curves and convergence analysis
- Theoretical derivations notebook
- Reflection on algebraic approach benefits

### Week 2: Geometric Variants & Alternative Normalizations

#### Day 8: Sparsemax - Euclidean Geometry
**Core Concepts:** L2 projection onto simplex, sparse attention patterns
**Implementation:** Sparsemax forward and backward passes
**Key Resource:** Martins & Astudillo (2016)
**Practice:** Threshold computation, sparsity analysis
**Visualization:** Softmax vs sparsemax comparison plots

#### Day 9: α-Entmax Family
**Core Concepts:** Tsallis entropy, continuous sparsity control
**Implementation:** Entmax-1.5 using bisection/root-finding
**Key Resource:** Peters et al. (2019) "Sparse Sequence-to-Sequence Models"
**Practice:** α parameter exploration, entropy measurements
**Theory Box:** Bregman divergences and projection families

#### Day 10: Training with Sparse Attention
**Core Concepts:** Head specialization, entropy diagnostics
**Implementation:** Train models with different normalizers
**Metrics:** Support size, attention entropy per head
**Analysis:** Performance vs interpretability tradeoffs
**Output:** Comparative training report

#### Day 11: Log-Domain Algebra
**Core Concepts:** Log semiring, numerical headroom, stability
**Implementation:** Log-space attention with logsumexp
**Key Resources:**
- Gundersen (2020) on log-sum-exp
- LASER attention (2024) for gradient stability
**Practice:** Overflow prevention exercises
**Experiment:** Force extreme scales, compare stability

#### Day 12: Metric & Learned Attention
**Core Concepts:** Mahalanobis distance, learned metrics, kernelized attention
**Implementation:** Diagonal/low-rank metric learning
**Key Resources:**
- Podolskiy et al. (2021) on Mahalanobis transformers
- Performer paper for kernel features
**Practice:** Metric parameter analysis
**Optional:** Random Fourier features implementation

#### Day 13: Unifying Theory - Bregman Framework
**Core Concepts:** Bregman divergences, mirror descent, convex analysis
**Theory Focus:** Unified view of all normalizers
**Implementation:** Generic Bregman projection framework
**Output:** "Attention is Geometry" theoretical synthesis
**Practice:** Derive new normalizers from divergences

#### Day 14: Week 2 Milestone
**Deliverable:** "Geometric Attention Variants" comprehensive report
**Components:**
- Sparsity analysis across normalizers
- Numerical stability comparisons
- Head specialization patterns
- Theoretical unification via Bregman divergences

### Week 3: Combinatorial Variants & Advanced Topics

#### Day 15: Tropical & Max-Plus Algebra
**Core Concepts:** Tropical semiring, Viterbi-like paths, polytopes
**Implementation:** TropicalScalar type with (ℝ ∪ {-∞}, max, +)
**Key Resource:** Hashemi et al. (2025) "Tropical Attention"
**Theory:** Connection to dynamic programming, tropical geometry
**Practice:** Tropical arithmetic exercises

#### Day 16: Hard Attention & Top-k Selection
**Core Concepts:** k-best semiring, discrete selection, differentiable top-k
**Implementation:** Top-k attention forward pass
**Key Resources:**
- Xie et al. (2020) on differentiable top-k
- Goodman (1999) on k-best semirings
**Practice:** Selection stability analysis
**Output:** Interpretability analysis of hard selections

#### Day 17: Training with Surrogate Gradients
**Core Concepts:** Straight-through estimator, Gumbel-softmax, policy gradients
**Implementation:** STE for hard attention training
**Key Resources:**
- Bengio et al. (2013) on STE
- Neftci et al. (2019) on surrogate gradients
**Practice:** Gradient flow analysis
**Debugging:** Common training failures and solutions

#### Day 18: Comparative Analysis
**Focus:** Systematic comparison of all attention variants
**Metrics:**
- Support size distributions
- Training dynamics
- Interpretability scores
- Computational efficiency
**Visualization:** Comprehensive attention heatmaps
**Analysis:** Trade-offs matrix construction

#### Day 19: Production Deployment
**Core Concepts:** Model optimization, quantization, hardware acceleration
**Implementation:**
- MLX deployment on Apple Silicon (optionally via `PythonCall.jl` or direct MLX arrays)
- FlashAttention concepts
- Memory-efficient implementations
**Benchmarking:** Latency and throughput analysis
**Practice:** Profile and optimize bottlenecks

#### Day 20: Integration & Advanced Topics
**Options for Deep Dive:**
- Complex-valued attention
- Hyperbolic geometry attention
- Continuous attention mechanisms
- Attention with external memory
**Implementation:** Choose one advanced topic
**Theory:** Mathematical foundations of chosen topic
**Practice:** Prototype implementation

#### Day 21: Final Milestone & Capstone
**Deliverable:** "Algebraic Switches in Transformers: From Gibbs to Viterbi"
**Components:**
- Complete experimental results
- Theoretical synthesis document
- Production-ready code repository
- Future research directions
**Presentation:** 15-minute conference-style talk
**Reflection:** Learning journey documentation

## Implementation Framework: Julia + Pluto Notebooks

### Why Julia?

1. **Mathematical Transparency:** Code reads like mathematical notation
2. **Multiple Dispatch:** Natural for algebraic structures, enabling generic programming
3. **Source-to-Source AD:** Zygote.jl makes gradient computations visible as first-class mathematical objects
4. **Performance:** Comparable to C++ without sacrificing clarity
5. **Interactive Notebooks:** Pluto provides reactive, reproducible environments

### Julia Ecosystem Highlights

- **Lux.jl:** Explicit parameter separation (structure, parameters, states as distinct entities)
- **ChainRules.jl:** Custom gradient definitions with explicit chain rule implementation
- **ForwardDiff.jl:** Forward-mode AD using dual numbers (struct Dual{T,V,N})
- **Flux.jl:** "Executable math" philosophy - models written as mathematical notation
- **TransformersLite.jl:** Achieves 87.4% accuracy on Amazon Reviews with just 251K parameters

### Notebook Structure (Emergent Tutor Loop)

Each daily notebook follows the pedagogical pattern:

```julia
# 1. PROBE - Present challenge with scaffolding
"""
TODO: Implement stable_softmax using log-sum-exp trick
HINT: Use maximum(scores) to shift values before exponentiating
STARTER CODE:
function stable_softmax(z::AbstractVector)
    m = maximum(z)
    exp_z = # TODO: compute exp.(z .- m)
    # TODO: normalize to sum to 1
    return # your result
end
"""

# 2. DIAGNOSE - Immediate testing with edge cases
@testset "Softmax Properties" begin
    z = [1.0, 2.0, 3.0]
    p = stable_softmax(z)
    @test sum(p) ≈ 1.0
    @test all(p .> 0)
    # Test numerical stability
    z_large = [1000.0, 1001.0, 1002.0]  # Would overflow naive implementation
    p_large = stable_softmax(z_large)
    @test sum(p_large) ≈ 1.0
    @test !any(isnan, p_large)
end

# 3. INTERVENE - Theory boxes for misconceptions
md"""
### Theory: Why subtract maximum?
Softmax invariance: softmax(x + c) = softmax(x) for any scalar c
Proof: exp(x + c) = exp(c)·exp(x), which cancels in ratio
This prevents overflow: exp(1000) = Inf, but exp(1000-1000) = 1
"""

# 4. FADE - Progressive difficulty increase
# Day 1-3: Detailed TODO with hints
# Day 4-7: TODO with partial code
# Day 8-14: TODO with just function signature
# Day 15-21: "Implement the normalizer of your choice"
```

### Suggested Notebook Catalog (Pluto)

- `01_algebra_api.jl` — Semiring scalars, modules, bilinear forms
- `02_attention_core.jl` — Stable softmax and generic attention(Q,K,V)
- `03_transformer_block.jl` — MHA, residuals, LayerNorm, positional encodings (sinusoidal vs RoPE)
- `04_autodiff_gradcheck.jl` — Hand-derived grads vs Zygote; custom rrules
- `05_training_baseline.jl` — Training loop, instrumentation, overfit toy corpus
- `08_sparsemax_entmax.jl` — Sparsemax and α-entmax implementations + diagnostics
- `11_logdomain_attention.jl` — Log-semiring attention with logsumexp
- `15_tropical_attention.jl` — Max-plus (tropical) forward pass
- `16_topk_hard_attention.jl` — Top-k/argmax attention forward pass
- `17_surrogate_training.jl` — STE/Gumbel-softmax training experiments
- `19_mlx_inference.jl` — Apple MLX port and simple benchmarks

## Assessment Strategy: Evidence-Based Evaluation

### Three-Tier Assessment System

#### 1. Hinge-Point Questions (Daily)
Quick diagnostics at critical learning junctures:

**Example (Day 2):**
"Why do we scale attention scores by √d_k?"
- A) To normalize gradient flow [Correct]
- B) To make weights sum to 1 [Distractor: confuses with softmax]
- C) To reduce computational cost [Distractor: unrelated]
- D) To enable multi-head attention [Distractor: mixing concepts]

#### 2. Two-Tier Questions (Weekly)
Probe both answer and reasoning:

**Tier 1:** "Can sparsemax output exact zeros?"
**Tier 2:** "Explain why based on the optimization problem it solves"

#### 3. Concept Inventory (Final)
Comprehensive assessment covering all learning objectives

### Mastery Grid Tracking

| Concept | Day 1-7 | Day 8-14 | Day 15-21 |
|---------|---------|----------|-----------|
| Semiring Laws | Introduce | Apply | Master |
| Bilinear Forms | Introduce | Apply | Master |
| Numerical Stability | Introduce | Reinforce | Master |
| Zygote Gradients | Introduce | Apply | Master |
| Adam Optimizer | Introduce | Apply | Apply |
| Cross-Entropy Loss | Introduce | Reinforce | Master |
| Log-Sum-Exp Trick | Introduce | Master | Master |
| Bregman Projections | - | Introduce | Apply |
| Sparsemax Algorithm | - | Introduce | Master |
| Log Semiring | - | Introduce | Apply |
| Tropical Semiring | - | - | Introduce |
| Straight-Through Gradients | - | - | Introduce |

Learners self-rate each concept as: N (Novice), C (Competent), or M (Master)

## Practice Design: Desirable Difficulties

### Daily Practice Structure (45 minutes)

1. **Warm-up Retrieval (5-10 min)**
   - Recall formulas without notes
   - Explain concepts in own words (Feynman technique)
   - Example: "Write sparsemax projection formula from memory"
   - No resources allowed initially, then self-check

2. **Focused Practice (20-25 min)**
   - Implement new concepts with TODO scaffolding
   - Debug provided buggy code snippets
   - Prove theoretical properties
   - Mini-debugging exercises (e.g., "Find why this softmax implementation fails on large inputs")
   - Example: "Prove that tropical attention preserves max-plus linearity"
   - Target success rate: ~70% (optimal difficulty level)

3. **Cumulative Review (5-10 min)**
   - Mix topics from different days (interleaving)
   - Compare/contrast concepts
   - Example: "How do log-domain and sparsemax address different problems?"
- Weekly spiraling problems integrating multiple concepts

### Spaced Repetition Formula

- Day N content reviewed on: N+1, N+3, N+7, N+14
- Leverages forgetting curve for durable learning
- Post-course retention checks at 1 week, 1 month, 3 months
- Email reminders with brief concept quizzes

## Datasets & Benchmarks

- **Toy sequence tasks (Week 1):** copy/reverse, bigram language model, addition of small integers.
- **Character LM (Weeks 2–3):** tiny Shakespeare or small code/text corpus for quick iteration.
- **Synthetic sparsity probes:** inputs where only a subset of keys are relevant to test sparsemax/entmax support sizes.
- **Length extrapolation (Advanced):** synthetic algorithmic tasks comparing softmax vs tropical/top-k behaviors.

Keep loaders deterministic with fixed seeds and tiny vocabularies to emphasize concepts over scale.

## Capstone Project: Research-Quality Investigation

### Driving Question
"How do different algebraic structures in transformer attention affect model behavior, interpretability, and performance?"

### Project Components

1. **Hypothesis Formation**
   - Predict effects of each algebraic variant
   - Design controlled experiments
   - Specify success metrics

2. **Implementation & Experimentation**
   - Systematic ablation studies
   - Careful hyperparameter control
   - Comprehensive logging

3. **Analysis & Interpretation**
   - Statistical significance testing
   - Visualization of attention patterns
   - Performance-interpretability tradeoffs

4. **Scientific Communication**
   - Conference-style paper writing
   - Reproducible research practices
   - Public code repository

### Research-Iteration Loop

Each variant follows a systematic research cycle:

1. **Hypothesize:** Form clear predictions (e.g., "Sparsemax will yield interpretable attention patterns")
2. **Implement:** Code new components integrated with algebraic framework
3. **Observe:** Run experiments, collect metrics (loss, entropy, support size)
4. **Analyze & Document:** Compare to baseline, note unexpected behaviors
5. **Iterate:** Adjust hyperparameters, retry failed experiments

### Milestone Success Criteria

**Milestone 1 (Day 7):**
- Smoothly decreasing training loss curve over 100+ epochs
- Successful overfitting on toy dataset
- All algebraic trait tests passing

**Milestone 2 (Day 14):**
- Visible sparsity in attention heatmaps (sparsemax vs softmax)
- Entropy measurements showing head specialization
- Numerical stability demonstrated at extreme scales

**Milestone 3 (Day 21):**
- Hard attention forward pass functional
- Inference benchmark on Apple Silicon (tokens/second comparison)
- Conference-quality final report with all experiments
- 5-10 minute presentation summarizing findings
- Answer questions like "Which attention mechanism would you choose for a real project and why?"

### Success Categories

- **Technical Success:** All variants implemented without runtime errors
- **Analytical Success:** Can explain observed differences using theory
- **Communication Success:** Clear, well-cited scientific writing
- **Understanding:** Can predict effects of novel algebraic structures

### Risk Mitigation Strategies

- **Implementation Risk:** If hard attention fails to train, demonstrate forward pass only
- **Time Risk:** Optional content (Day 12 metric attention) can be skipped
- **Overwhelm Risk:** Progressive scaffolding builds confidence gradually
- **Assessment Risk:** Early mastery tracking catches knowledge gaps

## Resource Collection: 98 Curated Sources

### Foundational Papers (Must Read)

1. **Vaswani et al. (2017)** - "Attention Is All You Need" [Architecture]
2. **Martins & Astudillo (2016)** - "From Softmax to Sparsemax" [Sparse attention]
3. **Peters et al. (2019)** - "Sparse Sequence-to-Sequence Models" [α-entmax]
4. **Ba et al. (2016)** - "Layer Normalization" [Stability]
5. **Hashemi et al. (2025)** - "Tropical Attention" [Combinatorial attention]

### Mathematical Foundations

6. **Goodman (1999)** - "Semiring Parsing" [Algebraic framework]
7. **Blondel, Martins, Niculae (2019)** - "Learning with Fenchel-Young Losses" [Optimization theory]
8. **Zhang et al. (2018)** - "Tropical Geometry of Deep Neural Networks" [Tropical analysis]
9. **Blanchard, Higham, Higham (2021)** - "Accurately computing log-sum-exp" [Numerical analysis]
10. **Cover & Thomas (1991)** - "Elements of Information Theory" [Information geometry]

### Implementation Resources

11. **TransformersLite.jl** by Lior Sinai - Complete Julia implementation with derivations (12,000+ word tutorial)
12. **Zygote.jl** - Julia automatic differentiation
13. **Pluto.jl** - Reactive notebook environment
14. **MLX Framework** - Apple Silicon acceleration
15. **FlashAttention** - Memory-efficient attention (O(N²) to O(N) memory)
16. **tinygrad** by George Hotz - Positioned between PyTorch and micrograd (~25 core ops)

### Pedagogical Resources

17. **Karpathy's "Zero to Hero"** - Ground-up neural network education
18. **3Blue1Brown Neural Network Series** - Visual mathematical understanding
19. **Jay Alammar's "Illustrated Transformer"** - Visual explanations
20. **D2L.ai** - Comprehensive deep learning textbook
21. **Stanford CS25 "Transformers United"** - Cutting-edge research seminars

### Advanced Topics

22. **Choromanski et al. (2020)** - "Performers" [Kernel attention]
23. **Dao et al. (2022)** - "FlashAttention" [Efficient implementation]
24. **Katharopoulos et al. (2020)** - "Linear Attention" [O(N) complexity]
25. **Su et al. (2021)** - "RoFormer" [Rotary position embeddings]
26. **Xie et al. (2020)** - "Differentiable Top-k" [Discrete selection]

### Source Difficulty Mapping

Each resource is categorized by difficulty level:

- **Foundational:** Essential papers and tutorials for core concepts
- **Bridge:** Resources connecting theory to implementation
- **Advanced:** Cutting-edge research and mathematical depth

Example Day-to-Source Mapping:
- Day 1: Goodman (1999) [Foundational] - Semiring basics
- Day 2: Vieira blog [Bridge] - Practical numerical stability
- Day 8: Martins (2016) [Foundational] - Sparsemax theory
- Day 15: Hashemi (2025) [Advanced] - Tropical attention research

[Note: Full bibliography of 98 sources with difficulty mappings available in appendix]

### Day-to-Source Mapping (Primary Sources)

Below are primary sources for each day’s core objectives. When multiple are listed, prefer the first as the anchor reference and use the rest for depth or implementation details.

- Day 1 — Semirings, modules, bilinear forms
  - Goodman (1999), “Semiring Parsing,” Computational Linguistics.
  - Optional algebra background: provenance semirings (Green et al., PODS 2007) for broader semiring context.

- Day 2 — Scaled dot-product attention; stability (log-sum-exp)
  - Vaswani et al. (2017), “Attention Is All You Need.”
  - Blanchard, D. J. Higham, N. J. Higham (2021), “Accurately computing the log-sum-exp and softmax functions,” IMA J. Numerical Analysis.

- Day 3 — Transformer block; LayerNorm; positional encodings; activations/init
  - Ba, Kiros, Hinton (2016), “Layer Normalization.”
  - Su et al. (2021), “RoFormer: Rotary Position Embedding (RoPE).”
  - Hendrycks & Gimpel (2016), “GELU.”
  - He et al. (2015), “Delving Deep into Rectifiers” (He initialization); Glorot & Bengio (2010) (Xavier init).

- Day 4 — Reverse‑mode AD; custom rules (Julia)
  - Zygote.jl documentation (FluxML) — source‑to‑source AD in Julia.
  - ChainRules/ChainRulesCore.jl docs — defining custom `rrule`s.

- Day 5 — Training loop; optimization
  - Kingma & Ba (2015), “Adam: A Method for Stochastic Optimization.”

- Day 6 — Information‑theoretic view; maximum entropy and softmax
  - Cover & Thomas (2006), Elements of Information Theory (2nd ed.).
  - Jaynes (1957), “Information Theory and Statistical Mechanics.”

- Day 7 — Milestone 1 (baseline report)
  - Vaswani et al. (2017) for architecture spec; reproduce baseline against this reference.

- Day 8 — Sparsemax (Euclidean projection onto simplex)
  - Martins & Astudillo (2016), “From Softmax to Sparsemax,” ICML.

- Day 9 — α‑entmax family; Bregman/Fenchel‑Young view
  - Peters, Niculae, Martins (2019), “Sparse Sequence‑to‑Sequence Models” (α‑entmax).
  - Blondel, Martins, Niculae (2020), “Learning with Fenchel‑Young Losses,” JMLR.

- Day 10 — Training with sparse normalizers; entropy diagnostics
  - Peters et al. (2019) for gradients and practical training of entmax.

- Day 11 — Log‑domain (log semiring) attention
  - Blanchard, Higham & Higham (2021), “Accurately computing the log‑sum‑exp and softmax functions,” IMA JNA.

- Day 12 — Metric / learned attention; kernelized attention
  - Katharopoulos et al. (2020), “Transformers are RNNs: Linear Attention” (kernel feature maps).
  - Choromanski et al. (2020), “Rethinking Attention with Performers” (FAVOR+ random features).
  - Optional: Podolskiy et al. (2021), “Revisiting Mahalanobis Distance for Transformer‑Based OOD Detection” (metric geometry with Transformers); Nielsen et al. (2024), “Elliptical Attention” (Mahalanobis‑style attention).

- Day 13 — Bregman unification of normalizers
  - Blondel, Martins, Niculae (2020), “Learning with Fenchel‑Young Losses,” JMLR.

- Day 14 — Milestone 2 (geometric comparisons)
  - Martins & Astudillo (2016); Peters et al. (2019); Blanchard/Higham (2021) for stability.

- Day 15 — Tropical / max‑plus algebra
  - Zhang, Naitzat, Lim (2018), “Tropical Geometry of Deep Neural Networks,” ICML.
  - Baccelli et al. (1992), “Synchronization and Linearity: An Algebra for Discrete Event Systems” (max‑plus algebra).
  - Goodman (1999) for k‑best/Viterbi semiring perspective.

- Day 16 — Hard attention; top‑k selection
  - Xie et al. (2020), “Differentiable Top‑k Operator with Optimal Transport.”
  - Goodman (1999), semiring parsing (k‑best semirings).

- Day 17 — Training with surrogate gradients
  - Bengio, Léonard, Courville (2013), “Estimating or Propagating Gradients Through Stochastic Neurons” (Straight‑Through Estimator variants).
  - Jang, Gu, Poole (2016), “Categorical Reparameterization with Gumbel‑Softmax.”

- Day 18 — Comparative analysis across attention variants
  - Peters et al. (2019) for sparsity metrics; Blondel et al. (2020) for generalized entropy margins.

- Day 19 — Production deployment; hardware‑aware attention
  - Dao et al. (2022), “FlashAttention: Fast and Memory‑Efficient Exact Attention with IO‑Awareness” (and FlashAttention‑2, 2023).
  - Apple MLX framework (official GitHub/docs) for Apple Silicon deployment.

- Day 20 — Integration & advanced topics (choose one)
  - Su et al. (2021) RoPE for positional strategies; Linear/Performer for kernel variants; hyperbolic/complex topics per selection.

- Day 21 — Capstone synthesis
  - Cite the primary sources relevant to the chosen variants above; follow reproducibility and reporting best practices.

## Evidence-Based Pedagogical Principles

### Incorporated Learning Science

1. **Desirable Difficulties (Bjork & Bjork)**
   - Spacing effect: Distributed practice over 21 days
   - Retrieval practice: Daily recall exercises
   - Interleaving: Mixed problem types
   - Generation: Produce solutions actively
   - Variation: Multiple contexts for concepts

2. **Worked Examples with Progressive Fading**
   - Day 1-7: Detailed scaffolding with complete solutions
   - Day 8-14: Partial solutions with key steps removed
   - Day 15-21: Open-ended challenges with minimal guidance
   - Self-explanation prompts: "Why is this step necessary?"

3. **Emergent Responding Training**
   - Teach A→B (notation→code) and A→C (notation→concepts)
   - Test emergence of B→C (code→concepts) understanding
   - Efficiency: 2 trained relations yield 6 total in equivalence class

4. **Active Learning Techniques (Freeman et al., 2014)**
   - Meta-analysis of 225 studies shows exam performance increases by 0.5 SD
   - **Failure rates drop 55%** compared to traditional lecturing
   - Think-pair-share for concepts
   - Live coding with predictions
   - Daily structure: 30min retrieval, 45min interactive concepts, 60min paired problem-solving, 45min independent practice, 30min wrap-up

5. **Metacognitive Reflection**
   - Daily "muddiest point" identification
   - Weekly synthesis writing
   - Feynman technique explanations
   - Learning strategy self-assessment

### Empirical Results from Research

- **Tropical Attention:** Achieves **1000× length extrapolation** on synthetic benchmarks
- **Linear Attention:** Reduces complexity from O(N²) to O(N) while maintaining performance
- **TransformersLite.jl:** 251K parameters achieve 87.4% accuracy on Amazon Reviews
- **MIT Computational Thinking:** Course with Grant Sanderson (3Blue1Brown) as co-instructor
- **Stanford CS25:** Features speakers from OpenAI, Anthropic, Google DeepMind, NVIDIA

## Success Metrics & Outcomes

### Learning Objectives Achievement

By course completion, learners will:

1. **Theoretical Mastery**
   - Prove attention properties from first principles
   - Derive new normalizers from Bregman divergences
   - Connect algebraic structures to geometric interpretations

2. **Implementation Skills**
   - Build transformers from scratch in Julia
   - Implement custom attention mechanisms
   - Debug numerical instabilities
   - Optimize for production deployment

3. **Research Capabilities**
   - Design controlled experiments
   - Analyze attention patterns quantitatively
   - Identify novel research directions
   - Communicate findings professionally

4. **Conceptual Understanding**
   - Explain why softmax uses exponentials
   - Predict effects of algebraic changes
   - Identify appropriate attention variants for tasks
   - Connect attention to broader mathematical frameworks

### Assessment Benchmarks

- Daily quiz accuracy: >80% by week 2
- Code implementation: All tests passing
- Theory derivations: Correct with clear reasoning
- Capstone project: Conference-quality output
- Peer review: Can critique others' implementations

## Extensions & Future Directions

### Advanced Topics for Further Study

1. **Geometric Deep Learning**
   - Attention on manifolds
   - Equivariant transformers
   - Hyperbolic attention mechanisms

2. **Probabilistic Perspectives**
   - Bayesian attention
   - Uncertainty quantification
   - Variational transformers

3. **Positional Strategies**
   - Sinusoidal vs RoPE embeddings
   - Learned absolute/relative position encodings

3. **Optimization Theory**
   - Convergence analysis
   - Landscape geometry
   - Implicit regularization

4. **Applications**
   - Protein structure prediction
   - Symbolic reasoning
   - Multimodal attention

### Research Project Ideas

1. Design new normalizers for specific domains
2. Analyze attention head specialization patterns
3. Develop hardware-optimized algebraic variants
4. Create visualization tools for attention geometry
5. Explore connections to optimal transport

### Additional Pitfalls & Readings

- Attention sinks and degenerate heads: add diagnostics for query/key normalization and minimum entropy thresholds; optional reading on emerging “attention sink” pathologies.

## Conclusion

This curriculum represents a paradigm shift in transformer education, moving from surface-level API usage to deep mathematical understanding. By grounding every concept in algebraic foundations and building up through geometric interpretations to statistical principles, learners develop intuition that transfers across architectures and domains.

The combination of rigorous mathematical theory, transparent Julia implementations, evidence-based pedagogy, and hands-on experimentation creates an unparalleled learning experience. Graduates of this program will not just use transformers—they will understand them at a fundamental level that enables innovation and research contributions.

## Appendices

### A. Complete Bibliography (98 Sources)
[Detailed list available in supplementary materials]

### B. Pluto Notebook Templates
[Repository link with all 21 notebooks]

### C. Assessment Question Bank
[Complete set of hinge-point and two-tier questions]

### D. Practice Problem Sets
[Daily exercises with solutions]

### E. Setup Instructions
[Julia environment configuration guide]

### F. Community & Support
[Discord server, office hours, peer learning groups]

---

*"The best way to understand transformers is not to memorize their architecture, but to understand the mathematical principles from which they emerge."*
