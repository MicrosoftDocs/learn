This unit explores ways that you can maximize your interaction with GitHub Copilot in your development environment. By understanding the service's features and capabilities, you learn how to use it effectively.

The following sections describe the various ways to trigger and use GitHub Copilot, along with examples and shortcuts to help you get the most out of it.

## Inline suggestions

Inline suggestions are the most immediate form of assistance in Copilot. As you type, Copilot analyzes your code and context to offer real-time code completions. This feature predicts what you might want to write next and displays suggestions in a subtle, unobtrusive way.

The suggestions that Copilot offers appear as grayed-out text ahead of your cursor.

- To accept a suggestion, select the `Tab` key. To accept only the next word, select `Ctrl+Right arrow` (Windows or Linux) or `Cmd+Right arrow` (Mac).
- To reject a suggestion, keep typing or select the `Esc` key.

Inline suggestions are especially useful when you're working on repetitive tasks or you need quick boilerplate code.

Here's an example:

```python
def calculate_average(numbers):
    # Start typing here and watch Copilot suggest the function body
```

## Command palette

The command palette provides quick access to Copilot and chat commands, so you can perform tasks with only a few keystrokes.

1. Open the command palette in Visual Studio Code by selecting `Ctrl+Shift+P` (Windows or Linux) or `Cmd+Shift+P` (Mac).
1. Enter **Chat** or **Copilot** to see available commands, such as opening the Chat view, starting inline chat, or managing Copilot settings.
1. Select a command to run it.

For example, searching for **Copilot** can show commands such as **Chat: New Copilot CLI Session**, while searching for **Chat** can show **Chat: Open Chat** and session-management commands. Available commands vary depending on installed extensions and settings.

## Copilot chat

Copilot chat is an interactive feature that enables you to communicate with Copilot by using natural language. You can ask questions or request code snippets, and Copilot provides responses based on your input.

1. Open the Copilot chat panel in your IDE.
1. Enter questions or requests in natural language, and then evaluate the Copilot response.

For example, you might enter: "How do I implement a binary search in Python?" Copilot chat is ideal for exploring new coding concepts or getting help with unfamiliar syntax.

Copilot might respond with:

```python
def binary_search(arr, target):
    left, right = 0, len(arr) - 1
    while left <= right:
        mid = (left + right) // 2
        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            left = mid + 1
        else:
            right = mid - 1
    return -1
```

## Inline chat

Inline chat enables context-specific conversations with Copilot directly within your code editor. You can use this feature to request code modifications or explanations without switching contexts.

1. Place your cursor where you want assistance.
1. Use the keyboard shortcut `Ctrl+I` (Windows or Linux) or `Cmd+I` (Mac) to open inline chat.
1. Ask questions or request changes specific to that code location.
1. Review the change that Copilot shows in the editor, and then select **Keep** to accept it or **Undo** to discard it.

Inline chat helps you focus on a specific section of your code and receive targeted advice. In inline chat, describe what you want in natural language. For example:

```python
# Select the function, open inline chat, and enter: Explain what this function does
def calculate_average(numbers):
```

### Slash commands

Slash commands are shortcuts that allow you to quickly perform actions in Copilot. These commands provide a convenient way to interact with Copilot without needing to navigate through menus.

To see the commands available in your session, type `/` in the chat input. Available commands vary by IDE, app, and session type. Here are some common slash commands in the VS Code Chat view:

- `/plan` - Researches a task and proposes a plan before making changes.
- `/compact` - Summarizes earlier conversation context to free up space in the context window.
- `/clear` - Archives the current chat and starts a new one.
- `/fork` - Copies the conversation and its history so you can explore another approach.

Installed skills also appear in the list, and you can run a skill by typing `/` followed by its name.

Other surfaces offer their own commands. For example, the GitHub Copilot app includes `/review` to review changes in the current session and `/skills` to manage skills.

## Comments to code

Copilot uses natural language processing to convert comments into code. You can describe the functionality that you want in a comment. When you select the `Enter` key, Copilot generates code based on your description.

Here's an example:

```python
# Function to reverse a string
def reverse_string(s):
    # Copilot suggests the function body here
```

```python
## Function to reverse a string
def reverse_string(s):
    return s[::-1]
```

This approach is beneficial for drafting code quickly, especially when your task is straightforward.

## Multiple suggestions

For complex code snippets, Copilot can offer multiple alternatives.

1. When Copilot offers a suggestion, hover over it to see the toolbar.
1. Use the next and previous controls on the toolbar, or use `Alt+]` (Windows/Linux) or `Option+]` (Mac), to cycle through alternatives.

Multiple suggestions help you explore different coding approaches and select the most appropriate one.

## Explanations

Understanding existing code is crucial, especially in large projects. You can use the **Explain** action to get explanations for code snippets.

1. Select a block of code.
1. Right-click the code block, and then select **Explain** on the shortcut menu.
1. Read the explanation that Copilot provides for the selected code, and ask follow-up questions in chat if needed.

This feature is useful for learning purposes and when you're reviewing code that someone else wrote.

## Code review

You can also ask Copilot to review a selection of code and suggest improvements by using the **Review** action.

1. Select a block of code.
1. Right-click the code block, and then select **Review** on the shortcut menu.
1. Inspect the review comments that appear inline in the editor and in the **Comments** panel.
1. Apply or discard each suggestion, and then run your tests to confirm the changes.

Copilot review can miss issues, so it doesn't replace running tests or a review by a teammate.

## Automated test generation

Unit tests are essential for ensuring code quality and reliability. Copilot can save you time and effort by generating unit tests for your functions or classes.

1. Select a function or class.
1. Open the Chat view or inline chat, and ask Copilot to write tests. For example, enter: "Write unit tests for this function using pytest."
1. Review the test cases that Copilot suggests, and then run them to confirm that they pass and check the behavior you expect.

Here's an example:

```python
def add(a, b):
    return a + b

# Copilot might generate a test like this:
def test_add():
    assert add(2, 3) == 5
    assert add(-1, 1) == 0
    assert add(0, 0) == 0
```

Automated test generation helps you maintain code integrity and catch bugs early in the development process.

Keep in mind that Copilot learns from context. Keeping your code well structured and commented helps Copilot provide more accurate and relevant assistance. The more you interact with Copilot, the better it becomes at understanding your coding style and preferences.
