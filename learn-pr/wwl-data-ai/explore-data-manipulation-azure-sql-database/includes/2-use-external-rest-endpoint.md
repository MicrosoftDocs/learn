Azure SQL Database enables you to import data using an external REST endpoint through the system-stored procedure [`sp_invoke_external_rest_endpoint`](/sql/relational-databases/system-stored-procedures/sp-invoke-external-rest-endpoint-transact-sql?azure-portal=true). You can call HTTPS REST endpoints on the supported service domains directly from your SQL queries, making it possible to integrate with services including Azure Functions, Azure Logic Apps, and Azure App Service.

Also, if you want to invoke a REST service that isn't within the allowed list, you can use [Azure API Management](/azure/api-management/api-management-key-concepts?azure-portal=true) to securely expose the desired service and make it available to `sp_invoke_external_rest_endpoint`.

## Explore API usage

Let's explore some of the key use cases and scenarios where this functionality can be beneficial.

- **Data processing with Azure Functions:** You can use `sp_invoke_external_rest_endpoint` to call an Azure Function that processes data. For example, you might send a batch of data to an Azure Function for complex calculations or transformations, and then store the results back in your database.

- **Integration with Foundry Tools:** You can call Foundry Tools APIs to perform tasks such as sentiment analysis, image recognition, or language translation. For instance, you might send text data to the Azure AI Language API to analyze customer feedback and store the sentiment scores in your database.

- **Event-driven workflows:** Use `sp_invoke_external_rest_endpoint` to trigger workflows in Logic Apps or Power Automate. This can be useful for automating business processes, such as sending notifications or updating records in other systems based on changes in your database.

- **Data enrichment:** Enrich your data by calling external APIs. For example, you might call a REST API to get additional information about a product or customer and then store the data in your database.

- **API Management:** Use `sp_invoke_external_rest_endpoint` to interact with APIs managed by [Azure API Management](/azure/api-management/api-management-key-concepts?azure-portal=true). This allows you to use existing APIs for various functionalities without having to write complex integration code.

## Implement secure API calls

REST endpoints often require authentication, which can be done via key-value pairs in the query string or HTTP headers. You can securely store this data using `CREATE DATABASE SCOPED CREDENTIAL` with the `IDENTITY` parameter specifying how to pass the authentication data. The `IDENTITY` parameter supports four options: *HTTPEndpointHeaders*, *HTTPEndpointQueryString*, *Managed Identity*, and *Shared Access Signature* (SAS).

The created database-scoped credential can be used via the `@credential` parameter in the `sp_invoke_external_rest_endpoint` stored procedure. For header and query-string credentials, provide the authentication information through the `SECRET` parameter in flat JSON format. Managed identity authentication doesn't require a stored secret.

```sql
CREATE DATABASE SCOPED CREDENTIAL [https://<your-function-app>.azurewebsites.net/api/]
WITH IDENTITY = 'HTTPEndpointHeaders', SECRET = '{"x-functions-key":"<your-function-key>"}';
```

## Invoke REST endpoint

Consider an Azure Function that returns weather information as `{"city":"Seattle","temperature":18,"weatherCondition":"Cloudy"}`. The function can call an external weather service on your behalf. You already have a `WeatherData` table in Azure SQL Database with `City`, `Temperature`, `Condition`, and `Timestamp` columns.

After you deploy the function and create the credential from the previous example with its function key, use `sp_invoke_external_rest_endpoint` to call it and insert the data into your table. The procedure wraps the endpoint's JSON body in the `result` property of its response.

```sql
DECLARE @response NVARCHAR(MAX);
EXEC sys.sp_invoke_external_rest_endpoint
    @method = 'GET',
    @url = N'https://<your-function-app>.azurewebsites.net/api/weather?city=Seattle',
    @credential = [https://<your-function-app>.azurewebsites.net/api/],
    @response = @response OUTPUT;

INSERT INTO WeatherData (City, Temperature, Condition, Timestamp)
SELECT 
    JSON_VALUE(@response, '$.result.city'),
    JSON_VALUE(@response, '$.result.temperature'),
    JSON_VALUE(@response, '$.result.weatherCondition'),
    GETDATE();
```

When considering the use of REST endpoints, ensure that the endpoints you're calling are secure and that any sensitive data is handled appropriately. Be mindful of the performance implications of frequent API calls, especially when dealing with large datasets or high-frequency updates. Also, implement error handling to manage potential issues with API calls, such as timeouts or invalid responses.