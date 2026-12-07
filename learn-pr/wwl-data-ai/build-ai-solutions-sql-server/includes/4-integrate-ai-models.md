
[SQL Server 2025](/sql/sql-server/what-s-new-in-sql-server-2025?azure-portal=true) provides native support for connecting to external AI models and services directly from [T-SQL](/sql/t-sql/language-reference?azure-portal=true). This integration eliminates the complexity of managing separate infrastructure while maintaining enterprise-grade security and compliance standards.

You can call models from [Azure OpenAI](/azure/ai-services/openai/overview?azure-portal=true) or other supported REST endpoints, or use local [ONNX](/sql/machine-learning/sql-server-machine-learning-services?azure-portal=true) embedding models. External REST calls send the input data to the configured endpoint. Review its trust, privacy, and network requirements before sending sensitive data.

## Connect to external AI models using REST APIs

SQL Server 2025 introduces the [`sp_invoke_external_rest_endpoint`](/sql/relational-databases/system-stored-procedures/sp-invoke-external-rest-endpoint-transact-sql) system stored procedure for SQL Server to enable integration with AI services. This capability allows you to call REST APIs directly from T-SQL for integrating with AI services like [Azure OpenAI](/azure/ai-services/openai/overview?azure-portal=true), [Microsoft Foundry](/azure/foundry/what-is-foundry?azure-portal=true), and custom AI endpoints without leaving the database context.

### Invoke REST endpoints for AI inference

External REST invocation is disabled by default. An administrator must enable it before running these examples:

```sql
EXEC sp_configure 'external rest endpoint enabled', 1;
RECONFIGURE;
```

Before creating a credential with a secret, create a database master key if the database doesn't already have one. Create the credential shown in the next section before executing the REST call.

The basic pattern for calling an external AI service involves constructing a JSON payload and sending it to a REST endpoint:

```sql
DECLARE @url NVARCHAR(4000) = N'https://myopenai.openai.azure.com/openai/deployments/text-embedding-ada-002/embeddings?api-version=2023-05-15';
DECLARE @payload NVARCHAR(MAX) = JSON_OBJECT('input': N'SQL Server 2025 AI capabilities');
DECLARE @response NVARCHAR(MAX);
DECLARE @ret INT;

EXEC @ret = sp_invoke_external_rest_endpoint
    @url = @url,
    @method = 'POST',
    @credential = [https://myopenai.openai.azure.com/],
    @payload = @payload,
    @response = @response OUTPUT;

-- Extract the embedding from the response
DECLARE @embedding VECTOR(1536) = JSON_QUERY(@response, '$.result.data[0].embedding');
SELECT @embedding AS generated_embedding;
```

This code sends a text string to Azure OpenAI's embedding endpoint and retrieves a [vector](/sql/t-sql/data-types/vector-data-type?azure-portal=true) embedding. The `sp_invoke_external_rest_endpoint` procedure handles authentication using a [database-scoped credential](/sql/t-sql/statements/create-database-scoped-credential-transact-sql?azure-portal=true), executes the HTTP request, and returns the response as JSON. The embedding is then extracted using `JSON_QUERY` and cast to the vector data type for storage or further processing.

### Use database credentials securely

To call external services securely, you can create [database-scoped credentials](/sql/t-sql/statements/create-database-scoped-credential-transact-sql?azure-portal=true) that store authentication information:

```sql
-- Create a credential for Azure OpenAI
CREATE DATABASE SCOPED CREDENTIAL [https://myopenai.openai.azure.com/]
WITH IDENTITY = 'HTTPEndpointHeaders',
SECRET = '{"api-key":"your-api-key-here"}';
```

This credential stores the API key securely within SQL Server and can be referenced in REST endpoint calls. The credential is encrypted and only accessible to authorized users, ensuring that sensitive authentication information isn't exposed in application code.

## Manage external AI models with `CREATE EXTERNAL MODEL`

SQL Server 2025 introduces new syntax for managing AI model definitions directly in the database. The [`CREATE EXTERNAL MODEL`](/sql/t-sql/statements/create-external-model-transact-sql?azure-portal=true) statement allows you to define model endpoints, authentication methods, and purposes in a centralized, reusable way.

### Define external model objects

Create an external model object to encapsulate the connection details for an AI service:

```sql
CREATE EXTERNAL MODEL Ada2Embeddings
WITH (
    LOCATION = 'https://myopenai.openai.azure.com/openai/deployments/text-embedding-ada-002/embeddings?api-version=2023-05-15',
    API_FORMAT = 'Azure OpenAI',
    MODEL_TYPE = EMBEDDINGS,
    MODEL = 'text-embedding-ada-002',
    CREDENTIAL = [https://myopenai.openai.azure.com/]
);
```

This creates a reusable model definition named `Ada2Embeddings` that points to an Azure OpenAI embedding model. By defining the model once, you can use it throughout your database without repeating connection details, making maintenance easier and reducing the risk of configuration errors.

### Generate embeddings using external models

