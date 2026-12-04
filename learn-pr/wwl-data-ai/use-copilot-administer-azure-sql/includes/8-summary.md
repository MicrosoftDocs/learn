This module covered three Copilot tools that accelerate existing DBA work — Copilot in Azure SQL Database, GitHub Copilot in SSMS and VS Code, and GitHub Copilot for IaC — and the validation practices that make them safe to use in production.

## Capabilities covered

Each tool addresses a different part of the DBA workflow:

- **Copilot in Azure SQL Database:** Contextual diagnostic assistance in the Azure portal. Use the response to guide investigation, then verify the evidence in Query Store or SSMS. Copilot doesn't directly query the database watcher data store.
- **GitHub Copilot in SSMS and VS Code:** T-SQL completion, generation, explanation, and troubleshooting. Schema awareness depends on the surface: VS Code inline completions don't read the connected schema; `@mssql` chat and MSSQL agent tools provide connected context. SSMS Agent mode is available from version 22.7, and VS Code Query Store performance tools retain preview status.
- **GitHub Copilot for DBA automation:** Draft Bicep, PowerShell, Azure CLI, and SQL Server Agent scripts from natural-language descriptions. Verify resource schemas, authentication, command availability, and target-platform support. SQL Server Agent isn't available in Azure SQL Database; use a supported alternative such as elastic jobs.
- **DBA validation gate:** Least-privilege review, performance baseline capture, security review (credentials, dynamic SQL, `NOLOCK`, `xp_cmdshell`), and a short list of outputs that always require extra scrutiny before production deployment.

These tools don't change what a DBA is responsible for. They change how fast you get from a question to a safe, deployable answer.

## Next steps

- For learners who want to go deeper on the AI query features themselves — `VECTOR_SEARCH`, RAG patterns, NL2SQL — see the developer-audience learning path [Implement AI capabilities in database solutions](/training/paths/implement-ai-capabilities-database-solutions?azure-portal=true). Those scenarios are outside the DBA's ownership boundary, but understanding them helps you have better conversations with the development teams you support.

Copilot makes you faster; your judgment makes the output safe.
