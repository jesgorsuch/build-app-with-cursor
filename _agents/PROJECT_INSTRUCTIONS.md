# Project Instructions: Complete Solution Development System

## Overview

This project contains a 10-agent system for developing complete solutions from discovery to deployed production systems. Each agent builds on prior work, with automatic file management and gap detection.

## Quick Start

### Option 1: Use Orchestrator (Recommended)

```markdown
Say: "Start new project"
```

The orchestrator will guide you through all 10 agents automatically.

### Option 2: Manual Agent Execution

Copy and paste agent prompts one at a time from the project files.

## How It Works

### Single Chat Session

- All 10 agents run in ONE continuous conversation
- Files automatically saved to `/mnt/user-data/outputs/`
- Each agent auto-loads prerequisites
- Can switch back to fix gaps

### Agent Pipeline

```markdown
1. Discovery (10-15m) → Problem, stakeholders, phases
2. Workflow (20-30m) → Detailed steps, forms, rules
3. Data (15-20m) → Entities, relationships, security
4. UI/UX (15-20m) → Screens, interactions, accessibility
5. Architecture (15-20m) → Infrastructure, tech stack
6. Roadmap (15-20m) → Stories, estimates, sprints
7. Development (15-20m) → Environment, code structure
8. Testing (15-20m) → Test strategy, QA process
9. Deployment (15-20m) → Procedures, runbooks
10. Operations (15-20m) → Monitoring, maintenance
```

**Total Time**: 2.5-3.5 hours → Complete deployed solution

## File Structure

All outputs saved automatically:

```markdown
/mnt/user-data/outputs/
├── agent_1_discovery.md
├── agent_2_workflow.md
├── agent_3_data.md
├── agent_4_uiux.md
├── agent_5_architecture.md
├── agent_6_roadmap.md
├── agent_7_development.md
├── agent_8_testing.md
├── agent_9_deployment.md
└── agent_10_operations.md
```

## Starting a New Project

1. Say: **"Start new project"**
2. Answer Agent 1's questions (10-15 min)
3. Agent auto-saves and proceeds to Agent 2
4. Continue through all 10 agents
5. Get complete deployed solution

## Commands

### Project Management

- `Start new project` - Begin with Agent 1
- `Status` - See which agents are complete
- `Export all` - Download all specification files

### Agent Control

- `Run Agent N` - Execute specific agent (1-10)
- `Review Agent N` - View output from agent
- `Restart Agent N` - Redo agent (overwrites)
- `Switch to Agent N` - Jump to different agent

### Gap Handling

If an agent detects missing information:

- Agent flags the issue
- Offers to switch back to fill gap
- Updates prior document
- Returns to continue

## Example Session

```markdown
You: Start new project

Claude: Starting Agent 1: Business Process Discovery.
        What problem led to this project?

You: [Answer questions for 10-15 minutes]

Claude: Agent 1 complete. Saved to agent_1_discovery.md.
        Ready for Agent 2?

You: Yes

Claude: Loading Agent 1 output... Found 5 phases.
        Starting Agent 2: Workflow Specification.
        [Continues automatically]
```

## Key Features

### Automatic File Management

- No manual copy/paste between agents
- Files saved to persistent outputs directory
- Each agent reads prerequisites automatically

### Gap Detection

- Agents identify missing information from prior work
- Can switch back to any agent to fix gaps
- Documents automatically updated

### Single Session Workflow

- Never need to start new conversations
- All context maintained throughout
- Can pause and resume anytime

### Validation Gates

Each agent checks:

- Prerequisites loaded successfully
- All required information gathered
- Ready to proceed to next agent

## Best Practices

1. **Answer thoroughly** - Better specs from complete answers
2. **Ask for clarification** - If agent question unclear
3. **Flag unknowns** - Better to note gaps than guess
4. **Review outputs** - Check files before proceeding
5. **Fix gaps immediately** - Don't defer to later

## Time Management

### Rush Mode (60-75 min)

- Brief answers
- Core features only
- Skip nice-to-haves

### Standard Mode (90-120 min)

- Complete answers
- All features covered
- Thorough specifications

### Comprehensive Mode (120-150 min)

- Detailed examples
- Edge cases explored
- Maximum specification depth

## Troubleshooting