Once an external model is defined, you can use it with the [`AI_GENERATE_EMBEDDINGS`](/sql/t-sql/functions/ai-generate-embeddings-transact-sql?azure-portal=true) function:

```sql
DECLARE @text NVARCHAR(MAX) = N'SQL Server 2025 enables AI-powered applications';
DECLARE @embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@text USE MODEL Ada2Embeddings);

INSERT INTO documents (title, content, embedding)
VALUES (N'Getting Started', @text, @embedding);
```

This code generates an [embedding](/azure/ai-services/openai/concepts/understand-embeddings?azure-portal=true) for the provided text using the Ada2Embeddings model and stores it in the documents table. The `AI_GENERATE_EMBEDDINGS` function abstracts the complexity of making REST calls and parsing responses, providing a simple, SQL-native way to generate embeddings.

### Modify and remove external models

You can update or remove external model definitions as your requirements change:

```sql
-- Alter an existing external model
ALTER EXTERNAL MODEL Ada2Embeddings
SET (
    LOCATION = 'https://myopenai.openai.azure.com/openai/deployments/text-embedding-ada-002/embeddings?api-version=2024-02-01'
);

-- Drop an external model when no longer needed
DROP EXTERNAL MODEL Ada2Embeddings;
```

The `ALTER EXTERNAL MODEL` statement allows you to update model configurations without recreating dependent objects. When a model is no longer needed, `DROP EXTERNAL MODEL` removes the definition cleanly from the database.

## Implement secure authentication patterns

When integrating with external services, SQL Server 2025 provides multiple authentication mechanisms to ensure secure, compliant access to AI services.

### Use managed identities with Microsoft Entra

[Managed identities](/entra/identity/managed-identities-azure-resources/overview?azure-portal=true) eliminate the need to store credentials by using Azure's identity infrastructure. With [SQL Server enabled by Azure Arc](/sql/sql-server/azure-arc/overview?azure-portal=true), you can use managed identities for both inbound and outbound connections:

For this alternative, configure the instance's managed identity first and grant it access to the Azure OpenAI resource. In SQL Server 2025, enable server-scoped identity use in database credentials:

```sql
EXEC sp_configure 'allow server scoped db credentials', 1;
RECONFIGURE;

-- Use a URL-scoped credential and specify the token resource
CREATE DATABASE SCOPED CREDENTIAL [https://myopenai.openai.azure.com/openai]
WITH IDENTITY = 'Managed Identity',
SECRET = '{"resourceid":"https://cognitiveservices.azure.com"}';

-- Use the managed identity credential with external models
CREATE EXTERNAL MODEL SecureEmbeddingModel
WITH (
    LOCATION = 'https://myopenai.openai.azure.com/openai/deployments/text-embedding-ada-002/embeddings?api-version=2023-05-15',
    API_FORMAT = 'Azure OpenAI',
    MODEL_TYPE = EMBEDDINGS,
    MODEL = 'text-embedding-ada-002',
    CREDENTIAL = [https://myopenai.openai.azure.com/openai]
);
```

This approach uses the managed identity assigned to your SQL Server instance for authentication, eliminating the need to manage API keys or passwords. The Azure platform handles credential rotation and access management, reducing security risks and administrative overhead.

## Integrate with Foundry Tools

SQL Server 2025 integrates with the full suite of [Foundry Tools](/azure/ai-services/what-are-ai-services?azure-portal=true), enabling AI scenarios directly from your database.

### Connect to Azure OpenAI

Replace sample hostnames and deployment names with resources you provision. The `gpt-4` path segment in these examples is a deployment name; use the name of your deployed chat-completion model.

[Azure OpenAI](/azure/ai-services/openai/overview?azure-portal=true) provides access to language models like GPT-4, GPT-3.5, and embedding models. For chat completion calls, use `sp_invoke_external_rest_endpoint` directly — `CREATE EXTERNAL MODEL` only supports embedding endpoints:

```sql
-- Use GPT-4 for text generation via REST endpoint
DECLARE @prompt NVARCHAR(MAX) = JSON_OBJECT(
    'messages': JSON_ARRAY(
        JSON_OBJECT('role': 'system', 'content': 'You are a helpful assistant'),
        JSON_OBJECT('role': 'user', 'content': 'Explain vector search in simple terms')
    )
);
DECLARE @response NVARCHAR(MAX);

EXEC sp_invoke_external_rest_endpoint
    @url = N'https://myopenai.openai.azure.com/openai/deployments/gpt-4/chat/completions?api-version=2024-10-21',
    @method = 'POST',
    @credential = [https://myopenai.openai.azure.com/],
    @payload = @prompt,
    @response = @response OUTPUT;

SELECT JSON_VALUE(@response, '$.result.choices[0].message.content') AS ai_response;
```

This example demonstrates calling the Azure OpenAI chat completion API. The response is parsed using JSON functions to extract the AI-generated text, which can then be used in your application logic or stored for later use.

### Use Microsoft Foundry

