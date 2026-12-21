In this exercise, we create a new repository using the GitHub template for the Python web API.

## How to set up GitHub Copilot

To use GitHub Copilot, you need to complete the following steps:

1. **GitHub Account**: 
   - Create a GitHub account. Since Copilot is a GitHub service, you need a GitHub account to use it. If you don’t have an account, visit the [GitHub webpage](https://gh.io/) to create one for free.

1. **Sign up and enable GitHub Copilot**:
   - You can set up a GitHub Copilot Free account or subscribe to a paid plan. For learning purposes, the Copilot Free option with usage limits should be sufficient.

   > [!TIP]
   > GitHub Copilot offers a free tier with **2,000 code completions per month and an allowance of AI credits**. To get started in Visual Studio Code, hover over the Copilot icon in the Status Bar, select **Use AI Features**, and follow the sign-in prompts. [Learn more](https://gh.io/copilot). Verified students can get [Copilot Student for free](https://docs.github.com/en/copilot/how-tos/copilot-on-github/set-up-copilot/enable-copilot/set-up-for-students). Verified teachers and maintainers of popular open-source projects get Copilot Pro for free. For details, see [Access Copilot Pro for free as a teacher or open source maintainer](https://docs.github.com/en/copilot/how-tos/copilot-on-github/set-up-copilot/enable-copilot/set-up-for-teachers-and-os-maintainers).

1. **Set up Copilot in your IDE**:
   - GitHub Copilot is available as an extension for major Integrated Development Environments (IDEs), including Visual Studio, Visual Studio Code, JetBrains IDEs, Vim/Neovim, and Xcode.
   - In Visual Studio Code, Copilot is built in. Sign in with your GitHub account. In other IDEs, install the GitHub Copilot extension.

## Environment setup

First you need to launch the Codespaces environment, which comes preconfigured with the GitHub Copilot extension.

1. Open the [Codespace with the preconfigured environment](https://codespaces.new/MicrosoftDocs/mslearn-copilot-codespaces-python?azure-portal=true) in your browser.
1. On the **Create codespace** page, review the codespace configuration settings, then select **Create new codespace**.
1. Wait for the codespace to start. This startup process can take a few minutes.
1. The remaining exercises in this project take place in the context of this development container.

> [!IMPORTANT]
> Personal accounts on GitHub Free include 120 core hours of Codespaces usage each month, which equals 60 hours on a 2-core machine, and 15 GB-month of storage. GitHub Pro includes 180 core hours and 20 GB-month. Organization and enterprise accounts have no included usage. For more information, see [GitHub Codespaces monthly included storage and core hours](https://docs.github.com/billing/managing-billing-for-github-codespaces/about-billing-for-github-codespaces#monthly-included-storage-and-core-hours-for-personal-accounts).

### Python Web API

When complete, Codespaces loads with a terminal section at the bottom. Codespaces installs all the required extensions in your container. Once the package installs are completed, Codespaces executes the `uvicorn` command to start your web application running within your Codespace.

When the web application successfully starts, a message in the terminal shows that the server is running on port 8000 within your Codespace.

### Testing the API

In the **Simple Browser** tab of your Codespace, on the **Containerized Python API** page, select the **Try it out** button. A **FastAPI** page opens in the **Simple Browser** tab that allows you to interact with the API by sending a request using the self-documented page.

To test the API, select the **POST** button and then the **Try it Out** button. Scroll down the tab and select **Execute**. If you scroll down the tab further, you can see the response to your sample request.
