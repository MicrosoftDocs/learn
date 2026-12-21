In this unit, we'll cover how GitHub Copilot handles data for different environments, features and configurations.

## Data handling for GitHub Copilot code suggestions
How long GitHub keeps prompts and suggestions from code completions in the code editor depends on your Copilot plan and settings. For current retention details, see the [GitHub Copilot Trust Center](https://copilot.github.trust.page).

GitHub can use interaction data from Copilot Free, Copilot Pro, Copilot Pro+, and Copilot Max to train AI models, unless you disable **Allow GitHub to use my data for AI model training** in your Copilot settings. GitHub doesn't use Copilot Business or Copilot Enterprise data to train AI models.

## Data handling for GitHub Copilot chat
GitHub Copilot Chat operates as an interactive platform, allowing developers to engage in conversational interactions with the AI assistant to receive coding assistance. Here are the steps that it carries out which might be distinct from other features like code completion:

- **Formatting**: Copilot meticulously formats the generated response for optimal presentation within the chat interface. It highlights code snippets to improve readability and may include options for direct integration into your code. Copilot showcases the formatted response in the Copilot Chat window within the IDE, allowing you to easily review and interact with the provided information.
- **User engagement**: You can actively engage with the response by asking follow-up questions, requesting clarifications, or providing additional input. The chat interface maintains a conversation history to facilitate contextual understanding in subsequent interactions.
- **Data retention**: How long GitHub keeps chat inputs and outputs depends on your Copilot plan, your settings, and where you use Copilot, such as the code editor, Copilot CLI, or GitHub.com.
> [!NOTE]
> Retention periods can change. For current details, see the [GitHub Copilot Trust Center](https://copilot.github.trust.page).


## Prompt types supported by GitHub Copilot Chat

GitHub Copilot Chat processes a wide range of coding-related prompts, demonstrating its versatility as a conversational coding assistant. Here are some common input types:

- **Direct Questions**: You can ask specific questions about coding concepts, libraries, or troubleshooting issues. For example, "How do I implement a quick sort algorithm in Python?" or "Why is my React component not rendering?"
- **Code-Related Requests**: You can request code generation, modification, or explanation. Examples include "Write a function to calculate factorial," "Fix this error in my code," or "Explain this code snippet."
- **Open-Ended Queries**: You can explore coding concepts or seek general guidance by asking open-ended questions like "What are the best practices for writing clean code?" or "How can I improve the performance of my Python application?"
- **Contextual Prompts**: You can provide code snippets or describe specific coding scenarios to seek tailored assistance. For instance, "Here's a part of my code, can you suggest improvements?" or "I'm building a web application, can you help me with the authentication flow?"

Copilot Chat's ability to process diverse input types enhances its utility as a comprehensive coding companion.


## Limited context windows


:::image type="content" source="../media/4-copilot-data-limited-context-window.png" alt-text="Illustration of GitHub Copilot context window.":::

While GitHub Copilot Chat excels at understanding and responding to prompts, it's essential to acknowledge the limitation of context windows. This refers to the amount of surrounding code and text the model can process simultaneously to generate suggestions.
Each model has its own context window, and the sizes change as models change.

Despite these advancements, you should be mindful of context window limitations when crafting prompts. Breaking down complex problems into smaller, more focused queries or providing relevant code snippets can significantly enhance the model's ability to provide accurate and helpful responses.
