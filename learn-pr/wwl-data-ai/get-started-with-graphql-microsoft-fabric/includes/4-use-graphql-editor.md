You can access the editor by navigating to the API for GraphQL item in Fabric. Once there, look for the **Query** option located at the lower left corner of your portal screen and select it. This opens the editor, where you can start building and testing your GraphQL queries and mutations.

## Explore the query editor components 

The GraphQL API interface in Fabric provides a set of capabilities to facilitate your development process. It includes a schema explorer, a run panel, a query variables Panel, and a results panel.

:::image type="content" source="../media/4-editor.png" alt-text="Screenshot of the query editor for GraphQL in Microsoft Fabric." lightbox="../media/4-editor.png":::

1. **Schema explorer:** It allows users to quickly visualize the available types and fields, as well as queries and mutations defined in the API.
1. **Run panel:** It provides an interface to run the code and see the results in real-time. You can also test and debug your GraphQL operations.
1. **Query variables panel:** Use this panel to pass parameters as variables to your queries or mutations. Just like in any programming language, declare each variable with a name to access its value.
1. **Results panel:** This panel displays the output of your executed queries or mutations. It allows you to verify and analyze the results of your operations.

## Query data using the editor

You can retrieve data using queries like `productModels`. For example:

```graphql
query {
  productModels (filter: {Name: {eq: "Mountain-100"}}) {
    items {
      ProductModelID
      Name
      ModifiedDate
    }
  }
}
```

In this query, we're filtering the `productModels` to find items where the `Name` is equal to **Mountain-100**. The query returns the `ProductModelID`, `Name`, and `ModifiedDate` for the matching items.

When you execute this query, you receive the following result:

```json
{
  "data": {
    "productModels": {
      "items": [
        {
          "ProductModelID": 19,
          "Name": "Mountain-100",
          "ModifiedDate": "2005-06-01T00:00:00.000Z"
        }
      ]
    }
  }
}
```

## Use mutations in the editor

Write data using mutations like `createProductModel` to insert a product model into the `SalesLT.ProductModel` table. Use the `item` input object and the field names shown in your generated schema.

```graphql
mutation MyMutation {
  createProductModel(item: {Name: "Mountain Bike Model"}) {
    ProductModelID
    Name
  }
}
```

This mutation creates a product model named **Mountain Bike Model** and returns its generated `ProductModelID` and `Name`. The other required columns in the AdventureWorksLT table have database defaults.

For example, the response might look like this. The generated ID depends on the data in your database.

```json
{
  "data": {
    "createProductModel": {
      "ProductModelID": 1290,
      "Name": "Mountain Bike Model"
    }
  }
}
```

To learn more about other queries and mutation examples, see [Host GraphQL endpoints in Data API builder](/azure/data-api-builder/graphql?azure-portal=true).

## Connect to multiple data sources

One of the main benefits of GraphQL in Fabric is the ability to easily connect to and expose multiple data sources.

This means you can expose supported SQL databases, warehouses, lakehouse SQL analytics endpoints, and mirrored database SQL analytics endpoints through a single API.

This flexibility allows developers to create more comprehensive and powerful applications by using diverse data sets without the need for complex data integration processes.

:::image type="content" source="../media/4-multiple-data-source.png" alt-text="Screenshot showing how to run a multi-data source query for GraphQL in Microsoft Fabric." lightbox="../media/4-multiple-data-source.png":::

In this example, data from two different sources is exposed. The results panel displays information from both tables.

## Connect an application to API for GraphQL

To connect an application to a GraphQL API, you need the **Client ID**, **Tenant ID**, and the **GraphQL endpoint address** in Fabric. 

For example, imagine you create a GraphQL API to expose sample data from the `AdventureWorksLT` sample SQL Database in Fabric. To perform GraphQL API calls against Fabric, ensure that your [application is properly registered and configured](/fabric/data-engineering/connect-apps-api-graphql).

Then, you can use the copy endpoint option from the API item's toolbar. This option allows you to easily copy the endpoint URI for later use in your application.

Additionally, you can automatically [generate code](/fabric/data-engineering/api-graphql-editor#generate-code) for your application by selecting **Generate code** from the API item's toolbar in the GraphQL designer. The generated code uses interactive browser authentication for local testing, not production. For the following example, install `azure-identity` and `requests`, replace the client and tenant IDs with values from your registered application, and use your copied GraphQL endpoint. Configure the app with the delegated **GraphQLApi.Execute.All** permission for the Power BI service and a redirect URI appropriate for interactive browser authentication.

```python
from azure.identity import InteractiveBrowserCredential
import requests
import json

app = InteractiveBrowserCredential(
    client_id='<your-client-id>',
    tenant_id='<your-tenant-id>'
)
scp = 'https://analysis.windows.net/powerbi/api/GraphQLApi.Execute.All'
result = app.get_token(scp)

if not result.token:
    raise RuntimeError("Could not get access token")

# Prepare headers
headers = {
    'Authorization': f'Bearer {result.token}',
    'Content-Type': 'application/json'
}

endpoint = '<your-copied-graphql-endpoint>'
query = """
    query {
  products {
    items {
      ProductID
      Name      
    }
  }
  salesOrderDetails {
    items {
      SalesOrderID
      OrderQty
      UnitPrice
    }
  }
}
"""

# Issue GraphQL request
try:
    response = requests.post(endpoint, json={'query': query}, headers=headers, timeout=30)
    response.raise_for_status()
    data = response.json()
    if data.get('errors'):
        raise RuntimeError(data['errors'])
    print(json.dumps(data, indent=4))
except Exception as error:
    print(f"Query failed with error: {error}")

```
