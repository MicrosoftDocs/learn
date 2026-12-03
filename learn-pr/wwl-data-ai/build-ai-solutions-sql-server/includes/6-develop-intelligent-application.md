Building production-ready AI applications requires more than just AI capabilities—it requires an approach that encompasses real-time data streaming, natural language interfaces, developer productivity tools, and cloud integration. [SQL Server 2025](/sql/sql-server/what-s-new-in-sql-server-2025?azure-portal=true) provides a platform for developing applications that scale from on-premises deployments to cloud-native architectures.

This integrated approach means you can build AI applications using tools and frameworks while using enterprise features for security, performance, and reliability. Whether you're building real-time recommendation engines, conversational AI assistants, or analytical dashboards powered by AI insights, SQL Server 2025 provides the foundation you need.

## Build conversational AI interfaces

Natural language interfaces make enterprise data accessible to users without requiring SQL knowledge or technical expertise.

### Design conversational query patterns

Conversational query patterns enable users to ask questions in natural language and receive data-driven answers by translating their queries into SQL using AI models like [GPT-4](/azure/ai-services/openai/concepts/models?azure-portal=true).

Implement natural language to SQL (NL2SQL) capabilities:

```sql
-- Create a stored procedure that interprets natural language queries
CREATE PROCEDURE sp_ConversationalQuery
    @user_question NVARCHAR(MAX),
    @context NVARCHAR(MAX) OUTPUT,
    @sql_query NVARCHAR(MAX) OUTPUT
AS
BEGIN
    -- Build a prompt for the AI model to generate SQL
    DECLARE @prompt NVARCHAR(MAX) = CONCAT(
        'You are a SQL expert. Given the following database schema and user question, generate a SQL query.',
        CHAR(10), CHAR(10),
        'Schema:', CHAR(10),
        'products (product_id INT, product_name NVARCHAR(100), price DECIMAL(10,2), category NVARCHAR(50))',
        CHAR(10),
        'sales (sale_id INT, product_id INT, quantity INT, sale_date DATE)',
        CHAR(10), CHAR(10),
        'Question: ', @user_question,
        CHAR(10),
        'Generate only the SQL query, no explanations.'
    );
    
    -- Call GPT-4 to generate SQL
    DECLARE @request NVARCHAR(MAX) = JSON_OBJECT(
        'messages': JSON_ARRAY(
            JSON_OBJECT('role': 'system', 'content': 'You are a SQL query generator.'),
            JSON_OBJECT('role': 'user', 'content': @prompt)
        ),
        'max_tokens': 500
    );
    
    DECLARE @response NVARCHAR(MAX);
    EXEC sp_invoke_external_rest_endpoint
        @url = N'https://myopenai.openai.azure.com/openai/deployments/gpt-4/chat/completions?api-version=2024-10-21',
        @method = 'POST',
        @credential = [https://myopenai.openai.azure.com/],
        @payload = @request,
        @response = @response OUTPUT;
    
    -- Extract the generated SQL
    SET @sql_query = JSON_VALUE(@response, '$.result.choices[0].message.content');
    SET @context = 'Query generated successfully';
END;
```

This [stored procedure](/sql/relational-databases/stored-procedures/stored-procedures-database-engine?azure-portal=true) uses GPT-4 to translate natural language questions into SQL queries, enabling conversational access to your data.

### Implement safety guardrails

Treat AI-generated SQL as untrusted input. Enforce read-only access through a dedicated database principal with `SELECT` only on approved tables or views, no write or DDL permissions, and no broad role membership. Validate a single approved query structure with a parser or application allowlist, and apply execution time and resource limits.

The keyword filter below is only an additional check, not a security boundary: keyword filtering can't prove that SQL is read-only. Run this procedure under the restricted caller's identity, without `EXECUTE AS OWNER`, and validate the generated statement before execution.

