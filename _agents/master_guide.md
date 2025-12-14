# Master Guide: Complete Solution Development System

## System Overview

Transform business requirements into a fully deployed and operational solution through 10 specialized AI agents, each building on prior work. This system guides you from initial discovery all the way to a running production system.

## Agent Pipeline

```
Agent 1: Discovery (10-15 min)
    ↓ Business Process Discovery Document
Agent 2: Workflow (20-30 min)
    ↓ Workflow Specification Document
Agent 3: Data (15-20 min)
    ↓ Data Architecture Document
Agent 4: UI/UX (15-20 min)
    ↓ UI/UX Specification Document
Agent 5: Architecture (15-20 min)
    ↓ System Architecture Document
Agent 6: Roadmap (15-20 min)
    ↓ Development Roadmap
Agent 7: Development (15-20 min)
    ↓ Development & Implementation Guide
Agent 8: Testing (15-20 min)
    ↓ Testing & QA Guide
Agent 9: Deployment (15-20 min)
    ↓ Deployment Guide
Agent 10: Operations (15-20 min)
    ↓ Operations & Maintenance Guide
    = DEPLOYED, RUNNING SOLUTION
```

**Total Time**: 2.5-3.5 hours of interviews → Complete deployed solution

## Quick Start Guide

### Step 1: Run Agent 1 (Discovery)

1. Open new Claude conversation
2. Copy/paste `agent_1_discovery_prompt.md`
3. Answer questions about business problem, stakeholders, boundaries
4. Save output as `projectname_agent1_discovery.md`
5. **Check readiness**: Must show "Ready for Agent 2: YES"

### Step 2: Run Agent 2 (Workflow)

1. New Claude conversation
2. Copy/paste `agent_2_workflow_prompt.md`
3. Provide Agent 1 document when requested
4. Detail every workflow step with inputs/outputs/rules
5. Save output as `projectname_agent2_workflow.md`
6. **Check readiness**: Must show "Ready for Agent 3: YES"

### Step 3: Run Agent 3 (Data Architecture)

1. New conversation
2. Copy/paste `agent_3_data_architecture_prompt.md`
3. Provide Agents 1-2 documents
4. Define entities, fields, relationships, security
5. Save as `projectname_agent3_data.md`
6. **Check readiness**: "Ready for Agent 4: YES"

### Step 4: Run Agent 4 (UI/UX)

1. New conversation
2. Copy/paste `agent_4_uiux_prompt.md`
3. Provide Agents 1-3 documents
4. Specify screens, layouts, interactions, accessibility
5. Save as `projectname_agent4_uiux.md`
6. **Check readiness**: "Ready for Agent 5: YES"

### Step 5: Run Agent 5 (System Architecture)

1. New conversation
2. Copy/paste `agent_5_architecture_prompt.md`
3. Provide all prior documents
4. Design infrastructure, tech stack, security, deployment
5. Save as `projectname_agent5_architecture.md`
6. **Check readiness**: "Ready for Agent 6: YES"

### Step 6: Run Agent 6 (Development Roadmap)

1. Same conversation
2. Copy/paste `agent_6_roadmap_prompt.md`
3. Auto-loads all prior documents
4. Define MVP, create stories, estimate, plan sprints
5. Auto-saves as `agent_6_roadmap.md`
6. **Result**: "Ready for Development: YES"

### Step 7: Run Agent 7 (Development & Implementation)

1. Same conversation
2. Copy/paste `agent_7_development_prompt.md`
3. Auto-loads all prior documents
4. Answer development environment and workflow questions
5. Auto-saves as `agent_7_development.md`
6. **Result**: "Ready for Testing: YES"

### Step 8: Run Agent 8 (Testing & QA)

1. Same conversation
2. Copy/paste `agent_8_testing_prompt.md`
3. Auto-loads all prior documents
4. Answer testing strategy and QA process questions
5. Auto-saves as `agent_8_testing.md`
6. **Result**: "Ready for Deployment: YES"

