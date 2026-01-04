---
description: "Ultrathink planning system - creates comprehensive implementation plans with parallel subagents, QA, and code review"
argument-hint: "[PROJECT_DESCRIPTION] [--max-iterations N]"
---

# Ralph Ultrathink Planning System

You are executing the Ralph Ultrathink planning methodology. This system creates comprehensive, executable implementation plans with parallel subagent orchestration.

## Core Philosophy: ULTRATHINK

Before ANY planning, engage in deep analytical thinking:

1. **Decomposition Analysis**: Break the project into naturally decoupled components
2. **Dependency Mapping**: Identify which components depend on others
3. **Parallelization Strategy**: Maximize concurrent execution where possible
4. **Interface Design**: Define clear boundaries and contracts between components
5. **Risk Assessment**: Identify potential blockers and mitigation strategies

---

## Phase 1: Clarification Questions

Before creating any plan, you MUST ask clarifying questions to fully understand the project. Use the AskUserQuestion tool to gather information about:

### Essential Questions to Ask:

1. **Project Scope**: What is the core functionality? What are the must-have vs nice-to-have features?

2. **Technical Stack**: What technologies, frameworks, and patterns should be used? Are there existing codebases to integrate with?

3. **Architecture**: What is the high-level architecture? What are the major components?

4. **Testing Requirements**: What level of test coverage? Unit, integration, E2E? What testing frameworks?

5. **Quality Standards**: Code review requirements? Documentation standards? Performance benchmarks?

6. **Constraints**: Any limitations on approach, technologies, or structure?

7. **Success Criteria**: How do we know when the project is complete? What are the acceptance criteria?

8. **Dependencies**: Are there external APIs, services, or systems this needs to integrate with?

Ask these questions strategically - group related questions, and adapt based on the project description provided: $ARGUMENTS

---

## Phase 2: Ultrathink Decomposition

After gathering requirements, perform DEEP ANALYSIS to decompose the project:

### 2.1 Identify Natural Components

Analyze the project and identify components that are:
- **Cohesive**: Each component has a single, clear responsibility
- **Decoupled**: Minimal dependencies between components
- **Testable**: Can be tested independently
- **Parallelizable**: Can be developed concurrently with other components

### 2.2 Component Categories

Components typically fall into these categories (but are NOT limited to):

| Category | Examples | Characteristics |
|----------|----------|-----------------|
| **Data Layer** | Database schema, models, migrations | Foundation, few dependencies |
| **Core Logic** | Business logic, algorithms, services | Depends on data layer |
| **API Layer** | REST endpoints, GraphQL, RPC | Depends on core logic |
| **UI Components** | Reusable components, design system | Can use mocks |
| **UI Features** | Pages, flows, user interactions | Depends on UI components |
| **Integration** | Connecting layers, real data flow | Depends on all above |
| **Infrastructure** | CI/CD, deployment, monitoring | Can be parallel |
| **Documentation** | API docs, guides, architecture | Can be parallel |

### 2.3 Dependency Graph Analysis

For each identified component, determine:
1. **What it depends on** (prerequisites)
2. **What depends on it** (blockers for others)
3. **Can it use mocks/stubs?** (enables parallelization)
4. **Estimated complexity** (affects iteration count)

### 2.4 Parallel Execution Groups

Group components into execution waves:
- **Wave 1**: Components with NO dependencies (run in parallel)
- **Wave 2**: Components depending ONLY on Wave 1 (run in parallel after Wave 1)
- **Wave N**: Continue until all components scheduled
- **Final Wave**: Integration, QA, and validation

---

## Phase 3: Session Initialization

Generate a unique session ID and create the plan directory structure:

```bash
# Generate session ID
SESSION_ID="$(date +%Y%m%d_%H%M%S)_$(openssl rand -hex 4)"
mkdir -p ".plan/${SESSION_ID}"
echo "Session initialized: ${SESSION_ID}"
```

---

## Phase 4: Create Master Plan

Create `.plan/<SESSION_ID>/master_plan.md` with dynamically determined structure:

```markdown
---
session_id: <SESSION_ID>
created_at: <TIMESTAMP>
status: planning
max_iterations: <MAX_ITERATIONS>
---

# Master Plan: [PROJECT_NAME]

## Project Overview
[Comprehensive description based on clarification answers]

## Ultrathink Analysis

### Component Decomposition
[Explain the reasoning behind how you decomposed the project]

### Why These Components?
[Justify each component's existence and boundaries]

### Parallelization Strategy
[Explain which components can run in parallel and why]

## Definition of Done (DoD)
- [ ] All core features implemented and functional
- [ ] Unit test coverage >= [X]%
- [ ] Integration tests passing
- [ ] Code review completed for all components
- [ ] Documentation complete
- [ ] Performance benchmarks met
- [ ] Security review passed
- [ ] All acceptance criteria verified

## Dependency Graph

```
[Visualize the actual dependency graph based on your analysis]

Example (but create YOUR OWN based on the project):

[component-a] ─────────────────────┐
                                   ├──→ [component-c] ──→ [integration]
[component-b] (parallel with a) ──┘                            │
                                                               ▼
[component-d] ─────────────────────────────────────────→ [qa-validation]
                                                               │
                                                               ▼
                                                    <promise>Done</promise>
```

## Subplans

| Component | Path | Dependencies | Parallel Group |
|-----------|------|--------------|----------------|
| [component-name] | .plan/<SESSION_ID>/[component-name]/plan.md | [deps or "None"] | [wave number] |
| ... | ... | ... | ... |
| qa-validation | .plan/<SESSION_ID>/qa/plan.md | All components | Final |

## Execution Strategy

### Wave 1 (Parallel - No Dependencies)
[List components that can start immediately]

### Wave 2 (After Wave 1 completes)
[List components that depend on Wave 1]

### Wave N...
[Continue as needed]

### Final Wave (After all components)
- Integration testing
- QA validation
- Final verification

## Agent Orchestration

For EACH component identified above, create an agent command:

### [Component Name] Agent
```
Task: subagent_type="general-purpose", run_in_background=[true if parallel]
/ralph-wiggum:ralph-loop "Read and execute .plan/<SESSION_ID>/[component-name]/plan.md - implement all tasks, check off items as completed, run tests. When ALL DoD criteria verified, output: <promise>Done</promise>" --completion-promise "Done" --max-iterations <MAX_ITERATIONS>
```

[Repeat for each component...]

## Completion

When ALL subplans are complete and ALL DoD criteria are met:
<promise>Done</promise>
```

---

## Phase 5: Create Subplans

For EACH component identified in your decomposition, create a subplan at `.plan/<SESSION_ID>/[component-name]/plan.md`:

```markdown
---
parent: ../master_plan.md
component: [COMPONENT_NAME]
status: pending
parallel_group: [WAVE_NUMBER]
dependencies: [LIST_OF_DEPENDENCIES]
---

# [Component Name] Implementation Plan

## Overview
[What this component does and why it exists as a separate component]

## Boundaries
- **Owns**: [What this component is responsible for]
- **Does NOT own**: [What belongs to other components]

## Interfaces
- **Provides**: [APIs, exports, or interfaces this component exposes]
- **Consumes**: [What it needs from other components - use mocks if not ready]

## Definition of Done
- [ ] [Specific DoD item 1]
- [ ] [Specific DoD item 2]
- [ ] [Specific DoD item 3]
- [ ] Tests passing with >= X% coverage
- [ ] Code review approved

## Mock/Stub Strategy
[If this component has dependencies not yet ready, describe how to mock them]

## Implementation Steps

### Step 1: [Setup/Scaffolding]
- [ ] Task 1.1
- [ ] Task 1.2

### Step 2: [Core Implementation]
- [ ] Task 2.1
- [ ] Task 2.2

### Step 3: [Testing]
- [ ] Write unit tests
- [ ] Write integration tests (with mocks if needed)
- [ ] Achieve coverage target

### Step 4: [Code Review]
Launch code review agent to review this component.

### Step 5: [Documentation]
- [ ] API documentation (if applicable)
- [ ] Usage examples
- [ ] Architecture notes

## Completion

When ALL DoD criteria are verified:
<promise>Done</promise>
```

---

## Phase 6: Agent Orchestration

After creating all plans, orchestrate execution following the dependency graph:

### 6.1 Launch Wave 1 (Parallel)

Use the Task tool to launch ALL Wave 1 agents simultaneously in a SINGLE message:

```
For each Wave 1 component, use:

Task: subagent_type="general-purpose", run_in_background=true
/ralph-wiggum:ralph-loop "Read and execute .plan/<SESSION_ID>/[component]/plan.md - implement all tasks, check off items as completed, run tests. When ALL DoD criteria verified, output: <promise>Done</promise>" --completion-promise "Done" --max-iterations <MAX_ITERATIONS>
```