```sql
CREATE PROCEDURE sp_SafeConversationalQuery
    @user_question NVARCHAR(MAX),
    @results NVARCHAR(MAX) OUTPUT
AS
BEGIN
    DECLARE @sql_query NVARCHAR(MAX);
    DECLARE @context NVARCHAR(MAX);
    
    -- Generate SQL from natural language
    EXEC sp_ConversationalQuery @user_question, @context OUTPUT, @sql_query OUTPUT;
    
    -- Validate the generated SQL
    IF @sql_query LIKE '%DROP%' 
        OR @sql_query LIKE '%DELETE%'
        OR @sql_query LIKE '%UPDATE%'
        OR @sql_query LIKE '%INSERT%'
        OR @sql_query LIKE '%ALTER%'
        OR @sql_query LIKE '%CREATE%'
    BEGIN
        SET @results = JSON_OBJECT('error': 'Generated query contains potentially unsafe operations');
        RETURN;
    END;
    
    -- Execute only after validation, subject to the restricted caller's permissions
    BEGIN TRY
        EXEC sp_executesql @sql_query;
    END TRY
    BEGIN CATCH
        SET @results = JSON_OBJECT(
            'error': ERROR_MESSAGE(),
            'query': @sql_query
        );
    END CATCH;
END;
```

This wrapper rejects some obvious operations. Database permissions, query validation, and resource controls provide the actual protection; the filter alone doesn't make generated SQL safe.

### Create multi-turn conversations

Multi-turn conversations allow users to have natural, contextual dialogues with your data by maintaining conversation history, enabling follow-up questions without repeating context.

The following example builds a conversational AI that maintains context across multiple interactions, enabling follow-up questions and natural dialogue with your data:

```sql
CREATE TABLE conversation_history (
    conversation_id UNIQUEIDENTIFIER DEFAULT NEWID(),
    user_id NVARCHAR(100),
    turn_number INT,
    user_message NVARCHAR(MAX),
    assistant_message NVARCHAR(MAX),
    timestamp DATETIME2 DEFAULT GETDATE(),
    PRIMARY KEY (conversation_id, turn_number)
);
GO

CREATE PROCEDURE sp_ConversationalChat
    @conversation_id UNIQUEIDENTIFIER,
    @user_id NVARCHAR(100),
    @user_message NVARCHAR(MAX),
    @response NVARCHAR(MAX) OUTPUT
AS
BEGIN
    -- Get conversation history
    DECLARE @history NVARCHAR(MAX);
    
    SELECT @history = STRING_AGG(
        CAST(JSON_OBJECT('role': m.message_role, 'content': m.message_text) AS NVARCHAR(MAX)),
        ','
    ) WITHIN GROUP (ORDER BY h.turn_number, m.message_order)
    FROM conversation_history AS h
    CROSS APPLY (VALUES
        (1, 'user', h.user_message),
        (2, 'assistant', h.assistant_message)
    ) AS m(message_order, message_role, message_text)
    WHERE h.conversation_id = @conversation_id
      AND h.user_id = @user_id;
    
    -- Build messages array with history
    DECLARE @messages NVARCHAR(MAX) = CONCAT(
        '[', CASE WHEN @history IS NULL THEN '' ELSE @history + ',' END,
        JSON_OBJECT('role': 'user', 'content': @user_message), ']');
    
    -- Call GPT-4 with conversation context
    DECLARE @chat_request NVARCHAR(MAX) = JSON_OBJECT('messages': JSON_QUERY(@messages));
    
    EXEC sp_invoke_external_rest_endpoint
        @url = N'https://myopenai.openai.azure.com/openai/deployments/gpt-4/chat/completions?api-version=2024-10-21',
        @method = 'POST',
        @credential = [https://myopenai.openai.azure.com/],
        @payload = @chat_request,
        @response = @response OUTPUT;
    
    -- Extract and store the response
    DECLARE @assistant_response NVARCHAR(MAX) = JSON_VALUE(@response, '$.result.choices[0].message.content');
    
    -- Save to conversation history
    DECLARE @next_turn INT = (SELECT ISNULL(MAX(turn_number), 0) + 1 FROM conversation_history WHERE conversation_id = @conversation_id);
    
    INSERT INTO conversation_history (conversation_id, user_id, turn_number, user_message, assistant_message)
    VALUES (@conversation_id, @user_id, @next_turn, @user_message, @assistant_response);
    
    SET @response = @assistant_response;
END;
```

## Enhance developer productivity with AI tools

SQL Server 2025 integrates with modern development tools to accelerate AI application development.

### Use MSSQL extension for Visual Studio Code with GitHub Copilot

