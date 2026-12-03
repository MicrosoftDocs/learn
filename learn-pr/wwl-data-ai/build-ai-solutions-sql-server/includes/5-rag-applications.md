Retrieval Augmented Generation (RAG) is a pattern for AI applications that interact with data. Instead of relying solely on the knowledge embedded in large language models during training, RAG applications dynamically retrieve relevant information from your database and provide it as context to the AI model. This approach ensures responses are grounded in your current, accurate data while using the reasoning capabilities of language models.

[SQL Server 2025](/sql/sql-server/what-s-new-in-sql-server-2025?azure-portal=true) provides a complete platform for building RAG applications, combining vector search capabilities, native AI integration, and enterprise-grade data management. This integrated approach means you can build AI applications without managing multiple databases, synchronizing data across systems, or compromising on security and compliance.

RAG addresses the limitations of static AI models—knowledge cutoff dates, incorrect information, and lack of domain-specific information—by augmenting model responses with real-time data retrieval. For developers, this means building applications that deliver accurate, contextual, and up-to-date answers while maintaining full control over the data sources used.

## Understand the RAG pattern

The RAG pattern follows a systematic workflow that combines traditional database operations with AI capabilities.

### Explore the RAG workflow

The RAG pattern orchestrates interaction between your database, AI models, and application users. Understanding this workflow is important for building AI-powered applications that deliver accurate, contextually relevant responses. The following diagram from Microsoft's Azure OpenAI documentation illustrates how the different components of a RAG system work together:

:::image type="content" source="../media/retrieval-augmented-generation.png" alt-text="Diagram illustrating the retrieval-augmented generation workflow showing data ingestion, development, and inference phases." lightbox="../media/retrieval-augmented-generation.png" border="false":::

The diagram shows the three-phase RAG workflow: **Ingest** (uploading and embedding data into searchable indexes), **Develop** (creating applications with prompts and search intents), and **Inference** (processing user prompts through intent generation, retrieval, filtration/reranking, and response generation). 

This pattern applies to SQL Server 2025 RAG implementations, where data is stored and searched in SQL Server before being sent to language models for response generation.

A typical RAG implementation involves several key steps:

- **Data ingestion:** Store your source documents or data in SQL Server
- **Embedding generation:** Convert text into vector embeddings using AI models
- **Vector storage:** Store embeddings alongside your relational data
- **Query processing:** When a user asks a question, generate an embedding for their query
- **Similarity search:** Find the most relevant documents using vector search
- **Context assembly:** Retrieve the full content of relevant documents
- **Prompt construction:** Build a prompt that includes the user's question and relevant context
- **AI inference:** Send the prompt to a language model (like GPT-4) for response generation
- **Response delivery:** Return the AI-generated answer to the user

## Implement basic RAG with T-SQL

SQL Server 2025 enables you to build RAG applications entirely within the database using [T-SQL](/sql/t-sql/language-reference?azure-portal=true).

### Prepare your knowledge base

Start by creating a table to store documents and their embeddings:

```sql
CREATE TABLE knowledge_base (
    doc_id INT IDENTITY(1,1) PRIMARY KEY,
    title NVARCHAR(200),
    content NVARCHAR(MAX),
    category NVARCHAR(100),
    created_date DATETIME2 DEFAULT GETDATE(),
    embedding VECTOR(1536)
);
```

This table stores both the original content and its [vector](/sql/t-sql/data-types/vector-data-type?azure-portal=true) embedding. The following examples use exact search with `VECTOR_DISTANCE`, which doesn't require a vector index. For approximate search, populate at least 100 non-NULL embeddings before creating a preview vector index, as described in the previous unit.

### Generate and store embeddings

Insert documents and generate embeddings in a single operation:

```sql
-- Insert a document with embedding generation
DECLARE @content NVARCHAR(MAX) = N'SQL Server 2025 introduces native vector support for AI applications. Developers can store high-dimensional embeddings alongside relational data and perform semantic similarity searches using the VECTOR_DISTANCE function.';

INSERT INTO knowledge_base (title, content, category, embedding)
VALUES (
    N'SQL Server 2025 Vector Support',
    @content,
    N'Product Features',
    AI_GENERATE_EMBEDDINGS(@content USE MODEL Ada2Embeddings)
);
```

