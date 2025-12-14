# Quick Start: Using Cursor Features

Quick guide for using Cursor Plans, Composer, and Chat with the 10-Agent System.

## 🚀 Three Ways to Use This System

### Option 1: Chat (Interactive) ⭐ Recommended for First Time

**Best for**: Discovery, planning, and interactive interviews

1. Open Cursor Chat
2. Load orchestrator: Reference `_agents/orchestrator_prompt.md`
3. Say: **"Start new project"**
4. Follow agent interviews interactively
5. Outputs auto-saved to `outputs/` directory

**Time**: 2.5-3.5 hours for all 10 agents

### Option 2: Plans (Structured) ⭐ Recommended for Repeatable Workflows

**Best for**: Automated, repeatable execution

1. Open Cursor Plans (Cmd/Ctrl + Shift + P → "Plans")
2. Open `plans/master_orchestration.plan.md`
3. Copy to Cursor Plans
4. Execute step-by-step
5. Each agent phase runs automatically

**Time**: 2.5-3.5 hours for all 10 agents

### Option 3: Hybrid (Flexible) ⭐ Recommended for Complete Solutions

**Best for**: Full solution development

1. **Planning Phase** (Agents 1-6): Use Chat
2. **Implementation Phase** (Agents 7-8): Use Plans
3. **Code Generation**: Use Composer with templates
4. **Deployment Phase** (Agents 9-10): Use Plans

## 📋 Using Plans

### Quick Start with Plans

1. **Open Plans**: Cmd/Ctrl + Shift + P → "Plans"
2. **Load Template**: Open `plans/master_orchestration.plan.md`
3. **Copy to Plans**: Copy content to Cursor Plans
4. **Execute**: Run plan step-by-step

### Individual Agent Plans

Each agent has its own plan in `plans/`:
- `agent_1_discovery.plan.md`
- `agent_2_workflow.plan.md`
- ... (all 10 agents)

Use these for executing individual agents.

## 🎨 Using Composer

### After Agent 6 (Roadmap)

Use Composer to generate code:

1. **Open Composer**: Cmd/Ctrl + I
2. **Load Template**: Open `_templates/composer_implementation.md`
3. **Customize**: Fill in feature name
4. **Reference Outputs**: Ensure agent outputs exist in `outputs/`
5. **Generate**: Composer creates code from specifications

### Templates Available

- `_templates/composer_implementation.md` - Feature implementation
- `_templates/composer_deployment.md` - Deployment tasks
- `_templates/composer_testing.md` - Test implementation

## 💬 Using Chat

### With Orchestrator

1. **Open Chat**: Cmd/Ctrl + L
2. **Load Orchestrator**: Reference `_agents/orchestrator_prompt.md`
3. **Start**: Say "Start new project"
4. **Follow**: Answer agent questions
5. **Track**: Use "Status" to see progress

### Commands

- `"Start new project"` - Begin with Agent 1
- `"Run Agent N"` - Execute specific agent
- `"Status"` - Show progress
- `"Review Agent N"` - View output

## 🎯 Recommended Workflow

### For New Projects

1. **Start with Chat** (Agents 1-6)
   - Interactive discovery
   - Real-time guidance
   - Complete specifications

2. **Switch to Plans** (Agents 7-8)
   - Structured implementation
   - Automated workflows
   - Development and testing guides

3. **Use Composer** (Implementation)
   - Generate code from specs
   - Follow templates
   - Reference agent outputs

4. **Finish with Plans** (Agents 9-10)
   - Deployment procedures
   - Operations setup
   - Complete solution

## 📁 File Locations

### Agent Prompts
- `_agents/agent_N_[name]_prompt.md`

### Plan Templates
- `plans/agent_N_[name].plan.md`
- `plans/master_orchestration.plan.md`

### Composer Templates
- `_templates/composer_implementation.md`
- `_templates/composer_deployment.md`
- `_templates/composer_testing.md`

### Agent Outputs (Created During Execution)
- `outputs/agent_N_[name].md`

## ⚡ Quick Commands

### Chat Commands
```
Start new project
Run Agent 1
Status
Review Agent 1
Switch to Agent 2
```

### Plan Execution
```
1. Open plans/master_orchestration.plan.md
2. Copy to Cursor Plans
3. Execute sequentially
```

### Composer Usage
```
1. Open _templates/composer_implementation.md
2. Fill in feature name
3. Use in Composer (Cmd/Ctrl + I)
```

## 🎓 Next Steps

1. **Read**: [Cursor Integration Guide](CURSOR_INTEGRATION_GUIDE.md) for details
2. **Choose**: Your preferred workflow (Chat, Plans, or Hybrid)
3. **Start**: Begin with Agent 1
4. **Complete**: All 10 agents
5. **Deploy**: Your solution

---

**Ready?** Choose your workflow and start building!

