# Composer Template: Test Implementation

## Context Files

Reference these agent outputs for testing:

- `outputs/agent_8_testing.md` - Testing strategy and requirements
- `outputs/agent_6_roadmap.md` - User stories and acceptance criteria
- `outputs/agent_7_development.md` - Code structure and patterns

## Testing Task

Implement tests following `outputs/agent_8_testing.md` for **[FEATURE/MODULE]**:

### 1. Test Strategy

- Follow testing pyramid from `outputs/agent_8_testing.md`
- Meet coverage targets specified
- Use testing frameworks defined
- Follow test organization patterns

### 2. Unit Tests

- Test individual functions/components
- Follow patterns from `outputs/agent_8_testing.md`
- Use framework specified (Jest, Vitest, etc.)
- Meet coverage requirements
- Test error handling paths

### 3. Integration Tests

- Test component interactions
- Test API endpoints
- Test database operations
- Test external integrations
- Follow patterns from `outputs/agent_8_testing.md`

### 4. E2E Tests

- Test critical user journeys
- Follow paths from `outputs/agent_6_roadmap.md`
- Use framework specified (Playwright, Cypress, etc.)
- Test happy paths and error scenarios
- Follow patterns from `outputs/agent_8_testing.md`

### 5. Test Data

- Use test data strategy from `outputs/agent_8_testing.md`
- Create seed data as needed
- Mock external services
- Ensure test isolation

### 6. Test Execution

- Set up test automation
- Configure CI/CD integration
- Generate coverage reports
- Follow reporting requirements

## Test Implementation Steps

1. **Review Requirements**
   - Read `outputs/agent_8_testing.md` for strategy
   - Review acceptance criteria from `outputs/agent_6_roadmap.md`
   - Understand code structure from `outputs/agent_7_development.md`

2. **Set Up Test Framework**
   - Install testing dependencies
   - Configure test environment
   - Set up test utilities
   - Create test helpers

3. **Write Unit Tests**
   - Test business logic
   - Test utility functions
   - Test data transformations
   - Test error handling

4. **Write Integration Tests**
   - Test API endpoints
   - Test database operations
   - Test service integrations
   - Test authentication/authorization

5. **Write E2E Tests**
   - Test critical user flows
   - Test complete workflows
   - Test error scenarios
   - Test accessibility

6. **Verify Coverage**
   - Run coverage reports
   - Verify targets met
   - Identify gaps
   - Add missing tests

## Example Usage

```
Implement tests for user authentication feature:
1. Follow testing strategy from outputs/agent_8_testing.md
2. Write unit tests for auth service (Jest)
3. Add integration tests for login API endpoint
4. Create E2E test for login flow (Playwright)
5. Ensure 80%+ coverage per outputs/agent_8_testing.md
```

## Notes

- Always follow testing strategy from agent outputs
- Meet coverage requirements
- Test both happy paths and error scenarios
- Ensure tests are maintainable
- Keep tests fast and independent