This code inserts a document and automatically generates its [embedding](/azure/ai-services/openai/concepts/understand-embeddings?azure-portal=true) using the external model defined earlier. The embedding is stored in the same row as the source text, ensuring data consistency.

### Execute semantic search

Retrieve relevant documents based on a user's query:

```sql
-- User's question
DECLARE @user_query NVARCHAR(MAX) = N'How do I use vectors in SQL Server?';

-- Generate embedding for the query
DECLARE @query_embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@user_query USE MODEL Ada2Embeddings);

-- Find top 5 most relevant documents
SELECT TOP 5
    doc_id,
    title,
    content,
    category,
    VECTOR_DISTANCE('cosine', @query_embedding, embedding) AS relevance_score
FROM knowledge_base
ORDER BY relevance_score;
```

This query finds documents semantically similar to the user's question by comparing vector embeddings. The [`VECTOR_DISTANCE`](/sql/t-sql/functions/vector-distance-transact-sql?azure-portal=true) function calculates similarity, with lower scores indicating higher relevance.

### Construct prompts with context

Build a prompt that includes retrieved context:

```sql
DECLARE @user_query NVARCHAR(MAX) = N'How do I use vectors in SQL Server?';
DECLARE @query_embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@user_query USE MODEL Ada2Embeddings);

-- Retrieve relevant context
DECLARE @context NVARCHAR(MAX);

SELECT @context = STRING_AGG(
    CONCAT('Document: ', title, CHAR(10), 'Content: ', content, CHAR(10), CHAR(10)),
    ''
)
FROM (
    SELECT TOP 3
        title,
        content,
        VECTOR_DISTANCE('cosine', @query_embedding, embedding) AS score
    FROM knowledge_base
    ORDER BY score
) AS relevant_docs;

-- Construct the prompt
DECLARE @prompt NVARCHAR(MAX) = CONCAT(
    'You are a helpful assistant. Use the following context to answer the user''s question.',
    CHAR(10), CHAR(10),
    'Context:', CHAR(10),
    @context,
    CHAR(10),
    'Question: ', @user_query,
    CHAR(10),
    'Answer:'
);

SELECT @prompt AS constructed_prompt;
```

This code retrieves the top three most relevant documents, concatenates them into a context string, and builds a complete prompt that instructs the AI model to use the provided context when answering the question.

### Generate AI responses

Send the constructed prompt to a language model:

```sql
-- Build the chat completion request
DECLARE @chat_request NVARCHAR(MAX) = JSON_OBJECT(
    'messages': JSON_ARRAY(
        JSON_OBJECT('role': 'system', 'content': 'You are a helpful assistant that answers questions based on provided context.'),
        JSON_OBJECT('role': 'user', 'content': @prompt)
    ),
    'max_tokens': 500,
    'temperature': 0.7
);

DECLARE @response NVARCHAR(MAX);

-- Call GPT-4
EXEC sp_invoke_external_rest_endpoint
    @url = N'https://myopenai.openai.azure.com/openai/deployments/gpt-4/chat/completions?api-version=2024-10-21',
    @method = 'POST',
    @credential = [https://myopenai.openai.azure.com/],
    @payload = @chat_request,
    @response = @response OUTPUT;

-- Extract and display the answer
SELECT JSON_VALUE(@response, '$.result.choices[0].message.content') AS ai_answer;
```

This completes the RAG pattern by sending the prompt with context to GPT-4 and returning the generated answer. The AI model uses the retrieved context to provide accurate, data-grounded responses.

## Integrate with LangChain