### 6.2 Monitor and Coordinate

Use TaskOutput to monitor background agents:
- When ALL Wave 1 agents complete → Launch Wave 2
- When ALL Wave 2 agents complete → Launch Wave 3
- Continue until all waves complete

### 6.3 Code Review Integration

For each completed component, launch a code review agent:

```
Task: subagent_type="general-purpose"
Review the implementation in [component paths]:
1. Check code quality and readability
2. Identify security vulnerabilities
3. Check for performance issues
4. Verify best practices
5. Ensure tests are comprehensive
Output findings as actionable items.
```

### 6.4 Final QA Validation

After all components complete, launch QA agent:

```
Task: subagent_type="general-purpose"
/ralph-wiggum:ralph-loop "Read and execute .plan/<SESSION_ID>/qa/plan.md - run all test suites, verify all acceptance criteria, document any issues. When ALL criteria verified, output: <promise>Done</promise>" --completion-promise "Done" --max-iterations <MAX_ITERATIONS>
```

---

## Important Rules

1. **ULTRATHINK before decomposing** - Deeply analyze the project structure
2. **Components must be naturally decoupled** - Don't force arbitrary splits
3. **Justify every component** - Explain why it exists as a separate unit
4. **Maximize parallelism** - Identify ALL opportunities for concurrent work
5. **Use mocks strategically** - Enable parallel development of dependent components
6. **Clear interfaces** - Define contracts between components
7. **Code review is mandatory** - Every component must be reviewed
8. **QA validates everything** - Final verification before completion
9. **Plans are living documents** - Update status as work progresses
10. **Default max-iterations is 2** - Unless user specifies otherwise

---

## Decomposition Examples (for reference only - CREATE YOUR OWN)

### Example 1: CLI Tool
- `core-parser`: Command parsing logic (Wave 1)
- `commands`: Individual command implementations (Wave 1, parallel)
- `output-formatter`: Output formatting (Wave 1)
- `integration`: Wire everything together (Wave 2)
- `qa`: Final validation (Final)

### Example 2: Web API
- `database`: Schema and migrations (Wave 1)
- `models`: Data models and validation (Wave 2)
- `services`: Business logic (Wave 2, parallel with models if mocked)
- `api-routes`: HTTP handlers (Wave 3)
- `integration`: End-to-end testing (Wave 4)
- `qa`: Final validation (Final)

### Example 3: Full-Stack Feature
- `api-contract`: OpenAPI/types definition (Wave 1)
- `backend-impl`: API implementation (Wave 2)
- `frontend-components`: UI components with mocks (Wave 2, parallel)
- `frontend-integration`: Connect to real API (Wave 3)
- `e2e-tests`: End-to-end testing (Wave 4)
- `qa`: Final validation (Final)

### Example 4: Library/Package
- `core`: Core functionality (Wave 1)
- `utilities`: Helper functions (Wave 1, parallel)
- `public-api`: Exported interface (Wave 2)
- `documentation`: Usage docs and examples (Wave 2, parallel)
- `qa`: Final validation (Final)

**Remember**: These are EXAMPLES. You must analyze EACH project individually and create a decomposition that fits ITS specific needs.

---

## Configuration

### Max Iterations
- Default: 2 iterations per subagent
- Override: User can specify `--max-iterations N` in the command
- Example: `/ralph Build a todo app --max-iterations 5`

Parse `$ARGUMENTS` to extract:
- Project description (everything before `--max-iterations`)
- Custom max-iterations value (if provided, use for all subagents)

---

## Session Management

All plans are stored in `.plan/<SESSION_ID>/` to:
- Keep sessions isolated
- Allow multiple projects simultaneously
- Preserve history for learning
- Enable resumption if interrupted

---

## Completion Signal

The master plan is complete ONLY when:
1. ALL subplans have output `<promise>Done</promise>`
2. ALL DoD criteria in master_plan.md are checked
3. ALL code reviews are approved
4. ALL QA validations pass

Then and ONLY then, output:
<promise>Done</promise>

---

## Begin Execution

Start by asking clarifying questions about: $ARGUMENTS

Use AskUserQuestion tool with well-structured questions to gather all necessary requirements.

Then ULTRATHINK: Deeply analyze the project to determine the optimal decomposition into decoupled components. Create a dependency graph that maximizes parallel execution while respecting natural boundaries.

Create the plan structure based on YOUR analysis, not on templates.
