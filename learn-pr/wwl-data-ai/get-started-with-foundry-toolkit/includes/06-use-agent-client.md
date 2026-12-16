::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=0e4ffa6a-0049-4e96-a6e6-66c7c093105e]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Agent Builder is a development interface. To make an agent useful to an application's users, a **client application** sends requests to the service and presents the responses.

## Separate the client's responsibilities from the agent's

The agent defines its model, instructions, and tools. The client handles:

- Collecting user input and displaying responses.
- Connecting to the correct project and agent.
- Authenticating requests and managing configuration.
- Preserving conversation context when needed.
- Handling errors, tool approvals, and generated artifacts.

## Connect to the agent in your Foundry project

The agent's endpoint identifies the service location where client applications can connect to it. Typically, the client:

1. Loads endpoint and agent configuration from its environment.
1. Uses an Azure credential to obtain an access token for the service.
1. Creates an authenticated API client.
1. Submits the user's input and processes the response.

```python
# Import Azure Identity and OpenAI client libraries
from azure.identity import DefaultAzureCredential, get_bearer_token_provider
from openai import OpenAI, OpenAIError
from openai.types.responses import Response

# Create OpenAI client authenticated with Azure credentials 
client = OpenAI(
    api_key=get_bearer_token_provider(
        DefaultAzureCredential(), 
        "https://ai.azure.com/.default"
    ),
    base_url=agent_endpoint,
    default_query={"api-version": "v1"}
)

# Send prompt with full conversation history and get response
user_entry = {
            "role": "user",
            "content": user_message if image_url is None else [
                {"type": "input_text", "text": user_message},
                {"type": "input_image", "image_url": image_url}
            ]
        }

response = client.responses.create(
    input={
            "role": "user",
            "content":[
                {"type": "input_text", "text": user_message}
            ]
        }
)

print(response.output_text)
```

For local development, signing in with the Azure CLI enables supported credential libraries to use your developer identity. The identity still needs permission to invoke the agent. An authentication success doesn't guarantee authorization. In a deployed Azure application, prefer a managed identity when supported, with only the required roles. Don't embed passwords, access tokens, or API keys in code. Keep local environment files out of source control when they contain secrets.

If the chosen model and API support images, a client can submit an image along with a text question. The model might recognize visible features, but identification remains uncertain. Compare image-based guesses with reliable reference information.

A model needs conversation context to understand a follow-up such as "Show me a picture of that computer."; so it's common for client applications to maintain a dictionary of previously submitted prompts and responses, and include them in subsequent prompts.

## Validate the user experience

When you have finished writing the code for your application, test it thoroughly to ensure it handles the different kinds of prompts and responses that you require.e.

![Screenshot of a response using code interpreter.](../media/client-app-response.png)

Test the client with:

- A first question and a follow-up that depends on its context.
- A request for each configured tool.
- An image input if the model supports it.
- A tool failure or missing result.
- An unauthorized request or invalid endpoint configuration.

Don't expose credentials or internal diagnostic details to users when reporting failures. Keep appropriate diagnostic information for troubleshooting.

Finally, stop the local test server when finished. Stopping the client doesn't remove billable cloud resources; clean up the lab's Azure resources separately.

::: zone-end
