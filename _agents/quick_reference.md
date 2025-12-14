# Complete Solution Development System - Quick Reference Card

## Agent Checklist

```
□ Agent 1: Discovery (10-15 min)
   → Problem, stakeholders, boundaries, phases
   → Save: agent_1_discovery.md

□ Agent 2: Workflow (20-30 min)  
   → Steps, forms, rules, permissions
   → Save: agent_2_workflow.md

□ Agent 3: Data (15-20 min)
   → Entities, fields, relationships, security
   → Save: agent_3_data.md

□ Agent 4: UI/UX (15-20 min)
   → Screens, layouts, interactions, accessibility
   → Save: agent_4_uiux.md

□ Agent 5: Architecture (15-20 min)
   → Infrastructure, tech stack, deployment
   → Save: agent_5_architecture.md

□ Agent 6: Roadmap (15-20 min)
   → MVP, stories, estimates, sprints
   → Save: agent_6_roadmap.md

□ Agent 7: Development (15-20 min)
   → Environment, code structure, workflow
   → Save: agent_7_development.md

□ Agent 8: Testing (15-20 min)
   → Test strategy, QA process, automation
   → Save: agent_8_testing.md

□ Agent 9: Deployment (15-20 min)
   → Procedures, runbooks, rollback
   → Save: agent_9_deployment.md

□ Agent 10: Operations (15-20 min)
   → Monitoring, maintenance, scaling
   → Save: agent_10_operations.md

□ Solution Deployed and Running
```

## Usage Flow

1. New Claude conversation per agent
2. Copy/paste agent prompt file
3. Provide prior agent documents when asked
4. Answer questions thoroughly
5. Save complete output
6. Check "Ready for Next Agent: YES"
7. Proceed to next agent

## Critical Rules

**Each Agent's Scope** (Stay in lane!)

- Agent 1: Problem/boundaries only, NO tech details
- Agent 2: Workflow details only, NO database schema
- Agent 3: Data model only, NO UI layouts
- Agent 4: UI/UX only, NO infrastructure
- Agent 5: Architecture only, NO sprint planning
- Agent 6: Development plan (uses all prior work)

**Don't Proceed If**

- Readiness checklist shows NO
- Open questions remain
- Stakeholders need alignment
- Complex issues need specialists

## Providing Documents

**Minimum sections to provide**:

- A1: Problem, stakeholders, phases, constraints
- A2: Step list with inputs/outputs/rules
- A3: Entity list, relationships, security
- A4: Screen inventory, key layouts
- A5: Architecture, tech stack

**Or**: Paste entire prior output(s)

## Time Estimates

| App Type | A1 | A2 | A3 | A4 | A5 | A6 | A7 | A8 | A9 | A10 | Total |
|----------|----|----|----|----|----|----|----|----|----|-----|-------|
| Simple | 15m | 20m | 15m | 15m | 15m | 15m | 15m | 15m | 15m | 15m | 2.5h |
| Medium | 15m | 30m | 20m | 20m | 20m | 20m | 20m | 20m | 20m | 20m | 3h |
| Complex | 15m | 30m | 20m | 20m | 20m | 20m | 20m | 20m | 20m | 20m | 3.5h |

## Output Size

150-300 pages of complete specifications and guides

## Common Mistakes

❌ Rushing through Agent 1 discovery
❌ Skipping validation checkpoints
❌ Asking Agent 1 about tech stack
❌ Asking Agent 4 about database design
❌ Proceeding when readiness = NO
❌ Not saving intermediate outputs

✓ Thorough discovery (Agent 1)
✓ Check each readiness gate
✓ Keep agents in scope
✓ Save after each agent
✓ Validate with stakeholders

## When to Use

**Always**: Agents 1, 2, 6, 7, 8, 9, 10
**Usually**: Agents 3, 4, 5
**Skip**: Agent 4 if API-only (no UI)

## Red Flags

| Sign | Action |
|------|--------|
| Scope creep in A1 | Set boundaries |
| Unclear rules in A2 | Follow up with SME |
| Complex data in A3 | Get DB specialist |
| UI conflicts in A4 | Align stakeholders |
| Scale concerns in A5 | Adjust architecture |
| Timeline issues in A6 | Reduce MVP scope |
| Dev environment issues in A7 | Resolve setup problems |
| Test failures in A8 | Fix before proceeding |
| Deployment failures in A9 | Test on staging first |
| Monitoring gaps in A10 | Configure before launch |

## Pause & Resume

To pause:

1. "Please provide checkpoint summary"
2. Save checkpoint
3. Later: Start same agent, say "Resuming: [checkpoint]"

## After Completion

1. Solution deployed to production
2. Monitoring operational
3. Team trained on operations
4. Documentation complete
5. System running and maintained

## Quick Commands

"Slow down, one question at a time"
"I need to correct something I said earlier"
"Let's focus on the happy path first"
"Explain [term] in simpler terms"
"That's out of scope for this agent"
"Provide checkpoint summary"

## File Locations

All prompts in `_agents/1-plan-and-architect/`:

- agent_1_discovery_prompt.md
- agent_2_workflow_prompt.md
- agent_3_data_architecture_prompt.md
- agent_4_uiux_prompt.md
- agent_5_architecture_prompt.md
- agent_6_roadmap_prompt.md
- agent_7_development_prompt.md
- agent_8_testing_prompt.md
- agent_9_deployment_prompt.md
- agent_10_operations_prompt.md
- master_guide.md (full documentation)
- quick_reference.md (this file)
