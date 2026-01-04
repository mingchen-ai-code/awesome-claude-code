---
parent: ../master_plan.md
component: {{COMPONENT_NAME}}
status: pending
created_at: {{TIMESTAMP}}
parallel_group: {{PARALLEL_GROUP}}
dependencies: {{DEPENDENCIES}}
---

# {{COMPONENT_NAME}} Implementation Plan

## Overview

{{COMPONENT_DESCRIPTION}}

## Scope

### In Scope
{{IN_SCOPE}}

### Out of Scope
{{OUT_OF_SCOPE}}

## Definition of Done

### Implementation
- [ ] {{IMPL_DOD_1}}
- [ ] {{IMPL_DOD_2}}
- [ ] {{IMPL_DOD_3}}

### Testing
- [ ] Unit tests written and passing
- [ ] Test coverage >= {{COVERAGE_TARGET}}%
- [ ] Integration tests (if applicable)

### Quality
- [ ] Code review approved
- [ ] No TypeScript errors
- [ ] No linting errors
- [ ] Documentation complete

## Technical Approach

{{TECHNICAL_APPROACH}}

## Implementation Steps

### Step 1: Setup & Scaffolding
- [ ] {{SETUP_TASK_1}}
- [ ] {{SETUP_TASK_2}}

### Step 2: Core Implementation
- [ ] {{CORE_TASK_1}}
- [ ] {{CORE_TASK_2}}
- [ ] {{CORE_TASK_3}}

### Step 3: Testing
- [ ] Write unit tests for all functions
- [ ] Write integration tests for API endpoints
- [ ] Verify coverage target met
- [ ] Fix any failing tests

### Step 4: Code Review

Launch code review subagent:
```
Task: subagent_type="general-purpose"
Prompt: "Review the {{COMPONENT_NAME}} implementation:

Files to review:
{{FILES_TO_REVIEW}}

Check for:
1. Code quality and readability
2. Security vulnerabilities (OWASP Top 10)
3. Performance issues
4. Error handling
5. Best practices for {{TECH_STACK}}

Provide actionable feedback. Mark issues as:
- CRITICAL: Must fix before merge
- WARNING: Should fix
- SUGGESTION: Nice to have

Output structured review report."
```

### Step 5: Address Review Feedback
- [ ] Fix all CRITICAL issues
- [ ] Address WARNING issues
- [ ] Consider SUGGESTION items
- [ ] Re-run tests after fixes

### Step 6: Documentation
- [ ] API documentation (if applicable)
- [ ] Usage examples
- [ ] Architecture notes
- [ ] Update README if needed

## Dependencies

### Required Before Start
{{PREREQ_DEPENDENCIES}}

### Provides To Other Components
{{PROVIDED_INTERFACES}}

## Mock/Stub Strategy

{{MOCK_STRATEGY}}

## QA Checklist

Before marking complete:
- [ ] All implementation tasks checked
- [ ] All tests passing
- [ ] Coverage target met
- [ ] No TypeScript/lint errors
- [ ] Code review approved (no open CRITICAL issues)
- [ ] Documentation complete
- [ ] Integration with dependencies verified (if applicable)

## Progress Log

| Date | Update | Status |
|------|--------|--------|
| {{TIMESTAMP}} | Plan created | pending |

## Completion

When ALL DoD criteria are verified TRUE, output:

<promise>Done</promise>
