# 🤖 AI-Generated Algebraic Foundations for LLMs Course

## An Interactive, AI-Powered Learning Experience

This repository contains an **AI-generated course** exploring the mathematical foundations of Large Language Models through an algebraic lens. Using advanced pedagogical AI tutoring, students learn how semirings, modules, and bilinear forms underlie modern transformer architectures.

## 🎓 About This Course

This course takes a unique "bottom-up" approach to understanding LLMs by building from fundamental algebraic structures. Rather than starting with neural networks, we begin with the mathematical abstractions that make attention mechanisms possible. The entire curriculum is generated and maintained by AI, showcasing the potential of AI-assisted education.

### What Makes This Course Special

- **AI-Generated Content**: All course materials are created and refined by Claude, demonstrating AI's capability to teach complex mathematical concepts
- **Interactive Learning**: Combines Pluto notebooks with real-time AI tutoring for a dynamic learning experience
- **Rigorous Yet Accessible**: Bridges abstract algebra and practical ML implementation
- **Adaptive Support**: AI tutor adjusts to your learning pace and prior knowledge

### How Course Content is Generated

Each day's course material is synthesized through an AI-driven process:

1. **Curriculum Review**: The AI analyzes the overall curriculum document to understand the day's learning objectives and how it fits into the broader narrative
2. **Research & Synthesis**: The AI performs targeted searches for relevant mathematical concepts, research papers, and implementation details
3. **Content Creation**: Using the gathered information, the AI synthesizes comprehensive Pluto notebooks with explanations, code examples, and exercises
4. **Error Correction**: The AI reviews and cleans up any errors, ensuring mathematical accuracy and code correctness

This iterative synthesis process allows the course to maintain consistency while adapting to pedagogical best practices and incorporating cutting-edge research.

## 📚 Curriculum Overview: 21-Day Journey

### Core Insight: The Algebra-Geometry-Statistics Triad
The curriculum reveals that **every choice of algebraic structure for attention corresponds to a geometric interpretation and statistical principle**. Different semirings yield different normalizers (softmax, sparsemax, entmax, argmax) with distinct computational and interpretability properties.

### Week 1: Algebraic Foundations & Baseline Implementation
- **Day 1**: Semiring Algebra & Module Theory - The minimal algebraic structure for attention
- **Day 2**: Attention as Algebraic Operation - Scaled dot-product attention with numerical stability
- **Day 3**: Transformer Block Assembly - Multi-head attention, LayerNorm, positional encodings
- **Day 4**: Automatic Differentiation & Backpropagation - Custom gradient rules in Julia
- **Day 5**: Training Loop & Optimization - SGD, Adam, loss functions, instrumentation
- **Day 6**: Information Theory Deep Dive - Prove softmax as maximum entropy solution
- **Day 7**: Week 1 Milestone - Working baseline transformer

### Week 2: Geometric Variants & Alternative Normalizations
- **Day 8**: Sparsemax - Euclidean projection onto simplex for sparse attention
- **Day 9**: α-Entmax Family - Tsallis entropy and continuous sparsity control
- **Day 10**: Training with Sparse Attention - Head specialization and entropy diagnostics
- **Day 11**: Log-Domain Algebra - Numerical stability with log semiring
- **Day 12**: Metric & Learned Attention - Mahalanobis distance and kernelized attention
- **Day 13**: Unifying Theory - Bregman Framework - All normalizers from divergences
- **Day 14**: Week 2 Milestone - Comparative analysis of geometric variants

### Week 3: Combinatorial Variants & Advanced Topics
- **Day 15**: Tropical & Max-Plus Algebra - Hard selection as limit case
- **Day 16**: Hard Attention & Top-k Selection - Discrete attention patterns
- **Day 17**: Training with Surrogate Gradients - Straight-through estimator, Gumbel-softmax
- **Day 18**: Comparative Analysis - Systematic comparison across all variants
- **Day 19**: Production Deployment - MLX on Apple Silicon, memory optimization
- **Day 20**: Integration & Advanced Topics - Choose: complex-valued, hyperbolic, or continuous attention
- **Day 21**: Final Capstone - "Algebraic Switches in Transformers: From Gibbs to Viterbi"

## 🚀 How to Use This Course

### Learning Environment Setup

1. **Install Dependencies** using devenv.sh:
   ```bash
   devenv shell
   ```
   This provides Julia, Pluto, and all required packages.

2. **Start the Pluto Notebook**:
   ```bash
   ./start-pluto.sh
   ```
   Navigate to the day's notebook (e.g., `day-01-semiring-algebra.jl`)

3. **Open Claude Code with the AI Tutor**:

   In a separate window, have Claude Code ready with the specialized tutor workflow from [Praxis](https://github.com/bkase/praxis/tree/main/workflows/tutor). Use the `/tutor` command to activate the AI tutor.

### How to Study Effectively

#### 📖 Interactive Learning Approach

1. **Read & Execute**: Work through each Pluto notebook cell-by-cell
   - Read the explanations carefully
   - Run the code examples
   - Complete the exercises

2. **Ask Questions**: Keep Claude Code open alongside your notebook
   - Use `/tutor` to get Socratic guidance when stuck
   - Ask for clarification on concepts
   - Request additional examples or explanations

3. **Modify & Explore**: The AI can adapt the course to your needs
   - Ask Claude to add more detail to specific sections
   - Request additional exercises at your level
   - Have Claude modify the notebook to explore tangential topics

#### 🎯 Learning Modes

The AI tutor supports multiple pedagogical approaches:

- **`/tutor start`**: Begin a full tutoring session with diagnostic assessment
- **`/tutor review`**: Spaced repetition of previous concepts
- **`/tutor practice`**: Generate additional practice problems
- **`/tutor project`**: Work on larger implementation projects
- **`/tutor assess`**: Test your understanding with diagnostics
- **`/tutor reflect`**: Metacognitive coaching to improve learning strategies

### Example Learning Session

```julia
# In Pluto Notebook
# You're working through the semiring implementation...

# In Claude Code
User: /tutor
Claude: I see you're working on semiring axioms. What's your understanding
        of why commutativity matters for the addition operation?

User: I think it means order doesn't matter when adding?

Claude: Exactly! Now, can you think of a real-world semiring where this
        property is crucial for correctness? Consider the tropical semiring...
```

## 🛠️ Technical Stack

- **Pluto.jl**: Interactive notebooks with live code execution
- **Julia**: High-performance language ideal for mathematical computation
- **Claude Code + Tutor Workflow**: AI-powered tutoring and course modification
- **devenv.sh**: Reproducible development environment

## 📝 Prerequisites

- Basic programming experience (any language)
- High school algebra
- Curiosity about how LLMs work under the hood
- No prior machine learning experience required!

## 🤝 Contributing

This is an experiment in AI-generated education. Contributions can include:
- Reporting confusing sections that need better explanation
- Suggesting new topics or connections
- Sharing your learning experience

## 📄 License

This course content is AI-generated and provided for educational purposes.

## 🙏 Acknowledgments

- Built using Claude's advanced tutoring capabilities
- Powered by the [Praxis tutor workflow](https://github.com/bkase/praxis/tree/main/workflows/tutor)
- Inspired by the algebraic approach to NLP from Goodman (1999) and recent categorical perspectives on transformers

---

*Remember: The AI tutor is designed to guide, not just give answers. Embrace productive struggle—it's where real learning happens!*