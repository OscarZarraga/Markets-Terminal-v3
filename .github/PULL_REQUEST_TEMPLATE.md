<!-- Thanks for opening a pull request! -->

## What does this PR do?

<!-- One or two sentences describing the change. -->

## Linked issue

Fixes #<!-- issue number, if any -->

## Type of change

- [ ] Bug fix (non-breaking change which fixes an issue)
- [ ] New feature (non-breaking change which adds functionality)
- [ ] Refactor / cleanup (no behavior change)
- [ ] Documentation update
- [ ] Adds or updates a data source
- [ ] Breaking change (please justify in the description)

## How was it tested?

<!-- Manual steps, smoke tests, screenshots before/after. -->

## Checklist

- [ ] `python3 -c "import ast; ast.parse(open('markets_data_api.py').read())"` still parses
- [ ] Loaded AAPL, NVDA, ^GSPC, EURUSD=X, BTC-USD locally and verified the affected panels still populate
- [ ] If a data source was added, it's a free / public source (no paid API, ToS-compliant)
- [ ] If a UI element was added, it uses the existing CSS variables (no hard-coded colors)
- [ ] Comments explain the *why* around any non-obvious logic
- [ ] CHANGELOG.md updated with a brief note
- [ ] README / FEATURES updated if user-facing behavior changed

## Screenshots / GIFs

<!-- Especially helpful for UI changes. Drag and drop or paste. -->

## Anything reviewers should look at carefully?
