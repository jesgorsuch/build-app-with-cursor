# Cursor Integration Guide

This guide explains how to leverage Cursor's Plans, Composer, Chat, and other features with the 10-Agent Solution Development System.

## 🎯 Overview

Cursor provides powerful features that complement the agent system:

- **Plans**: Multi-step execution for each agent phase
- **Composer**: Code generation from specifications
- **Chat**: Interactive agent interviews
- **Rules**: Project-specific guidance
- **Context Files**: Directory awareness

## 📋 Using Plans with Agents

### Creating Agent Plans

Plans provide structured, repeatable workflows for each agent phase. Each plan:

1. Loads the agent prompt
2. Checks prerequisites
3. Conducts the interview
4. Generates and saves output

### Plan Structure

Each agent plan follows this structure:

```markdown
Plan: Agent N - [Name]
├── Prerequisites Check
├── Load Agent Prompt
├── Load Prior Outputs
├── Conduct Interview
├── Generate Output
└── Save and Verify
```

### Using Plans

1. **Open Cursor Plans** (Cmd/Ctrl + Shift + P → "Plans")
2. **Create New Plan** for each agent phase
3. **Reference agent prompt files** from `_agents/`
4. **Include file operations** (read/save)
5. **Execute sequentially** through all 10 agents

### Example: Agent 1 Discovery Plan

```markdown
Plan: Run Agent 1 - Discovery
1. Read _agents/agent_1_discovery_prompt.md
2. Check if outputs/ directory exists (list_dir)
3. Conduct discovery interview (interactive)
4. Generate discovery document
5. Save to outputs/agent_1_discovery.md
6. Verify readiness for Agent 2
```

## 🎨 Using Composer for Implementation

### After Agent 6 (Roadmap)

Once you have the development roadmap, use Composer to generate code:

**Composer Prompt Template:**

```markdown
Based on outputs/agent_6_roadmap.md, implement the Sprint 0 setup tasks:
1. Initialize project structure from outputs/agent_5_architecture.md
2. Set up development environment from outputs/agent_7_development.md
3. Create initial code structure following patterns in outputs/agent_7_development.md
4. Set up testing framework from outputs/agent_8_testing.md
```

### After Agent 7 (Development)

Use Composer for actual feature implementation:

**Composer Prompt:**

```markdown
Implement the features defined in outputs/agent_6_roadmap.md following:
- Code structure from outputs/agent_7_development.md
- Architecture from outputs/agent_5_architecture.md
- Data model from outputs/agent_3_data.md
- UI specifications from outputs/agent_4_uiux.md
```

### Composer Best Practices

1. **Reference Multiple Outputs**: Always reference relevant agent outputs
2. **Follow Structure**: Use agent_7_development.md for code organization
3. **Include Tests**: Reference agent_8_testing.md for test requirements
4. **Iterative Development**: Implement one feature at a time

## 💬 Using Chat for Agent Interviews

### Interactive Agent Workflow

1. **Load Orchestrator**: Reference `_agents/orchestrator_prompt.md`
2. **Start Project**: Say "Start new project"
3. **Follow Interviews**: Each agent conducts structured interview
4. **Auto-Save**: Outputs saved automatically to `outputs/`
5. **Progress Tracking**: Check status with "Status" command

### Chat Commands

- `"Start new project"` - Begin with Agent 1
- `"Run Agent N"` - Execute specific agent (1-10)
- `"Status"` - Show completed agents and next step
- `"Review Agent N"` - View saved output
- `"Switch to Agent N"` - Jump to different agent

## 🔧 Enhanced .cursorrules Integration

The `.cursorrules` file provides project-specific guidance:

### Key Rules

1. **Agent System Rules**: Automatically assume agent role when context includes agent prompts
2. **File Management**: Always check `outputs/` directory, use proper naming
3. **Agent Workflow**: Follow structured 6-step process
4. **Plans Integration**: Reference agent prompt files in Plans
5. **Composer Integration**: Use agent outputs for code generation

## 📁 Directory Structure

