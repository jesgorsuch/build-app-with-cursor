# Plan: Agent 2 - Workflow Specification

## Objective
Transform high-level phases into detailed step-by-step workflow specifications.

## Prerequisites
- [ ] Agent 1 output exists: `outputs/agent_1_discovery.md`
- [ ] Agent prompt available at `_agents/agent_2_workflow_prompt.md`
- [ ] Readiness from Agent 1 confirmed

## Steps

### Step 1: Load Prerequisites
- Read `_agents/agent_2_workflow_prompt.md` for agent role
- Read `outputs/agent_1_discovery.md` to understand phases
- Identify all phases from Agent 1 output

### Step 2: Conduct Workflow Interview
For EACH phase from Agent 1:
- Step Enumeration (3-5 min per phase)
- Step Details (inputs, outputs, rules)
- Form Field Specifications
- Business Rules & Validations
- Permissions & Access Control
- Notifications & Communications
- Error Handling

### Step 3: Generate Workflow Document
Create comprehensive specification including:
- Workflow Overview
- Phase-by-Phase Breakdown
- Step Details with Inputs/Outputs
- Form Specifications
- Business Rules
- Permission Matrix
- Notification Rules
- Error Handling
- Data Flow Diagrams
- Readiness Checklist

### Step 4: Save Output
- Save to `outputs/agent_2_workflow.md`
- Use `write` tool
- Verify file was created

### Step 5: Verify Readiness
- Check readiness checklist
- Confirm "Ready for Agent 3: YES"
- Ensure all phases detailed

## Success Criteria
- [ ] Workflow document generated
- [ ] File saved to `outputs/agent_2_workflow.md`
- [ ] All phases from Agent 1 detailed
- [ ] All steps specified with inputs/outputs
- [ ] Business rules documented
- [ ] Readiness for Agent 3 confirmed

## Next Steps
Proceed to Agent 3: Data Architecture

## Notes
- Duration: 20-30 minutes
- Output: 30-80 pages
- Critical: Detail every step before proceeding