The [MSSQL extension for Visual Studio Code](https://marketplace.visualstudio.com/items?itemName=ms-mssql.mssql) includes [GitHub Copilot](https://github.com/features/copilot) integration, providing AI-powered assistance for database development.

> [!NOTE]
> Check the [GitHub Copilot integration documentation](/sql/tools/visual-studio-code-extensions/github-copilot/overview) for feature-specific status. For example, Query Store performance investigation through agent tools is in preview; this doesn't make every Copilot capability a preview feature.

The GitHub Copilot integration provides code assistance for database development tasks:

- **Query generation:** Describe what you want in natural language, get T-SQL code
- **Query optimization:** Get suggestions for improving query performance
- **Schema exploration:** Ask questions about your database schema
- **Migration assistance:** Generate scripts for schema changes and data migrations
- **Explanation:** Understand complex queries with AI-generated explanations

The following example demonstrates how [GitHub Copilot](https://github.com/features/copilot) can generate a complete stored procedure from a natural language comment:

```sql
-- Type a comment describing what you want
-- Generate a stored procedure that finds products similar to a given product using vector search

-- GitHub Copilot suggests:
CREATE PROCEDURE sp_FindSimilarProducts
    @product_id INT,
    @top_n INT = 5
AS
BEGIN
    DECLARE @query_embedding VECTOR(1536);
    
    -- Get the embedding of the reference product
    SELECT @query_embedding = embedding
    FROM products
    WHERE product_id = @product_id;
    
    -- Find similar products
    SELECT TOP (@top_n)
        product_id,
        product_name,
        category,
        price,
        VECTOR_DISTANCE('cosine', @query_embedding, embedding) AS similarity_score
    FROM products
    WHERE product_id != @product_id
    ORDER BY similarity_score;
END;
```

### Use Entity Framework Core with AI capabilities

[Entity Framework Core](/ef/core/?azure-portal=true) can be used to build AI applications with SQL Server. You can use raw SQL queries to work with SQL Server's VECTOR data type and AI functions:

EF Core 10 introduces native SQL Server vector support. This example keeps the raw SQL approach, which also lets compatible earlier EF Core versions execute vector queries while benefiting from asynchronous operations and object mapping. The method serializes a query embedding to JSON, executes a vector similarity search using `VECTOR_DISTANCE`, and returns products with similar embeddings—ideal for recommendation systems and semantic search.

```csharp
using Microsoft.EntityFrameworkCore;
using System.Text.Json;

public class Product
{
    public int ProductId { get; set; }
    public string ProductName { get; set; }
    public string Description { get; set; }
    public decimal Price { get; set; }
}

public class AppDbContext : DbContext
{
    public DbSet<Product> Products { get; set; }
}

// Query with vector similarity using raw SQL
public async Task<List<Product>> FindSimilarProducts(float[] queryEmbedding, int topN = 5)
{
    var embeddingJson = JsonSerializer.Serialize(queryEmbedding);
    
    var similarProducts = await _context.Products
        .FromSqlRaw(@"
            SELECT TOP ({0})
                product_id AS ProductId,
                product_name AS ProductName,
                description AS Description,
                price AS Price
            FROM products
            WHERE VECTOR_DISTANCE('cosine', CAST({1} AS VECTOR(1536)), embedding) < 0.5
            ORDER BY VECTOR_DISTANCE('cosine', CAST({1} AS VECTOR(1536)), embedding)
        ", topN, embeddingJson)
        .ToListAsync();
    
    return similarProducts;
}
```

## Integrate with Microsoft Fabric

[Microsoft Fabric](/fabric/get-started/microsoft-fabric-overview?azure-portal=true) provides a unified analytics platform that complements SQL Server's AI capabilities. SQL Server 2025 supports [database mirroring to Microsoft Fabric](/fabric/database/mirrored-database/overview?azure-portal=true), enabling near real-time analytics on operational data without the complexity of traditional ETL pipelines.

:::image type="content" source="../media/mirroring.png" alt-text="Diagram showing SQL Server 2025 database mirroring to Microsoft Fabric." lightbox="../media/mirroring.png":::

Diagram showing SQL Server 2025 database mirroring to Microsoft Fabric. On the left, a SQL Server 2025 database continuously replicates data to Microsoft Fabric OneLake. The diagram illustrates the zero-ETL architecture where operational data flows to the analytics platform.

### Configure Fabric Mirroring

Fabric Mirroring is configured through the Microsoft Fabric portal. It continuously replicates data to [OneLake](/fabric/onelake/onelake-overview?azure-portal=true) in Delta Lake format. Snapshots and change capture consume source resources, so monitor their impact on operational workloads.

> [!NOTE]
> For step-by-step configuration instructions, see [Tutorial: Configure Microsoft Fabric mirrored databases from SQL Server](/fabric/database/mirrored-database/sql-server-tutorial?azure-portal=true).

Some of the benefits of Fabric mirroring are:

- **Near real-time analytics:** Data changes are replicated continuously with minimal latency
- **Zero-ETL architecture:** No need to build and maintain complex data pipelines
- **Open data format:** Data is stored in Delta Lake format in OneLake for broad tool compatibility
- **AI-ready analytics:** Direct integration with Fabric's AI and machine learning capabilities
- **SQL analytics endpoint:** Query mirrored data using familiar T-SQL syntax
- **Managed source impact:** SQL Server 2025 uses Fabric mirroring change feed, and Resource Governor can help manage its resource use

### Optimize mirroring performance

Once mirroring is configured, you can use SQL Server's [Resource Governor](/sql/relational-databases/resource-governor/resource-governor?azure-portal=true) to manage its performance effect on your operational workloads:

The following code example creates a Resource Governor configuration that limits the CPU and memory resources used by Fabric mirroring operations.

```sql
-- Create resource pool for mirroring
CREATE RESOURCE POOL FabricMirrorPool
WITH (
    MIN_CPU_PERCENT = 5,
    MAX_CPU_PERCENT = 20,
    MIN_MEMORY_PERCENT = 5,
    MAX_MEMORY_PERCENT = 20
);

-- Use the reserved workload group names required by Fabric mirroring
CREATE WORKLOAD GROUP [x_ms_reserved_changefeed_snapshot_group] USING FabricMirrorPool;
CREATE WORKLOAD GROUP [x_ms_reserved_changefeed_capture_group] USING FabricMirrorPool;
CREATE WORKLOAD GROUP [x_ms_reserved_changefeed_publish_group] USING FabricMirrorPool;
CREATE WORKLOAD GROUP [x_ms_reserved_changefeed_commit_group] USING FabricMirrorPool;
CREATE WORKLOAD GROUP [x_ms_reserved_changefeed_notification_group] USING FabricMirrorPool;

ALTER RESOURCE GOVERNOR RECONFIGURE;
```

The [Fabric mirroring workload groups](/fabric/mirroring/sql-server-performance#resource-governor-for-sql-server-mirroring) require the reserved names shown above. `MAX_CPU_PERCENT` limits average CPU use under contention; it isn't a hard CPU cap. Memory percentages govern query execution memory, not all SQL Server memory. Tune these settings for your workload.

Resource Governor helps control mirroring's resource consumption; it doesn't eliminate its effect on operational workloads.

## Optimize AI application performance

Performance is critical for production AI applications.

### Optimize vector search queries

Use query hints and index optimization:

Optimizing vector search performance is critical for production AI applications where response time directly impacts user experience. 

The following exact-search example filters products by category and uses a [query hint](/sql/t-sql/queries/hints-transact-sql-query) to limit parallelism. `CREATE VECTOR INDEX` doesn't support a filtered-index `WHERE` clause, and `VECTOR_DISTANCE` doesn't use a DiskANN index. Use `VECTOR_SEARCH` for approximate indexed search.

```sql
-- Use query hints for better performance
DECLARE @user_query NVARCHAR(MAX) = N'wireless headphones';
DECLARE @query_embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@user_query USE MODEL Ada2Embeddings);

SELECT TOP 10
    product_id,
    product_name,
    VECTOR_DISTANCE('cosine', @query_embedding, embedding) AS score
FROM products
WHERE category = 'Electronics'
ORDER BY score
OPTION (MAXDOP 4);
```

You can use indexes and query hints optimize vector search for specific scenarios.

By following these practices and using SQL Server 2025's AI capabilities, you can build, deploy, and operate production-ready applications that deliver real business value while maintaining enterprise standards for security, performance, and reliability.