### "Can't find Agent N output"

- Check `/mnt/user-data/outputs/` directory
- Run missing agent first
- Or manually provide document

### "Need to change earlier answer"

Say: "Switch to Agent N" and update

### "Agent asking redundant questions"

Say: "You have this from Agent N already"

### "Want to skip an agent"

Not recommended, but: "Skip to Agent N"
(Prerequisites still required)

## Output Quality

Each agent produces:

- **Agent 1**: 10-15 pages - Business context
- **Agent 2**: 30-80 pages - Detailed workflows
- **Agent 3**: 20-40 pages - Data architecture
- **Agent 4**: 25-50 pages - UI specifications
- **Agent 5**: 20-35 pages - System architecture
- **Agent 6**: 15-30 pages - Development plan
- **Agent 7**: 15-25 pages - Development guide
- **Agent 8**: 20-35 pages - Testing guide
- **Agent 9**: 20-35 pages - Deployment guide
- **Agent 10**: 20-35 pages - Operations guide

**Total**: 200-400 pages of complete specifications and guides

## After Completion

### Download Files

```markdown
Say: "Export all"
```

All 10 specification documents presented for download

### Use Specifications

Feed to:

- AI coding assistants (Claude, Cursor, etc.)
- Development teams
- Project managers
- Stakeholders for review

### Iterate

- Revisit any agent to refine
- Update documents as needed
- Re-run changed agents

## Advanced Usage

### Multiple Projects

Each chat session = one project
Files in outputs directory = current project
Start new chat for new project

### Branching

- Complete main specs
- Copy outputs directory
- Explore alternative approaches
- Compare results

### Incremental Approach

- Run Agents 1-2 first
- Get stakeholder approval
- Then complete 3-10

## Agent Details

### Agent 1: Business Process Discovery

**Focus**: Problem definition and boundaries
**Questions**: 15-20 rapid-fire questions
**Output**: Clear problem statement, stakeholders, phases
**Duration**: 10-15 minutes

### Agent 2: Workflow Specification

**Focus**: Step-by-step process details
**Questions**: Per-phase breakdown
**Output**: Complete workflow with forms, rules, permissions
**Duration**: 20-30 minutes

### Agent 3: Data Architecture

**Focus**: Data model design
**Questions**: Entity and relationship definition
**Output**: ERD, field specs, security model
**Duration**: 15-20 minutes

### Agent 4: UI/UX Specification

**Focus**: User interface design
**Questions**: Screen and interaction design
**Output**: Wireframes, components, accessibility
**Duration**: 15-20 minutes

### Agent 5: System Architecture

**Focus**: Technical infrastructure
**Questions**: Tech stack and deployment
**Output**: Architecture, hosting, costs
**Duration**: 15-20 minutes

### Agent 6: Development Roadmap

**Focus**: Project planning
**Questions**: MVP and timeline
**Output**: User stories, estimates, sprints
**Duration**: 15-20 minutes

### Agent 7: Development & Implementation

**Focus**: Development environment and coding
**Questions**: Setup, structure, workflow
**Output**: Development guide and standards
**Duration**: 15-20 minutes

### Agent 8: Testing & QA

**Focus**: Testing strategy and quality assurance
**Questions**: Test types, automation, QA process
**Output**: Testing guide and QA procedures
**Duration**: 15-20 minutes

### Agent 9: Deployment

**Focus**: Deployment procedures
**Questions**: Process, automation, rollback
**Output**: Deployment guide and runbook
**Duration**: 15-20 minutes

### Agent 10: Operations & Maintenance

**Focus**: Production operations
**Questions**: Monitoring, maintenance, scaling
**Output**: Operations guide and procedures
**Duration**: 15-20 minutes

## Success Criteria

Complete solution achieved when:

- ✓ All 10 agents executed
- ✓ All validation checklists passed
- ✓ Solution developed and tested
- ✓ Solution deployed to production
- ✓ Monitoring and operations configured
- ✓ System running and maintained

## Getting Help

If stuck:

- Say: "Status" - See where you are
- Say: "Help with Agent N" - Get agent guidance
- Review agent file from project knowledge base
- Check orchestrator_prompt.md for commands

## Ready to Begin?

```markdown
Say: "Start new project"
```

The orchestrator will guide you through the complete process.