[Microsoft Foundry](/azure/foundry/what-is-foundry?azure-portal=true) provides a comprehensive platform for building, training, and deploying custom AI models that address specific business requirements beyond what general-purpose models can offer. While Azure OpenAI provides access to pretrained models like GPT-4 and text-embedding-ada-002, Microsoft Foundry enables you to create specialized models trained on your proprietary data, industry-specific terminology, and unique use cases.

The integration between SQL Server 2025 and Microsoft Foundry lets you call domain-specific models from T-SQL without maintaining a separate analytical database. Request data is still sent to the model endpoint. For example, you might train a custom classification model to categorize customer support tickets based on your company's specific products and services, or create a sentiment analysis model tuned to your industry's language patterns. Use `CREATE EXTERNAL MODEL` only for supported embedding endpoints. For classification or other inference tasks, use `sp_invoke_external_rest_endpoint` with the deployed endpoint's request and response schema.

```sql
-- Call a custom classification model deployed in Microsoft Foundry
-- Replace the URL, credential, payload, and response paths with your deployed model's contract
DECLARE @input_text NVARCHAR(MAX) = N'Customer reports slow query performance in production database';
DECLARE @request NVARCHAR(MAX) = JSON_OBJECT('input': @input_text);
DECLARE @response NVARCHAR(MAX);

EXEC sp_invoke_external_rest_endpoint
    @url = N'https://<custom-model-host>/<scoring-path>',
    @method = 'POST',
    @credential = [https://<custom-model-host>/],
    @payload = @request,
    @response = @response OUTPUT;

-- Extract classification result
SELECT JSON_VALUE(@response, '$.result.category') AS ticket_category,
       JSON_VALUE(@response, '$.result.priority') AS priority_level;
```

This approach enables you to maintain a single source of truth for your data in SQL Server while using AI capabilities that understand your specific business context. The benefit extends beyond technical convenience: by keeping your data in SQL Server and calling AI models through secure API endpoints, you maintain full control over data governance, compliance, and access policies. The request input leaves the database when you call an external model. Only send data that the endpoint is authorized to process.

## Deploy ONNX models

[Open Neural Network Exchange (ONNX)](https://onnx.ai?azure-portal=true) is an open standard for representing machine learning models. SQL Server 2025 supports ONNX runtime, enabling you to deploy custom models locally.

### Use ONNX runtime for local inference

Local ONNX embedding inference is a preview capability on Windows. It requires SQL Server Machine Learning Services, the ONNX Runtime and tokenization libraries, and appropriate directory permissions. Follow the [local ONNX setup instructions](/sql/t-sql/statements/create-external-model-transact-sql#example-with-onnx-runtime-running-locally) and enable the required options:

```sql
ALTER DATABASE SCOPED CONFIGURATION SET PREVIEW_FEATURES = ON;
EXEC sp_configure 'external AI runtimes enabled', 1;
RECONFIGURE;

-- Reference a local embedding model
CREATE EXTERNAL MODEL LocalEmbeddingModel
WITH (
    LOCATION = 'C:\Models\embedding_model',
    API_FORMAT = 'ONNX Runtime',
    MODEL_TYPE = EMBEDDINGS,
    MODEL = 'embedding-model',
    PARAMETERS = '{"valid":"JSON"}',
    LOCAL_RUNTIME_PATH = 'C:\onnx_runtime\'
);
```

This approach suits scenarios where you need low-latency inference, want to avoid external network calls, or have compliance requirements that prevent data from leaving your infrastructure. The `LOCATION` should point to the directory containing the model.onnx and tokenizer.json files, while `LOCAL_RUNTIME_PATH` points to the directory containing the ONNX runtime DLL files. The `PARAMETERS` placeholder is required in SQL Server 2025.

## Apply security best practices

When integrating AI services with SQL Server, follow these security guidelines:

### Control access with permissions

Grant permissions to external model objects carefully:

```sql
-- Grant permission to use an external model
GRANT EXECUTE ON EXTERNAL MODEL::Ada2Embeddings TO AIApplicationUser;

-- Revoke permissions when no longer needed
REVOKE EXECUTE ON EXTERNAL MODEL::Ada2Embeddings FROM AIApplicationUser;
```

These statements control which users and roles can use specific external models, enabling fine-grained access control over AI capabilities.

### Enable auditing and monitoring

Track AI operations for compliance and troubleshooting:

```sql
-- Create an audit specification for external REST endpoint calls
CREATE SERVER AUDIT SPECIFICATION TrackAIOperations
FOR SERVER AUDIT [MyServerAudit]
ADD (DATABASE_OBJECT_ACCESS_GROUP);
```

Configure and enable the server audit and its specification, then verify which model and endpoint operations it captures. Use appropriate Extended Events or application telemetry for additional coverage rather than assuming this action group records every REST call.

By implementing these secure integration patterns, you can deploy AI-powered solutions with SQL Server 2025 that meet enterprise security, compliance, and governance requirements.
