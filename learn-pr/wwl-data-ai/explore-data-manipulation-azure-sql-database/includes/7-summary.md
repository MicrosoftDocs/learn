In this module, you have learned about the capabilities of Azure SQL Database in importing data via external REST endpoints using the system-stored procedure `sp_invoke_external_rest_endpoint`. This feature calls HTTPS REST endpoints on supported service domains from SQL queries, including Azure Functions, Azure Logic Apps, and Azure App Service. Azure API Management can expose other APIs through an allowed endpoint. You also explored how Azure Functions, a serverless compute service, can automate data movement to Azure SQL Database. It supports multiple programming languages and integrates with GitHub Actions for automatic data updates.

One of the main takeaways from this module include understanding how to securely expose a desired REST service through Azure API Management. You learned how to implement secure API calls using `CREATE DATABASE SCOPED CREDENTIAL` with the `IDENTITY` parameter. Additionally, you discovered how Azure Functions can read data from an Azure SQL database and write data to it, and how an Azure SQL trigger can be set up to respond to changes in the SQL table. You also learned about other tools like SQL Data Sync, Azure Data Factory, and BACPAC files for data synchronization, orchestration, migration, and archiving. BACPAC exports don't replace database backups.

### Additional reading

- [Azure API Management documentation](/azure/api-management/api-management-key-concepts?azure-portal=true)
- [Azure SQL bindings for Azure Functions overview](/azure/azure-functions/functions-bindings-azure-sql?azure-portal=true)
- [What is Azure Data Factory?](/azure/data-factory/introduction?azure-portal=true)
- [Monitor Azure Functions](/azure/azure-functions/monitor-functions?azure-portal=true)