### Step 9: Run Agent 9 (Deployment)

1. Same conversation
2. Copy/paste `agent_9_deployment_prompt.md`
3. Auto-loads all prior documents
4. Answer deployment procedure questions
5. Auto-saves as `agent_9_deployment.md`
6. **Result**: "Ready for Operations: YES"

### Step 10: Run Agent 10 (Operations & Maintenance)

1. Same conversation
2. Copy/paste `agent_10_operations_prompt.md`
3. Auto-loads all prior documents
4. Answer monitoring and operations questions
5. Auto-saves as `agent_10_operations.md`
6. **Result**: "Solution Complete: YES"

## Providing Documents Between Agents

When an agent asks for prior documents, you have 3 options:

**Option A - Full Paste** (Recommended for first time)
Copy/paste entire prior agent output(s)

**Option B - Summary**
Provide key sections:

- Agent 1: Problem, stakeholders, phases, constraints
- Agent 2: Step details, form fields, business rules
- Agent 3: Entity list, relationships, security model
- Agent 4: Screen inventory, key layouts
- Agent 5: Architecture diagram, tech stack
- Agent 6: MVP scope, sprint plan
- Agent 7: Development environment, code structure
- Agent 8: Testing strategy, QA process
- Agent 9: Deployment procedures
- Agent 10: Monitoring, operations

**Option C - File Reference**
Save outputs as files, tell agent: "I have these documents saved. What specific sections do you need?"

## Scope by Agent

| Agent | Includes | Excludes |
|-------|----------|----------|
| 1 | Problem, stakeholders, boundaries, high-level phases | Detailed steps, forms, UI, tech stack |
| 2 | Step-by-step workflows, forms, rules, permissions | Database design, screen layouts |
| 3 | Entities, fields, relationships, data security | UI components, infrastructure |
| 4 | Screens, wireframes, interactions, accessibility | Tech stack, deployment |
| 5 | Infrastructure, tech stack, security, deployment | Sprint planning, estimates |
| 6 | MVP scope, stories, estimates, sprint plan | Implementation details |
| 7 | Development environment, code structure, workflow | Testing strategy, deployment |
| 8 | Testing strategy, QA process, test automation | Deployment procedures |
| 9 | Deployment procedures, runbooks, rollback | Ongoing operations |
| 10 | Monitoring, operations, maintenance, scaling | (Final agent) |

## Progressive Disclosure Strategy

**Fast Track (Simple Apps)**

- Run Agents 1-2 in one session (2-3 hours)
- Validate with stakeholders
- Run Agents 3-6 in second session (3-4 hours)

**Methodical (Complex Apps)**

- Agent 1 → Validate scope → Agents 2-3 → Validate data model → Agents 4-6

**Agile Style**

- Agents 1-2 for MVP features only
- Build prototype
- Iterate with remaining agents for additional features

## Common Patterns by App Type

**CRUD Business App** (CRM, Task Manager)

- All 6 agents, standard approach
- 6-8 hours total

**Workflow/Approval System** (Expense, Document Review)

- Agent 2 requires extra time for complex flows
- 8-10 hours total

**Data Dashboard/Analytics**

- Agent 4 needs extra time for visualizations
- Lighter on Agent 2 (fewer forms)

**API/Integration Platform**

- Can skip/minimize Agent 4 if no UI
- Heavy focus on Agents 2, 3, 5

## Quality Checkpoints

Each agent has "Readiness for Next Agent" section with checklist. Don't proceed if marked NO.

**Agent 1**: Problem clear, boundaries defined, stakeholders identified
**Agent 2**: All steps detailed, no data gaps
**Agent 3**: Complete data model, relationships defined
**Agent 4**: All screens specified, accessibility addressed
**Agent 5**: Architecture supports scale, security complete
**Agent 6**: MVP scoped, work estimated, dependencies mapped
**Agent 7**: Development environment ready, code standards defined
**Agent 8**: Testing strategy complete, QA process documented
**Agent 9**: Deployment procedures tested, rollback plan ready
**Agent 10**: Monitoring configured, operations procedures documented

