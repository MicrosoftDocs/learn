Often, when you write code, you need to consult official documentation or other web pages to remember syntax or how to solve a problem. You can also spend hours trying to resolve a problem when the code isn't working. Additionally, you also spend time writing tests and documentation. All these tasks are time consuming. To be more efficient, you could use code snippets or rely on tooling in your integrated development environment (IDE). But is there a better way?

## How does it work?

GitHub Copilot is an AI assistant that you use from within your IDE that’s capable of generating code and much more. GitHub Copilot uses *prompts*. A prompt is natural language text that you type. Copilot uses the text to provide suggestions based on what you type.

A prompt can look like the following example:

```python
# Create a web API using FastAPI with a route to products.
```

Copilot then uses the prompt to generate a response that you can choose to accept or reject. A response to the prompt might look like the following code:

```python
from fastapi import FastAPI
app = FastAPI()

@app.get("/products")
def read_products():
    return []
```

## How it recognizes prompts

Copilot can tell that something is a prompt or an instruction if you:

- Type it as a comment in a code file with a file ending like .py or .js.
- Type a comment in a Python file and wait for Copilot to show a suggestion. To get suggestions in Markdown files, set `markdown` to `true` in the `github.copilot.enable` setting.

## Accepting suggestions

What you get back from Copilot is a *suggestion*, or text that shows itself as gray code, if you use black as your text color. To accept the suggestion, you need to press the <kbd>Tab</kbd> key.

Copilot might suggest more than one thing. To see other suggestions, hover over the suggestion and use the next and previous controls on the toolbar, or press <kbd>Alt+]</kbd> (<kbd>Option+]</kbd> on a Mac).
