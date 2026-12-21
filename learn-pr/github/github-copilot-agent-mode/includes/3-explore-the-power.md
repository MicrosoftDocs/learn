GitHub Copilot Agent Mode can help with multi-step coding tasks by using workspace context and available tools. The examples below illustrate possible workflows; the actions an agent takes depend on the task, IDE, and permissions.

## Autonomous operation

Copilot Agent Mode independently analyzes coding requests, dynamically identifies relevant files, determines appropriate terminal commands, and implements comprehensive solutions without explicit step-by-step instructions.

### Example

**Task:** Create a new REST API endpoint.

Agent Mode might:

- Identify relevant files.
- Propose or make changes to an API route and its tests.
- Suggest a dependency installation command; whether it can run the command depends on available tools and permissions.

Review the proposed changes and any commands before accepting or running them.

## Handling complex, multi-step tasks

For a multi-step task, Agent Mode can propose changes across files. Review the approach and validate the result.

### Multi-step task example

**Task:** Integrate a new database into an existing application.

Agent Mode might propose or make changes such as:

1. Updates dependencies (`npm install mongoose`)
2. Generates database connection logic (`database.js`)
3. Modifies environment configuration (`.env`)
4. Creates relevant data model definitions (`models/userModel.js`)
5. Writes associated automated tests (`tests/userModel.test.js`)

Whether it runs commands or makes each change depends on the available tools and permissions.

## Planning and revising a multi-step task

Agent Mode can draft and revise code as part of a task. Review the changes and run appropriate tests before using them.

### Draft-review-accept workflow

Consider how Agent Mode handles feature development through an integrated approach:

**Scenario:** Adding user authentication to an application

1. **Draft phase:** Agent Mode analyzes the requirements and generates:
   - Authentication middleware (`middleware/auth.js`)
   - User login routes (`routes/auth.js`)
   - Password hashing utilities (`utils/password.js`)
   - Basic frontend login form (`views/login.html`)

2. **Review phase:** The developer asks Agent Mode to review the draft. It may identify potential issues, suggest improvements, or propose tests; its review can miss defects.

3. **Validate phase:** The developer reviews the changes, checks security-sensitive code, and runs relevant tests before deciding whether to use the implementation.

This workflow can help organize a feature task, but it doesn't replace code review or guarantee production readiness.

> [!NOTE]
> Agent mode can make multiple model calls during a task. AI credit usage depends on the model and tokens used.
> For more details, see [GitHub Copilot billing](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/billing).

### Creating a project foundation

Agent Mode can help create or update project setup files. For example, it might suggest:

**Scenario:** Setting up a new microservice

- Project structure with standard directories (`src/`, `tests/`, `config/`)
- Package configuration (`package.json`, `Dockerfile`, `.gitignore`)
- Testing framework setup (`jest.config.js`, sample test files)
- CI/CD pipeline configuration (`.github/workflows/test.yml`)
- Environment configuration templates (`.env.example`, `config/default.js`)
- Basic monitoring and logging setup (`utils/logger.js`, health check endpoints)

Treat generated setup as a starting point. Check it against the project's requirements, implement any missing business logic, and validate integrations and workflows.

### Choosing a model for complex tasks

When your plan and IDE let you choose a more capable model, it may help with analysis tasks such as:

- Comparing trade-offs between implementation approaches.
- Tracing how a change might affect multiple components.
- Suggesting performance improvements or security checks.

> [!NOTE]
> More capable models may consume more AI credits.
> For more details, see [GitHub Copilot billing](https://docs.github.com/en/copilot/concepts/billing-and-usage/individuals/billing).

## Using tools and project context

Agent Mode can use available project files, dependencies, and prior actions as context. The amount and relevance of that context vary by environment and task.

### Example: Working with a React app

**Task:** Check a React app's build configuration.

Agent Mode might:

- Inspect `package.json` and identify relevant build scripts.
- Suggest or run a build command if the tools and permissions allow it.
- Propose changes to the existing configuration.

Clear requirements and relevant context can improve suggestions, but don't ensure correctness.

## Iterating with available tool results

Agent Mode can use tool results, such as test output, to revise its suggestions. It may not detect or fix every error, so inspect the changes and validate them independently.

### Example

**Issue:** Generated unit tests initially fail due to a syntax error.

**Agent Mode autonomously:**

- Analyzes the failure output
- Proposes a correction
- Runs the tests again if it has permission and the required tools

Passing tests are useful evidence, but do not by themselves prove that a change is correct.

## Ensuring user control and oversight

Agent Mode provides opportunities to review and steer its work. Available approvals and controls depend on the IDE and tool permissions; inspect changes before accepting or running commands.

### Developer control example

**Situation:** Agent Mode proposes extensive changes to authentication logic.

**Developer can:**

- Inspect the proposed changes in the IDE.
- Ask for revisions before accepting changes.
- Run tests and revise or undo changes as needed.

Developer review remains essential for project standards and important decisions.

## Limitations and practical considerations

While powerful, Agent Mode does have limitations. It may struggle with specialized domain logic, nuanced business rules, or when critical project context is missing.

### Limitation example

**Limitation:** Poorly documented custom business logic.

**Possible outcomes:**

- Less accurate or incomplete solutions
- Increased need for manual review and intervention

Understanding these limitations helps developers set realistic expectations and provide clearer context to maximize results.

Agent Mode can assist with multi-step development tasks, but results depend on the task, available context, and permissions. Review and test changes before relying on them.
