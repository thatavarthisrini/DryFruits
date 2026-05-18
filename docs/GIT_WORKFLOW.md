# Git Workflow Guide

Guidelines for contributing to the DryFruit Marketplace project.

## Branch Strategy

- **main**: Production-ready code (stable releases)
- **develop**: Integration branch for features
- **feature/**: Feature development branches
- **bugfix/**: Bug fix branches
- **hotfix/**: Critical production fixes

## Workflow

### 1. Create Feature Branch

```bash
git checkout -b feature/your-feature-name
```

Branch naming conventions:
- Features: `feature/user-authentication`, `feature/product-listing`
- Bugs: `bugfix/cart-calculation`, `bugfix/login-crash`
- Hotfixes: `hotfix/payment-security`, `hotfix/critical-ui-bug`

### 2. Make Changes

```bash
# Make your code changes
# Run tests locally
flutter test

# Check code quality
flutter analyze

# Stage changes
git add .
```

### 3. Commit Messages

Follow conventional commits:

```bash
git commit -m "feat: add product search functionality

- Implement search API integration
- Add search UI with filters
- Write unit tests"
```

Format:
- `feat:` New feature
- `fix:` Bug fix
- `docs:` Documentation
- `style:` Code style (formatting, missing semicolons, etc.)
- `refactor:` Code refactoring
- `test:` Adding tests
- `chore:` Build/setup changes

### 4. Push & Create Pull Request

```bash
git push origin feature/your-feature-name
```

Then on GitHub:
1. Click "Create Pull Request"
2. Write clear description of changes
3. Reference any related issues
4. Wait for CI checks to pass
5. Request code review

### 5. Code Review & Merge

- Address reviewer feedback
- Push updates to same branch
- Merge after approval
- Delete branch: `git branch -d feature/your-feature-name`

## Code Quality Requirements

All pull requests must:
- ✅ Pass `flutter analyze` (no errors)
- ✅ Pass `flutter test` (all tests pass)
- ✅ Have meaningful commit messages
- ✅ Include test coverage for new features
- ✅ Update documentation if needed

## Syncing with Remote

```bash
# Fetch latest changes
git fetch origin

# Sync your develop branch
git checkout develop
git pull origin develop

# Rebase feature branch on develop
git checkout feature/your-feature
git rebase develop
```

## Reverting Changes

```bash
# Undo local uncommitted changes
git checkout .

# Revert a commit
git revert <commit-hash>

# Reset to previous commit (caution!)
git reset --hard <commit-hash>
```

## Useful Aliases

Add to `.gitconfig`:

```bash
[alias]
    st = status
    co = checkout
    br = branch
    ci = commit
    amend = commit --amend
    recent = log --oneline -n 10
```

---

For more git tips, see [Git Workflow Best Practices](https://guides.github.com/introduction/flow/).