```markdown
build-app/
├── _agents/              # Agent prompts
├── outputs/              # Agent outputs (created during execution)
├── plans/                # Plan templates
├── _templates/           # Composer templates
└── code/                 # Generated code
```

## 🚀 Workflow Options

### Option A: Chat-Based (Interactive)

**Best for**: Initial discovery and planning phases

- Use Chat with orchestrator prompt
- Interactive interviews
- Real-time guidance
- Manual file operations

### Option B: Plans-Based (Structured)

**Best for**: Repeatable, automated workflows

- Create Plans for each agent
- Execute Plans sequentially
- Automated file operations
- Better progress tracking

### Option C: Hybrid Approach (Recommended)

**Best for**: Complete solution development

- Chat for interviews (Agents 1-6)
- Plans for implementation (Agents 7-10)
- Composer for code generation
- Chat for troubleshooting

## 📝 Plan Templates

Plan templates are available in `plans/` directory:

- `agent_1_discovery.plan.md`
- `agent_2_workflow.plan.md`
- ... (all 10 agents)
- `master_orchestration.plan.md`

### Using Plan Templates

1. Open plan template from `plans/` directory
2. Copy to Cursor Plans
3. Customize for your project
4. Execute step-by-step

## 🎨 Composer Templates

Composer templates are in `_templates/` directory:

- `composer_implementation.md` - For feature implementation
- `composer_deployment.md` - For deployment tasks
- `composer_testing.md` - For test implementation

### Using Composer Templates

1. Open template from `_templates/`
2. Fill in specific feature/task
3. Reference relevant agent outputs
4. Use in Composer

## 🔄 Complete Workflow Example

### Phase 1: Planning (Agents 1-6)

```markdown
1. Open Chat
2. Load orchestrator: "Start new project"
3. Complete Agents 1-6 via Chat interviews
4. Review outputs in outputs/ directory
```

### Phase 2: Implementation (Agents 7-8)

```markdown
1. Open Composer
2. Use composer_implementation.md template
3. Reference outputs/agent_6_roadmap.md
4. Generate code following agent_7_development.md
5. Add tests per agent_8_testing.md
```

### Phase 3: Deployment (Agents 9-10)

```markdown
1. Use Plans for deployment (agent_9_deployment.plan.md)
2. Follow deployment guide from outputs/agent_9_deployment.md
3. Set up operations per outputs/agent_10_operations.md
```

## 🎯 Best Practices

### Plans

- Create Plans for repeatable workflows
- Reference agent prompt files
- Include file operations
- Track progress through steps

### Composer

- Always reference agent outputs
- Follow code structure from agent_7_development.md
- Include tests from agent_8_testing.md
- Implement incrementally

### Chat

- Use orchestrator for coordination
- Follow agent interview structure
- Save outputs automatically
- Track readiness checkpoints

### File Management

- Always check `outputs/` before starting
- Use proper naming: `agent_N_[name].md`
- Load prior outputs automatically
- Save new outputs immediately

## 🐛 Troubleshooting

### Plans Not Executing

- Check file paths are correct
- Verify agent prompts exist
- Ensure outputs directory accessible

### Composer Not Generating Code

- Verify agent outputs exist
- Check references to output files
- Ensure specifications are complete

### Chat Agent Not Loading

- Verify orchestrator prompt exists
- Check .cursorrules configuration
- Ensure agent prompts are accessible

## 📚 Additional Resources

- **Master Guide**: `_agents/master_guide.md`
- **Quick Reference**: `_agents/quick_reference.md`
- **Project Instructions**: `_agents/PROJECT_INSTRUCTIONS.md`
- **Orchestrator**: `_agents/orchestrator_prompt.md`

## 🎉 Getting Started

1. **Review this guide** to understand integration options
2. **Choose workflow** (Chat, Plans, or Hybrid)
3. **Start with Agent 1** using your chosen method
4. **Progress through all 10 agents**
5. **Use Composer** for implementation
6. **Deploy and operate** your solution

---

**Ready to start?** Choose your workflow and begin with Agent 1!
