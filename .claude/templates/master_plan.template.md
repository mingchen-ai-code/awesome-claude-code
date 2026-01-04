---
session_id: {{SESSION_ID}}
created_at: {{TIMESTAMP}}
status: planning
project: {{PROJECT_NAME}}
---

# Master Plan: {{PROJECT_NAME}}

## Project Overview

{{PROJECT_DESCRIPTION}}

## Requirements Summary

{{REQUIREMENTS_SUMMARY}}

## Definition of Done (DoD)

### Functional Requirements
- [ ] {{DOD_FUNCTIONAL_1}}
- [ ] {{DOD_FUNCTIONAL_2}}
- [ ] {{DOD_FUNCTIONAL_3}}

### Quality Requirements
- [ ] Unit test coverage >= {{COVERAGE_TARGET}}%
- [ ] Integration tests passing
- [ ] E2E tests passing (if applicable)
- [ ] No TypeScript errors
- [ ] No linting errors
- [ ] Performance benchmarks met

### Process Requirements
- [ ] Code review completed for all components
- [ ] Security review passed
- [ ] Documentation complete
- [ ] All acceptance criteria verified by QA

## Architecture Overview

```
{{ARCHITECTURE_DIAGRAM}}
```

## Dependency Tree

```
{{DEPENDENCY_TREE}}
```

## Subplans

| Subplan | Path | Dependencies | Parallel Group |
|---------|------|--------------|----------------|
{{SUBPLAN_TABLE}}

## Execution Strategy

### Parallel Execution Groups

{{EXECUTION_GROUPS}}

## Agent Orchestration Commands

### Group 1: Independent Components (Run in Parallel)

{{GROUP_1_AGENTS}}

### Group 2: Integration (After Group 1)

{{GROUP_2_AGENTS}}

### Group 3: QA & Validation (After Group 2)

{{GROUP_3_AGENTS}}

## Progress Tracking

### Component Status
| Component | Status | Agent ID | Last Updated |
|-----------|--------|----------|--------------|
{{STATUS_TABLE}}

### Blockers & Issues
{{BLOCKERS}}

## Completion Criteria

All of the following MUST be true:
- [ ] All subplans completed with `<promise>Done</promise>`
- [ ] All DoD criteria checked above
- [ ] All code reviews approved
- [ ] All QA validations passed
- [ ] All blockers resolved

## Final Completion

When ALL completion criteria are verified TRUE:

<promise>Done</promise>
