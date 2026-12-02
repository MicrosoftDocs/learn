This unit explains how to sign up for GitHub Copilot, how to configure GitHub Copilot by using VS Code, and how to troubleshoot GitHub Copilot by using VS Code.

## Sign up for GitHub Copilot

Before you can start using GitHub Copilot, you need to sign in with a GitHub account that has access to GitHub Copilot.

To get started, select your GitHub profile photo, and then select **Settings**. Copilot is on the left menu under **Code, planning, and automation**.

After you sign up, you can use GitHub Copilot in your preferred environment. GitHub.com doesn't need an extension. GitHub Copilot is built into VS Code, so you don't need to install an extension manually. Visual Studio 2022 version 17.10 and later includes Copilot by default. For JetBrains IDEs, Eclipse, Xcode, and Neovim, you install the GitHub Copilot extension or plugin for that environment. You can also use Copilot in your terminal with GitHub Copilot CLI and on your desktop with the GitHub Copilot app.

The exercise that you'll complete in the next unit uses VS Code.

If you're using a different environment, you can find specific links to set up other environments in the "References" section at the end of this module.

## Configure GitHub Copilot in VS Code

### Set up GitHub Copilot in VS Code

If you're using Copilot in VS Code for the first time, follow these steps:

1. Open VS Code. In the Status Bar at the bottom of the window, hover over the Copilot icon, and then select **Use AI Features**.
1. Choose a sign-in method and follow the prompts to sign in to your GitHub account. If your organization provides Copilot, use the account associated with that organization.

   If your Copilot subscription is associated with a GitHub Enterprise (GHE) account, choose **Continue with GHE.com**, and then enter your GHE instance URL and credentials.

   If your account already has a Copilot subscription, VS Code uses it. Otherwise, eligible accounts are signed up for Copilot Free, which provides a monthly allowance of inline suggestions and AI credits.

1. Open a project and use the Chat view to ask Copilot to explain some of your code. Check the response against your code.

For more information, see [Set up GitHub Copilot in VS Code](https://code.visualstudio.com/docs/setup/copilot).

### Enable or disable inline suggestions in VS Code

After setup, you can control ghost text suggestions (code completions as you type) and next edit suggestions from the Copilot menu.

1. In the VS Code Status Bar, select the Copilot icon.

    :::image type="content" source="../media/status-icon-visual-studio-code.png" alt-text="Screenshot of the GitHub Copilot status icon in the Visual Studio Code status bar when Copilot is enabled." border="false":::

1. Under **Inline Suggestions**, select or clear **Ghost text suggestions** to enable or disable code completions.
1. To control completions for the active editor's language, use the language-specific checkbox, such as **Ghost text suggestions for Markdown**.
1. Select or clear **Next edit suggestions** to enable or disable suggestions for related code edits.

You can also configure inline suggestions for specific languages by using the `github.copilot.enable` setting in the Settings editor.

## Troubleshoot GitHub Copilot in VS Code

In VS Code, the log files are useful for diagnosing connection problems. The GitHub Copilot extension stores the log files in the standard log location for VS Code extensions. You can find the log files by opening the command palette and then entering either **Developer: Open Log File** or **Developer: Open Extensions Logs Folder**.

In rare cases, errors might not be logged in the regular locations. If you encounter errors and nothing is in the logs, you might try to view the logs from the process that's running VS Code and the extension. This process enables you to view the Electron logs. You can find these logs by selecting **Help** > **Toggle Developer Tools** in VS Code.

Network restrictions, firewalls, or your proxy might cause problems when you're connecting to GitHub Copilot. If a problem occurs, use the following steps to open a new editor with the relevant information that you can inspect yourself or share with the support team:

1. Open the VS Code command palette, and then:

    - For Mac, use `Shift+Command+P`.
    - For Windows or Linux, use `Ctrl+Shift+P`.
1. Enter **Diagnostics**, and then select **GitHub Copilot: Collect Diagnostics** from the list.

For more information on how to troubleshoot in other environments, check out the "References" section at the end of this module.
