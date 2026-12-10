GraphQL is an open source query language designed for APIs and a server-side runtime for executing queries using a type system defined for your data. It isn't tied to any specific database or storage engine and is instead backed by your existing code and data.

Microsoft Fabric API for GraphQL is a managed service that provides a unified API layer for Fabric warehouses, SQL databases in Fabric, Azure SQL databases, and the SQL analytics endpoints of Fabric lakehouses and mirrored databases. Queries read data from these supported sources. Mutations modify data in supported writable sources, but aren't available for SQL analytics endpoint sources.

:::image type="content" source="../media/1-architecture.png" alt-text="Diagram showing how GraphQL works in Microsoft Fabric." lightbox="../media/1-architecture.png":::

This diagram shows how GraphQL API serves as a unified data access layer. The GraphQL API sits between client applications and various Microsoft Fabric data sources, including SQL databases, warehouses, lakehouses, and mirrored databases. This centralized approach allows developers to query multiple data sources through a single GraphQL endpoint, eliminating the need to connect directly to each individual data source.

The primary purpose of GraphQL is to provide a more efficient and flexible way to query data compared to traditional SQL databases. It allows clients to specify exactly what data they need from the server and receive that data in a predictable way. This reduces the amount of data transferred over the network and minimizes the number of requests needed to fetch related data.

### Explore differences from SQL database

- **Query language:** Traditional SQL databases use SQL (Structured Query Language) to query relational data. GraphQL, on the other hand, uses a graph-based query language that allows for more complex and flexible queries.
- **Data structure:** SQL databases store data in tables with rows and columns, while GraphQL represents data as nodes (entities) and edges (relationships) in a graph structure. This makes it easier to model and query complex relationships between data points.
- **Flexibility:** GraphQL allows clients to request exactly the data they need, avoiding over-fetching or under-fetching of data. In contrast, depending on your query SQL queries might return entire rows or tables, which might include unnecessary data.
- **Performance:** GraphQL can improve performance by reducing the number of network requests and the amount of data transferred. It also allows for more efficient querying of related data, which can be beneficial for applications with complex data relationships.