[LangChain](https://python.langchain.com/) is a popular framework for building applications with large language models. SQL Server 2025 provides support for LangChain integration, enabling you to use SQL Server as a vector store in your LangChain applications.

> [!NOTE]
> Follow the maintained [Azure SQL and SQL Server LangChain samples](https://github.com/Azure-Samples/azure-sql-langchain) for compatible package versions and connector setup. The examples below require Python 3.11 or later and use `langchain-sqlserver` 1.1.0 or later with its connector-managed table schema, not the custom `knowledge_base` schema used above.

### Set up LangChain with SQL Server

Install the required packages:

```bash
pip install "langchain-sqlserver>=1.1.0"
pip install langchain-openai
```

Configure the connection to SQL Server:

```python
from langchain_sqlserver import SQLServerVectorStore
from langchain_openai import AzureOpenAIEmbeddings, AzureChatOpenAI
import os

# Configure Azure OpenAI
embeddings = AzureOpenAIEmbeddings(
    azure_deployment="text-embedding-ada-002",
    model="text-embedding-ada-002",
    azure_endpoint="https://myopenai.openai.azure.com",
    api_key=os.environ["AZURE_OPENAI_API_KEY"],
    openai_api_version="2024-10-21"
)

# Connect to SQL Server vector store
vector_store = SQLServerVectorStore(
    connection_string="Driver={ODBC Driver 18 for SQL Server};Server=myserver;Database=mydb;Trusted_Connection=yes;",
    embedding_function=embeddings,
    table_name="langchain_knowledge_base",
    embedding_length=1536
)

vector_store.add_texts([
    "SQL Server 2025 stores embeddings in native vector columns and supports semantic search."
])
```

This Python code establishes a connection between LangChain and your SQL Server database, enabling you to use SQL Server as the vector store for your RAG application.

### Build a RAG chain with LangChain

Create a complete question-answering system:

```python
# Initialize the language model
llm = AzureChatOpenAI(
    azure_deployment="gpt-4",
    azure_endpoint="https://myopenai.openai.azure.com",
    api_key=os.environ["AZURE_OPENAI_API_KEY"],
    api_version="2024-10-21"
)

# Retrieve context and include it explicitly in the prompt
question = "How do I use vectors in SQL Server?"
documents = vector_store.as_retriever(search_kwargs={"k": 3}).invoke(question)
context = "\n\n".join(document.page_content for document in documents)
answer = llm.invoke([
    ("system", "Answer using only the supplied context. Say when it doesn't contain the answer."),
    ("human", f"Context:\n{context}\n\nQuestion: {question}")
])
print(answer.content)
```

This creates a RAG pipeline that retrieves documents from the connector-managed SQL Server table, includes their text in a prompt, and calls the language model.

## Integrate with Semantic Kernel

[Semantic Kernel](/semantic-kernel/overview/?azure-portal=true) is Microsoft's open-source SDK for integrating AI capabilities into applications. SQL Server 2025 provides support for Semantic Kernel integration, enabling you to use SQL Server as a vector store in your AI applications.

> [!NOTE]
> Semantic Kernel integration with SQL Server vector features is in preview. Package names, APIs, and implementation details might change. Check the [Semantic Kernel documentation](/semantic-kernel/concepts/vector-store-connectors/?azure-portal=true) for the latest information on SQL Server vector store support.

### Configure Semantic Kernel with SQL Server

Set up the connection in C#:

```csharp
using Microsoft.SemanticKernel;
using CommunityToolkit.VectorData.SqlServer;
using Microsoft.SemanticKernel.Connectors.OpenAI;

// Build the kernel
var builder = Kernel.CreateBuilder();

// Add Azure OpenAI chat completion
builder.AddAzureOpenAIChatCompletion(
    deploymentName: "gpt-4",
    endpoint: "https://myopenai.openai.azure.com",
    apiKey: "your-api-key"
);

// Create the vector store with the maintained SQL Server connector
var vectorStore = new SqlServerVectorStore(
    "Server=myserver;Database=mydb;Trusted_Connection=True;");

var kernel = builder.Build();
```

Install `CommunityToolkit.VectorData.SqlServer` for the maintained .NET connector. This example creates a SQL Server vector store alongside a kernel configured for chat completion. It doesn't automatically bind the custom `knowledge_base` table or configure embedding generation. Define a typed record and collection mapping using the [SQL Server connector documentation](/semantic-kernel/concepts/vector-store-connectors/out-of-the-box-connectors/sql-connector).

### Implement RAG with Semantic Kernel

Use the typed collection to retrieve records with `SearchAsync`, supplying a query embedding generated with the same model as the stored vectors. A plugin can then return the retrieved text as context. The following plugin illustrates the context-assembly step after retrieval:

```csharp
using Microsoft.SemanticKernel;
using System.ComponentModel;

public class KnowledgeBasePlugin
{
    [KernelFunction]
    [Description("Combines document passages retrieved from the vector store")]
    public string BuildContext(string[] passages)
    {
        return string.Join("\n\n", passages);
    }
}
```

After retrieving passages from the SQL Server collection, call the plugin and explicitly include its returned context in the prompt sent to the language model. Creating a vector store or a plugin alone doesn't wire up retrieval or grounding.

## Integrate with Foundry IQ (Azure AI Search)

[Foundry IQ (Azure AI Search)](/azure/search/search-what-is-azure-search?azure-portal=true) provides advanced search capabilities that complement SQL Server's vector search features.

### Configure hybrid search with Foundry IQ

Hybrid search combines the strengths of both vector-based semantic search and traditional keyword-based [full-text search](/sql/relational-databases/search/full-text-search?azure-portal=true). Vector search excels at finding conceptually similar content even when exact words don't match, while full-text search captures precise terminology and domain-specific phrases. This combination is critical for RAG applications because it ensures you retrieve documents that are both semantically relevant and contain the specific terms users ask about, leading to more accurate and comprehensive AI responses.

The Azure SQL indexer supports SQL Server on an Azure virtual machine with the required connectivity and TLS configuration; it isn't a general-purpose indexer for any on-premises SQL Server. Follow the [SQL Server indexer connection guide](/azure/search/search-how-to-index-sql-server), or use a push-based ingestion process for other deployments.

For a supported indexer configuration that uses integrated change tracking, enable change tracking on the source database and table:

```sql
-- Enable Change Tracking on your table
ALTER DATABASE mydb SET CHANGE_TRACKING = ON;
ALTER TABLE knowledge_base ENABLE CHANGE_TRACKING;
```

Configure the [Foundry IQ indexer](/azure/search/search-indexer-overview?azure-portal=true) through the Azure portal or REST API to pull data from SQL Server, enabling you to use both SQL Server's transactional capabilities and Foundry IQ's advanced text analysis.

### Combine vector and full-text search

Implement a hybrid search strategy:

The following query runs in SQL Server. Configure a full-text index on `knowledge_base.content`, using `doc_id` as its unique key, before calling `CONTAINSTABLE`.

```sql
DECLARE @user_query NVARCHAR(MAX) = N'machine learning with SQL Server';
DECLARE @query_embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@user_query USE MODEL Ada2Embeddings);

-- Hybrid search combining vector similarity and full-text search
SELECT 
    kb.doc_id,
    kb.title,
    kb.content,
    VECTOR_DISTANCE('cosine', @query_embedding, kb.embedding) AS vector_score,
    fts.RANK AS text_score,
    -- Combined score (weighted average)
    (VECTOR_DISTANCE('cosine', @query_embedding, kb.embedding) * 0.5) + 
    ((1.0 - fts.RANK/1000.0) * 0.5) AS combined_score
FROM knowledge_base kb
INNER JOIN CONTAINSTABLE(knowledge_base, content, @user_query) fts
    ON kb.doc_id = fts.[KEY]
ORDER BY combined_score;
```

This query combines semantic similarity (vector search) with keyword matching ([full-text search](/sql/relational-databases/search/query-with-full-text-search?azure-portal=true)) to deliver relevant results that capture both conceptual and exact matches.

## Build production-ready RAG applications

Moving from prototype to production requires extra considerations for performance, reliability, and maintainability.

### Optimize embedding generation

Generate embeddings for multiple documents efficiently:

```sql
-- Update embeddings for documents that don't have them yet
-- Note: AI_GENERATE_EMBEDDINGS executes once per row, not as a batch operation
UPDATE knowledge_base
SET embedding = AI_GENERATE_EMBEDDINGS(content USE MODEL Ada2Embeddings)
WHERE embedding IS NULL;

-- For large-scale operations, process in smaller batches to avoid long transactions
DECLARE @batch_size INT = 100;

WHILE EXISTS (SELECT 1 FROM knowledge_base WHERE embedding IS NULL)
BEGIN
    -- Update a limited number of rows at a time
    UPDATE TOP (@batch_size) knowledge_base
    SET embedding = AI_GENERATE_EMBEDDINGS(content USE MODEL Ada2Embeddings)
    WHERE embedding IS NULL;
    
    -- Optional: Add a small delay to avoid overloading the API endpoint
    WAITFOR DELAY '00:00:01';
END;
```

This approach processes embeddings in manageable batches, reducing transaction lock times and allowing you to monitor progress for large document collections.

### Implement caching strategies

Cache frequently asked questions and their responses:

This fragment illustrates cache lookup and storage. Supply the generation step in the cache-miss branch and assign its output to `@generated_response` before inserting a cache entry.

```sql
CREATE TABLE query_cache (
    cache_id INT IDENTITY(1,1) PRIMARY KEY,
    query_text NVARCHAR(500),
    query_embedding VECTOR(1536),
    response_text NVARCHAR(MAX),
    created_date DATETIME2 DEFAULT GETDATE(),
    hit_count INT DEFAULT 0
);

-- Check cache before executing full RAG pipeline
DECLARE @user_query NVARCHAR(MAX) = N'What are vectors?';
DECLARE @query_embedding VECTOR(1536) = AI_GENERATE_EMBEDDINGS(@user_query USE MODEL Ada2Embeddings);
DECLARE @cached_response NVARCHAR(MAX);
DECLARE @generated_response NVARCHAR(MAX); -- Set from the generation step on a cache miss

-- Look for similar cached queries
SELECT TOP 1 @cached_response = response_text
FROM query_cache
WHERE VECTOR_DISTANCE('cosine', @query_embedding, query_embedding) < 0.05
ORDER BY VECTOR_DISTANCE('cosine', @query_embedding, query_embedding);

IF @cached_response IS NOT NULL
BEGIN
    -- Return cached response
    SELECT @cached_response AS answer;
    
    -- Increment hit count
    UPDATE query_cache
    SET hit_count = hit_count + 1
    WHERE response_text = @cached_response;
END
ELSE
BEGIN
    -- Execute full RAG pipeline
    -- ... (RAG code here)
    
    -- Cache the new response
    INSERT INTO query_cache (query_text, query_embedding, response_text)
    VALUES (@user_query, @query_embedding, @generated_response);
END;
```

Query caching reduces costs and improves response times by reusing answers to similar questions.

### Handle chunking for large documents

Break large documents into manageable chunks:

```sql
-- Use AI_GENERATE_CHUNKS for text splitting
DECLARE @large_document NVARCHAR(MAX) = N'... very long document content ...';

-- Generate chunks with AI_GENERATE_CHUNKS
-- The function splits text into fixed-size character chunks
INSERT INTO knowledge_base (title, content, embedding)
SELECT 
    CONCAT('Document Chunk ', c.chunk_order),
    c.chunk,
    AI_GENERATE_EMBEDDINGS(c.chunk USE MODEL Ada2Embeddings)
FROM AI_GENERATE_CHUNKS(
    source = @large_document,
    chunk_type = FIXED,
    chunk_size = 512  -- Size in characters (not tokens)
) AS c;
```

Chunking ensures that retrieved context fits within token limits and improves the relevance of retrieved passages.

## Apply RAG best practices

Follow these guidelines for effective RAG implementations:

| Category | Practice | Description |
|----------|----------|-------------|
| **Design effective prompts** | Be specific | Clearly instruct the model to use only the provided context |
| | Add constraints | Specify that the model should admit when information isn't in the context |
| | Include examples | Provide few-shot examples of desired response format |
| | Set tone | Define the assistant's persona and communication style |
| **Tune retrieval parameters** | Adjust k value | Experiment with retrieving different numbers of documents (typically 3-5) |
| | Set similarity thresholds | Filter out documents below a relevance score threshold |
| | Balance precision and recall | Find the right trade-off for your use case |
| | Test with diverse queries | Ensure retrieval works across different question types |
| **Ensure data quality** | Clean source documents | Remove noise, formatting issues, and irrelevant content |
| | Update regularly | Refresh embeddings when source documents change |
| | Validate embeddings | Check that embeddings accurately represent content |
| | Monitor for drift | Track if retrieval quality degrades over time |
| **Secure RAG applications** | Control data access | Use [row-level security](/sql/relational-databases/security/row-level-security?azure-portal=true) to restrict which documents users can retrieve |
| | Audit AI operations | Log all queries and responses for compliance |
| | Sanitize inputs | Validate and clean user queries to prevent injection attacks |
| | Protect API keys | Use [managed identities](/entra/identity/managed-identities-azure-resources/overview?azure-portal=true) and secure credential storage |

By following these practices and applying SQL Server 2025's integrated AI capabilities, you can build production-ready RAG applications that deliver accurate, contextual, and secure AI-powered experiences.
