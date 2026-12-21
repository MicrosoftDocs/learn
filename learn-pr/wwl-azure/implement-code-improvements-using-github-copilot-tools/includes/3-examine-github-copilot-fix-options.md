GitHub Copilot provides quick fix options that address coding issues, test failures, and problems detected in the command terminal. Quick fix options include:

- Smart action: The **Fix** smart action is a contextual action that can be used to fix coding errors without writing a prompt.
- Slash command: The `/fix` slash command is available in the Ask agent, Inline Chat sessions, and the Quick Chat window.
- Code actions: "Fix" code actions, such as **Fix using Copilot**, are displayed in the Visual Studio Code interface when GitHub Copilot detects certain issues.

> [!NOTE]
> The Visual Studio Code context menu for GitHub Copilot is actively being updated. The **Fix** smart action may not appear in the context menu location described in this unit. If the **Fix** option isn't available in the context menu, you can perform the same action by selecting your code and entering a prompt like "fix this code" directly in the Chat view.

## Fix coding issues using the Fix smart action

The **Fix** smart action is accessible from the context menu in the editor, and can be used to address coding issues without writing a prompt.

To fix a coding issue using the **Fix** smart action:

1. Open your application code file.

1. Select the code you want to fix.

1. Right-click the selected code, and then select **Generate Code > Fix**.

    GitHub Copilot opens an Inline Chat session to display a code update suggestion directly in the editor. Select **Accept** or **Close** to accept or discard the suggested fix.

1. Optionally, refine the suggested code update by submitting a prompt that provides additional context.

Alternatively, if there's a compile or linting problem in a code file, GitHub Copilot shows a code action (sparkle icon) in the editor when you hover the mouse pointer over the issue.

![Screenshot showing "Fix using Copilot" action in the editor.](../media/github-copilot-smart-action-fix-compile-linting-problem.png)

## Fix testing errors

GitHub Copilot integrates with the Test Explorer in VS Code and can help with fixing failing tests.

1. In the Test Explorer, hover over a failing test.

1. Select the **Fix Test Failure** button (sparkle icon).

1. Review and apply GitHub Copilot's suggested fix.

Alternatively, you can:

1. Open the Chat view.

1. Enter the `/fixTestFailure` command.

1. Follow GitHub Copilot's suggestions to fix the test.

> [!NOTE]
> The Agent monitors test output and can attempt to fix and rerun failing tests. This can help you identify and resolve issues in your code. Each additional model call can consume GitHub AI Credits based on the model and the input, output, and cached tokens processed. Monitor usage during repeated attempts, and review the proposed fixes before accepting them.

## Fix terminal errors

When a command fails to run in the terminal, GitHub Copilot displays a sparkle icon in the gutter that offers a Quick Fix to explain what happened.

![Screenshot showing "Fix using Copilot" action in the terminal.](../media/github-copilot-fix-terminal-errors.png)

## Summary

GitHub Copilot provides quick fix options that address coding issues, test failures, and problems detected in the command terminal. Quick fix options include the Fix smart action, the `/fix` slash command, and "Fix" code actions. The Fix smart action is accessible from the context menu in the editor, and can be used to address coding issues without writing a prompt. The Fix smart action can also be used to fix testing errors and terminal errors.
