---
parent: {{PARENT_PLAN}}
component: code-review
target: {{TARGET_COMPONENT}}
status: pending
created_at: {{TIMESTAMP}}
---

# Code Review: {{TARGET_COMPONENT}}

## Review Scope

### Files to Review
{{FILES_LIST}}

### Review Focus Areas
- Code quality and readability
- Security vulnerabilities
- Performance issues
- Error handling
- Test coverage
- Best practices adherence

## Review Checklist

### Code Quality
- [ ] Code is readable and well-organized
- [ ] Functions are appropriately sized (< 50 lines preferred)
- [ ] Clear naming conventions followed
- [ ] No code duplication (DRY principle)
- [ ] Comments explain "why", not "what"
- [ ] No dead code or commented-out code

### Security
- [ ] No hardcoded secrets or credentials
- [ ] Input validation on all external data
- [ ] No SQL injection vulnerabilities
- [ ] No XSS vulnerabilities
- [ ] Proper authentication/authorization checks
- [ ] Sensitive data properly handled

### Performance
- [ ] No unnecessary database queries
- [ ] Appropriate use of caching
- [ ] No memory leaks
- [ ] Efficient algorithms used
- [ ] No blocking operations in async code

### Error Handling
- [ ] All errors properly caught and handled
- [ ] Meaningful error messages
- [ ] No silent failures
- [ ] Proper logging of errors
- [ ] Graceful degradation where appropriate

### Testing
- [ ] Unit tests cover critical paths
- [ ] Edge cases tested
- [ ] Tests are meaningful (not just for coverage)
- [ ] Mocks used appropriately
- [ ] Integration tests where needed

### Best Practices
- [ ] TypeScript types properly used
- [ ] No `any` types (unless justified)
- [ ] Consistent code style
- [ ] Follows project conventions
- [ ] Dependencies up to date

## Findings

### Critical Issues (Must Fix)

| # | File:Line | Issue | Recommendation |
|---|-----------|-------|----------------|
{{CRITICAL_ISSUES}}

### Warnings (Should Fix)

| # | File:Line | Issue | Recommendation |
|---|-----------|-------|----------------|
{{WARNING_ISSUES}}

### Suggestions (Nice to Have)

| # | File:Line | Suggestion |
|---|-----------|------------|
{{SUGGESTIONS}}

## Summary

### Overall Assessment
{{OVERALL_ASSESSMENT}}

### Approval Status
- [ ] APPROVED - No critical issues
- [ ] APPROVED WITH CONDITIONS - Fix critical issues then auto-approve
- [ ] CHANGES REQUESTED - Requires re-review after fixes

### Required Actions
{{REQUIRED_ACTIONS}}

## Re-Review (if needed)

After fixes applied:
- [ ] All critical issues resolved
- [ ] Tests still passing
- [ ] No new issues introduced

## Completion

When review is complete and either:
1. APPROVED with no critical issues, OR
2. All critical issues fixed and verified

Output:

<promise>Done</promise>