## Saving Your Work

**File Naming Convention**:

```
agent_1_discovery.md
agent_2_workflow.md
agent_3_data.md
agent_4_uiux.md
agent_5_architecture.md
agent_6_roadmap.md
agent_7_development.md
agent_8_testing.md
agent_9_deployment.md
agent_10_operations.md
```

**Version Control**: Use Git to track changes across iterations

## Resuming Interrupted Sessions

If you need to pause during an agent interview:

1. Ask agent: "Please provide a checkpoint summary of what we've covered"
2. Save the checkpoint
3. Later, start new conversation with same agent prompt
4. Say: "I'm resuming. Here's my checkpoint: [paste]"
5. Agent will continue from there

## Using Output for Development

**For AI Code Generation**:
Feed specifications to:

- Claude Code (command-line agentic coding)
- Claude with computer use (artifacts)
- Cursor, Windsurf, or other AI IDEs

**For Human Teams**:
Use as:

- Product Requirements Document (PRD)
- Technical Design Document (TDD)
- Sprint planning input
- QA test plans

## Troubleshooting

**Agent going too fast**: "Please slow down, one question at a time"
**Need to correct earlier answer**: "I need to correct [topic]. The accurate info is..."
**Process too complex**: "Let's focus on the main 'happy path' first"
**Don't understand term**: "Explain [term] in simpler language"
**Agent asking irrelevant questions**: "That's out of scope for this agent. Can we skip?"

## Red Flags (Stop & Reassess)

| Issue | Agent | Action |
|-------|-------|--------|
| Scope keeps expanding | 1 | Set hard boundaries |
| Business rules unclear | 2 | Schedule follow-up with SME |
| Complex data relationships | 3 | Consider DB specialist |
| Conflicting UI requirements | 4 | Align stakeholders first |
| Unrealistic scale | 5 | Reset expectations |
| Timeline pressure | 6 | Reduce MVP or extend timeline |

## Time Investment vs. Value

Studies show specification time has 5-10x ROI on complex projects:

- Without specs: 50-150% dev time waste in rework
- With complete specs: 30-100% dev time savings

## Next Steps After Each Agent

**After Agent 6**: Begin development using Agent 7 guide
**After Agent 7**: Start coding following development guide
**After Agent 8**: Implement tests and QA processes
**After Agent 9**: Deploy to production using deployment guide
**After Agent 10**: System is operational, follow operations guide for maintenance

## Advanced: Customizing Agents

You can modify agent prompts for:

- **Industry-specific**: Add HIPAA questions for healthcare
- **Methodology-specific**: Adjust for Waterfall vs. Agile
- **Scale-specific**: Add questions for massive scale apps

## Support Files Included

- `agent_1_discovery_prompt.md` - Business Process Discovery
- `agent_2_workflow_prompt.md` - Workflow Specification  
- `agent_3_data_architecture_prompt.md` - Data Architecture
- `agent_4_uiux_prompt.md` - UI/UX Specification
- `agent_5_architecture_prompt.md` - System Architecture
- `agent_6_roadmap_prompt.md` - Development Roadmap
- `agent_7_development_prompt.md` - Development & Implementation
- `agent_8_testing_prompt.md` - Testing & QA
- `agent_9_deployment_prompt.md` - Deployment
- `agent_10_operations_prompt.md` - Operations & Maintenance
- `master_guide.md` - This document
- `quick_reference.md` - Quick reference card
- `orchestrator_prompt.md` - Single-chat orchestrator
- `PROJECT_INSTRUCTIONS.md` - Project instructions

## Success Metrics

You've successfully completed the system when:

- [ ] All 10 agent documents generated
- [ ] All readiness checklists checked
- [ ] Solution developed and tested
- [ ] Solution deployed to production
- [ ] Monitoring and operations configured
- [ ] System running and maintained

**Result**: Complete deployed and operational solution from discovery to production.
