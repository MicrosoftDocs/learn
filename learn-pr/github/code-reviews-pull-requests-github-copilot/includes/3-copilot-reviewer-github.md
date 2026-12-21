On GitHub.com, requesting a Copilot review is as simple as adding it from the Reviewers menu. Within seconds, Copilot generates a review that adds valuable context for human reviewers. By default, it's a comment review, not an approval. You can also customize Copilot's behavior by adding a `.github/copilot-instructions.md` file to your repository. These instructions guide Copilot to follow your team's specific review guidelines, so it looks for the same things you do and keeps its suggestions aligned with your standards.

Review comments look and behave like those from teammates: you can react, resolve, or comment on them. Copilot might flag missing type hints, suggest formatting changes, or highlight potential bugs.

By the end of this unit, you'll be able to:

- Request and interpret a Copilot review.
- Apply Copilot's suggested changes.
- Understand the limits of Copilot's role in reviews.

## How to code review on GitHub.com

1. **Open or create a pull request**
   Start by creating a new pull request or navigating to an existing one in your repository.

1. **Add Copilot as a reviewer**
   Under **Reviewers** in the right sidebar, next to **Copilot**, select **Request**. Copilot then reviews your changes. The reviewer entry also shows the review effort level that Copilot uses, such as **Balanced**, which is the default. Higher effort levels give deeper analysis and use more AI credits.

   :::image type="content" source="../media/pull-request-reviewer-copilot-suggestion.png" alt-text="Screenshot of the Reviewers section of a pull request, with Copilot and the Request button." lightbox="../media/pull-request-reviewer-copilot-suggestion.png":::

1. **Wait for the review to complete**
   Copilot begins analyzing your pull request right away. Reviews typically finish in less than 30 seconds, so you'll get results quickly without interrupting your workflow.

1. **Review Copilot's comments**
   Scroll through the pull request to read Copilot's feedback. Copilot posts an overview comment with its assessment, such as **Changes recommended**, a list of open findings with their severity, and the review effort level it used. Suggestions are left as comments on the relevant lines of code. You can select **Commit suggestions** to commit a suggestion directly, select **Add to batch** to commit several suggestions together, or select **Ask** to ask Copilot about the suggestion.

   :::image type="content" source="../media/pull-request-copilot-spelling-suggestion.png" alt-text="Screenshot of a Copilot review comment on a pull request, with a suggested change to the code." lightbox="../media/pull-request-copilot-spelling-suggestion.png":::

1. **Apply Copilot's suggested changes**
   When Copilot flags issues, you can commit fixes directly from the PR interface. For peer review comments, you can use Copilot to generate solutions quickly.

   Example prompt:

     "Suggest a fix for this review comment: Replace `exec()` with a safer function."

   Copilot proposes a patch using `subprocess.run().` The developer tests it locally, commits, and ensures tests pass.

   Copilot can analyze review comments alongside code context to propose high-quality solutions.

1. **Understanding the limits**

   By default, Copilot reviews are advisory and don't approve pull requests or count toward required approvals. When administrators enable Copilot approvals, Copilot can approve the pull request, and that approval counts toward required approvals before merging. Every review includes an approval assessment in the pull request overview comment. It tells you whether Copilot considers the pull request ready to merge. Use Copilot code review to catch issues early, generate actionable suggestions, and speed up routine checks, but rely on human reviewers for architectural decisions, nuanced trade-offs, and final judgment.
   
   Reviewing on GitHub.com is powerful, but you can catch even more issues before code reaches GitHub by using Copilot in your IDE. 
