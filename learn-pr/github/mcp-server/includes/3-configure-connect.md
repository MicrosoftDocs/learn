In this unit, you'll learn how to set up and use GitHub MCP Server in Visual Studio Code so you can bring AI-powered workflows directly into your development environment. You'll learn:

- How to set up using OAuth or a Personal Access Token (PAT)

- Optional local setup using Docker for more control

- How to use GitHub MCP Server with Copilot Chat for AI-powered productivity

- Common troubleshooting steps 

## Set up GitHub MCP Server in VS Code

### Use OAuth

Now that you know what GitHub MCP Server can do, let's walk through how to set it up in Visual Studio Code so you can start using it immediately. This will let you integrate your preferred AI-powered workflows directly into your coding environment without complex setup. 

1. In Visual Studio Code, open the Command Palette by pressing Ctrl+Shift+P (Windows/Linux) or Cmd+Shift+P (Mac).
1. Type MCP: add server and press Enter.
1. From the list, select **HTTP (HTTP or Server-Sent Events)**.
1. In the **Server URL** field, enter https://api.githubcopilot.com/mcp/, then press Enter.
1. When prompted to enter a **Server ID**, you can press Enter to use the default or type a custom ID if you prefer.
1. Select where to save the configuration: **Global** makes the server available in all workspaces. **Workspace** saves it for the current project.
1. A prompt will appear asking you to authorize with GitHub using OAuth. Select **Allow** and sign in to your GitHub account if prompted.

After setup, GitHub MCP Server will be ready to use with your projects in VS Code. You can now start using AI-powered tools and workflows to automate tasks, manage issues, and analyze your code directly within your editor, helping you stay focused on your work while GitHub MCP Server handles the heavy lifting in the background.

### Use Personal Access Token

In order to use Personal Access Token (PAT) for advanced control, you can follow these steps:

1. Create a PAT with repo and read: packages scope in your GitHub account.
1. You'll follow the same steps above, but cancel OAuth when prompted.
1. In your configuration file, add:

    ```json
    "headers": {
      "Authorization": "Bearer ${input:github_token}"
    }
    ```

1. Next, add an input prompt to securely enter your token:

    ```json
    "inputs": [
      {
        "id": "github_token",
        "type": "promptString",
        "description": "GitHub Personal Access Token",
        "password": true
      }
    ]
    ```

1. Finally, restart the MCP server in VS Code and enter your PAT when prompted.
1. The MCP server will now be configured to use the PAT for authorization.

## Local MCP server setup with Docker (optional)

If your enterprise uses GitHub Enterprise Server with PAT restrictions, you can only access the API scopes allowed by your organization's policy. If all endpoints are restricted, the MCP Server won't be available, check with your admin if you're unsure.

For local use, the MCP Server requires Docker. You can sign in with OAuth on first use, or you can authenticate with a personal access token (PAT).

1. Confirm that Docker is installed and running on your system.
1. Choose one of the following authentication options.

### Sign in with OAuth

On github.com, the official Docker image supports OAuth without a PAT or your own OAuth application. The server provides a sign-in link through VS Code on first use and keeps the token in memory only. Docker needs a fixed callback port published to your local machine so browser-based sign-in can complete.

1. Add the following configuration to `.vscode/mcp.json`. It publishes callback port 8085 to your local machine's loopback interface only. Don't set `GITHUB_PERSONAL_ACCESS_TOKEN` for this option, because it takes precedence over OAuth.

    ```json
    {
      "servers": {
        "github": {
          "command": "docker",
          "args": [
            "run",
            "-i",
            "--rm",
            "-p",
            "127.0.0.1:8085:8085",
            "-e",
            "GITHUB_OAUTH_CALLBACK_PORT",
            "ghcr.io/github/github-mcp-server"
          ],
          "env": {
            "GITHUB_OAUTH_CALLBACK_PORT": "8085"
          }
        }
      }
    }
    ```

1. Start or restart the MCP server in VS Code, request a task that uses one of its tools, and follow the sign-in link to authorize access in your browser.

For the [Docker OAuth setup](https://github.com/github/github-mcp-server/blob/main/docs/oauth-login.md#running-in-docker), device-code fallback, and GitHub Enterprise Server requirements, see the local server OAuth guide. Hosts other than github.com require your own OAuth application.

### Authenticate with a PAT

If you prefer to use a PAT, the token takes precedence over OAuth.

1. Generate a PAT with the necessary scopes.
1. Use the following configuration to run the server locally:

    ```json
    {
      "inputs": [
        {
          "type": "promptString",
          "id": "github_token",
          "description": "GitHub Personal Access Token",
          "password": true
        }
      ],
      "servers": {
        "github": {
          "command": "docker",
          "args": [
            "run",
            "-i",
            "--rm",
            "-e",
            "GITHUB_PERSONAL_ACCESS_TOKEN",
            "ghcr.io/github/github-mcp-server"
          ],
          "env": {
            "GITHUB_PERSONAL_ACCESS_TOKEN": "${input:github_token}"
          }
        }
      }
    }
    ```

1. Restart the MCP server and enter your PAT when prompted to complete the setup.

## Troubleshooting

If you encounter issues while using GitHub MCP Server, here are some practical checks:

- Confirm that you're signed into your GitHub account within VS Code.
- If using a PAT, ensure it has the correct scopes and is entered correctly.
- Double-check your configuration for any typos or missing fields.
- If using Docker, ensure it's installed and actively running.
- Try restarting VS Code or the MCP Server to resolve temporary connection issues.
