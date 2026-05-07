---
name: swift-review
description: Thorough Swift/iOS code review covering memory management, thread safety, and Swift best practices
---

# Swift Code Review

When invoked, perform a structured review of the staged diff or specified files.

## Step 1 — Get the diff
- If on a branch: `git diff main...HEAD`
- If reviewing staged: `git diff --staged`
- Focus on `.swift` and `.m` files

## Step 2 — Memory Management
- [ ] Retain cycles in closures — are `[weak self]` / `[unowned self]` used where needed?
- [ ] Delegates declared as `weak var`
- [ ] `NotificationCenter` observers removed in `deinit`
- [ ] `Timer` and `DisplayLink` properly invalidated
- [ ] No strong reference cycles between parent/child view controllers

## Step 3 — Thread Safety
- [ ] UI updates only on `DispatchQueue.main`
- [ ] Shared mutable state protected (serial queue, actor, lock, or `@MainActor`)
- [ ] No force-unwrapping of async results
- [ ] Completion handlers called on expected queues

## Step 4 — Swift Best Practices
- [ ] No forced unwraps (`!`) unless genuinely safe — prefer `guard let` / `if let`
- [ ] Error handling: `try?` vs `try` is intentional
- [ ] `enum` used instead of stringly-typed constants
- [ ] `struct` preferred over `class` for value semantics where appropriate
- [ ] Access control (`private`, `internal`, `public`) is correctly scoped
- [ ] No unused variables or parameters
- [ ] Avoid `Any` / `AnyObject` — prefer generics or protocols

## Step 5 — API & Networking
- [ ] Sensitive data (tokens, PII) not logged
- [ ] API errors handled gracefully, not silently swallowed
- [ ] No hardcoded URLs or credentials
- [ ] Loading states and error states handled in UI

## Step 6 — Testing
- [ ] New logic covered by unit tests
- [ ] No `XCTFail` or `fatalError` in production code
- [ ] Tests are deterministic (no `sleep`, no network calls)

## Step 7 — Summary
Produce a review summary with:
- **Critical** issues (must fix before merge)
- **Major** issues (should fix)
- **Minor** suggestions (optional improvements)
- **Praise** — call out what's done well

Format each issue as:
> **[Severity]** `FileName.swift:line` — Description. Suggested fix: ...
