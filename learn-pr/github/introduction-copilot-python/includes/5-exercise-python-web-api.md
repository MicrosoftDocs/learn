Let's explore how you can modify a Python repository using code suggestions from GitHub Copilot to create an interactive HTML form and an Application Programming Interface (API) endpoint. By working with this repository, you quickly get hands-on with a Python web app that serves an HTTP API that generates a pseudo-random token, commonly used in identification routines.

## What is an API?

An API acts as the intermediary that allows different applications to communicate with each other. For example, a weather website can either share historical data or provide forecast functionality through its API. Using the API, you can embed the data into your website or create an application sharing weather data with other features.

## Extend the Web API

The API already has a single endpoint to generate a token. Let's update the API by adding a new endpoint that accepts text and returns a checksum of the text.

>[!NOTE]
> For this exercise, use the [Codespace with the preconfigured environment](https://codespaces.new/MicrosoftDocs/mslearn-copilot-codespaces-python?azure-portal=true) in your browser.


### Step 1: Add a Pydantic model

Go to the `webapp/main.py` file, and add a comment so that GitHub Copilot can generate a `Pydantic` model for you. The generated model should look like this example:

```python
class Text(BaseModel):
    text: str
```

### Step 2: Generate a new endpoint

Next, generate a new endpoint with GitHub Copilot by adding the comment:

```python
# Create a FastAPI endpoint that accepts a POST request with a JSON body containing a single field called "text" and returns a checksum of the text
```

### Step 3: Check the imports

The `webapp/main.py` file already imports the `base64` and `os` modules. If the generated endpoint uses a module that isn't imported yet, the application can crash. Use GitHub Copilot Chat to ask Copilot to help you add the missing import.

Finally, verify the new endpoint is working. Try it out by going to the `/docs` endpoint and confirming that the endpoint shows up.

Congratulations, through the exercise, you not only used Copilot to generate code, but you also did it in an interactive and fun way! You can use GitHub Copilot to generate code, write documentation, test your applications, and more.

When you finish the exercise in GitHub, return here for:
> [!div class="checklist"]
> * A quick knowledge check
> * A summary of what you've learned
> * A badge for completing this module
