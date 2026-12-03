The API for GraphQL in Microsoft Fabric supports two types of operations: queries (read) and mutations (write). 

- **Queries:** Allow you to retrieve data from your data sources, making them ideal for read-only operations. This is relevant for data sources exposed via SQL Analytics Endpoints, which are inherently read-only in nature.

- **Mutations:** Enable you to modify data, making them suitable for write operations. 

> [!NOTE]
> Every table or view exposed through API for GraphQL must have a primary key. Schema generation fails for keyless objects. For a SQL database in Fabric, the object's schema must first be available on its SQL analytics endpoint. SQL analytics endpoint sources support queries only, not mutations. See [Supported data sources](/fabric/data-engineering/api-graphql-overview#supported-data-sources) and [Data source operations](/fabric/data-engineering/api-graphql-limits#data-source-operations).

## GraphQL schema

A GraphQL schema is essential for defining the types of data that can be queried or mutated and how they're related. It provides a clear and concise way to describe an API's capabilities.

- **Object types:** Types represent a data entity in a GraphQL schema. They help organize related data and define the fields that can be queried on each type.
- **Fields:** Fields specify the data that can be queried on an object type. They can be scalar values or other object types and might include arguments to filter or modify the data.

Object types are like SQL tables, representing data entities, while fields are similar to SQL columns, specifying the data that can be queried and possibly filtered or modified.

## Secure API access

To use the API for GraphQL, your applications can take advantage of saved credentials. This means that the authenticated user doesn't need access to the data source. 

Alternatively, you can connect to Fabric data sources using single sign-on (SSO) authentication.

When using single sign-on (SSO) authentication, the authenticated user in the app calling the GraphQL API must have Execute permissions to the GraphQL API and read or write permissions required in the data source of choice, accordingly. Alternatively, the user can be added as workspace member with a **contributor** role in the workspace where both the API and data source items are located, which will give the required access to both items from a single location. 
