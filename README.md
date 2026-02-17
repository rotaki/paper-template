# paper-template

A LaTeX paper template for ACM-style papers.

## Using This Template for a New Paper

When creating a new paper from this template, do it in **two steps** to avoid issues with pre-existing directories:

```bash
# 1. Create the new repo from the template (no --clone)
gh repo create my-new-paper --template rotaki/paper-template --private

# 2. Clone it fresh into a new directory
gh repo clone your_github_id/my-new-paper ~/workspace/my-new-paper
```

Then build immediately:

```bash
cd ~/workspace/my-new-paper
make   # should work immediately
```

> **Note:** Do not use `gh repo create --clone` together with `--template` if the target directory already exists — it will fail. The two-step approach above avoids this.
