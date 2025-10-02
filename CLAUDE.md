# Agent Procedures: Pluto Notebook Hygiene

These notes summarize how we format Pluto `.jl` notebooks so they stay loadable by Pluto.

## Required File Skeleton
- The file must begin with the literal header line `### A Pluto.jl notebook ###` followed by a version line such as `# v1.10`.
- Leave a blank line after the version, then include any freeform comments or metadata you want Pluto to ignore.
- Include the implicit imports that Pluto writes (`using Markdown`, `using InteractiveUtils`) unless you have a strong reason to omit them.

## Cell Delimiters
- Every code or markdown cell starts with the delimiter token `# \u2554\u2550\u2561 <UUID>` (i.e. `# ╔═╡ <UUID>`). Use a freshly generated UUID v4 for each new cell.
- If a cell carries metadata, Pluto writes additional lines prefixed by `# \u2560\u2550\u2561 ` (that is, `# ╠═╡ key = value`). Preserve these lines when editing; do not hand-edit TOML payloads unless you fully understand Pluto's metadata schema.
- When adding or duplicating cells by hand, generate new UUIDs so no two cells share the same identifier.

## Cell Order Section
- At the end of the notebook Pluto writes a "Cell order" block:
  ```text
  # \u2554\u2550\u2561 Cell order:
  # \u2560\u2550<uuid>
  # \u2560\u2550<uuid>
  # \u256f\u2500<uuid>   (folded cells use the `# \u256f\u2500` prefix)
  ```
- Ensure every UUID listed here corresponds to a real cell above, and that every cell defined above appears exactly once in this list.
- Folded cells use the `# \u256f\u2500` prefix (`# ╟─`). Non-folded cells use `# \u2560\u2550` (`# ╠═`). Keep the prefix consistent with the `code_folded` state.

## Validation Tips
- Run a quick UUID sanity check before committing. From the repo root:
  ```bash
  julia -e 'using UUIDs; for line in readlines("path/to/notebook.jl"); startswith(line, "# ╔═╡ ") || continue; id = replace(line, "# ╔═╡ " => ""); id == "Cell order:" && continue; try
      UUID(id)
  catch
      error("Invalid cell id: $id")
  end; end'
  ```
- If Pluto fails to load a notebook with `StringIndexError` near the cell order block, check for truncated UUIDs or mismatched prefixes.

## Editing Checklist
- [ ] Header + version present.
- [ ] Each cell has a unique 36-character UUID.
- [ ] Cell order list matches the declared cells and reflects fold status.
- [ ] No accidental edits to the Unicode delimiters (`╔`, `╠`, `╟`).
- [ ] File saves with UTF-8 encoding.

Keeping these rules front-of-mind avoids loader errors and lets teammates hand-review notebooks confidently.
