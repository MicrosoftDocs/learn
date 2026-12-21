GitHub Copilot's Inline Chat feature allows you to generate and modify code directly in the Visual Studio Code editor. It is particularly useful for focused changes, such as refactoring a function, improving code readability, or adding error handling, without switching to the full Chat view.

Inline Chat uses the surrounding editor context and any selected code to understand your request. Copilot generates proposed changes that appear as an inline diff, allowing you to review the modifications before keeping or undoing them.

## Understand your code

Before refactoring code, it's important to understand its purpose, how it works, and any dependencies it may have. If you're unfamiliar with the implementation, review its structure and logic before making changes.

You can use GitHub Copilot to investigate existing code and identify potential areas for improvement. For example, you can select a function and use the Explain smart action from the editor context menu to understand how it works. You can also use Copilot Chat to investigate more complex implementation details or explore alternative approaches.

Here are some examples of prompts you can use when investigating code:

```text
Explain how authentication is implemented in this code.

Can this code be updated to improve security?
Identify potential vulnerabilities and suggest improvements.

How can I improve the readability and maintainability of this function?
```

For longer explanations or broader codebase investigations, use the Chat view. You can continue exploring the implementation there before returning to Inline Chat to make targeted changes.

## Use inline chat to refactor code

Use Inline Chat when you want to refactor a specific section of code without leaving the editor. It is particularly useful for changes that can be made within the context of the current file.

For more complex changes involving multiple files, broader codebase exploration, or multiple implementation steps, use the Chat view and Agent mode instead.

To refactor code using Inline Chat, follow these steps:

1. **Open the file that contains the code you want to refactor.**

   Navigate to the relevant file in Visual Studio Code.

2. **Select the code you want to optimize.**

   Highlight the function, method, or block of code that you want Copilot to refactor.

3. **Open an Inline Chat session.**

   Use the **Ctrl+I** keyboard shortcut on Windows or Linux, or **Cmd+I** on macOS. Alternatively, select **Open Inline Chat** from the Chat menu in the title bar.

   > [!NOTE]
   > If the file belongs to an active chat editing session, pressing **Ctrl+I** can open **Ask in Chat** in the Chat view instead of regular Inline Chat. This allows Copilot to use the existing conversation context. To always open regular Inline Chat, set `inlineChat.askInChat` to `false` in Visual Studio Code settings.

4. **Enter a prompt describing the changes you want.**

   For example:

   ```text
   Refactor this code to improve readability and maintainability.
   Separate the data cleansing and printing operations into
   dedicated methods while preserving the existing behavior.
   ```

   Press **Enter** to submit the prompt.

5. **Review the suggested code changes.**

   Copilot generates a proposed update and displays the differences directly in the editor. Review the changes in context to ensure that the refactoring preserves the original functionality and meets your requirements.

6. **Keep or undo the suggested changes.**

   Select **Keep** to retain the proposed changes or **Undo** to discard them.

   You can also provide another prompt to refine the implementation before keeping the changes.

7. **Test the refactored code.**

   Run the application or relevant tests to verify that the updated implementation works correctly and produces the expected results.

The following example demonstrates how to use Inline Chat to refactor a C# method that processes data.

The original method performs data cleansing, constructs a data table, and then prints the contents of the table. Combining several operations in one method can make the implementation harder to maintain and test.

You can refactor the original method by asking Inline Chat to create separate methods for each of the tasks performed in the original method.

Here's the original code:

```csharp
using System;
using System.Data;

public class DataProcessor
{
    public void ProcessData(string item, string price)
    {
        // Cleanse the data
        item = item.Trim();
        price = price.Trim();
        double priceValue = double.Parse(price);

        // Create and print a DataTable
        DataTable table = new DataTable();
        table.Columns.Add("Item", typeof(string));
        table.Columns.Add("Price", typeof(double));
        table.Rows.Add(item, priceValue);

        foreach (DataRow row in table.Rows)
        {
            Console.WriteLine($"Item: {row["Item"]}, Price: {row["Price"]}");
        }
    }
}

// Example usage
class Program
{
    static void Main()
    {
        string item = "  Apple  ";
        string price = "  1.50  ";
        var processor = new DataProcessor();
        processor.ProcessData(item, price);
    }
}
```

To refactor the `ProcessData` method, follow these steps:

1. **Select the `ProcessData` method.**

   Highlight the entire method in the editor.

2. **Open Inline Chat.**

   Press **Ctrl+I** on Windows or Linux, or **Cmd+I** on macOS.

3. **Enter a prompt describing the refactoring requirements.**

   For example:

   ```text
   Refactor the ProcessData method.
   Create separate methods for data cleansing and printing.
   Keep ProcessData as the main method that coordinates
   these operations. Preserve the existing functionality.
   ```

   Press **Enter** to submit the prompt.

4. **Review the suggested code changes.**

   Copilot might suggest a refactored implementation similar to the following:

   ```csharp
   using System;
   using System.Data;

   public class DataProcessor
   {
       public void ProcessData(string item, string price)
       {
           (string cleansedItem, double cleansedPrice) =
               CleanseData(item, price);

           DataTable table = new DataTable();
           table.Columns.Add("Item", typeof(string));
           table.Columns.Add("Price", typeof(double));
           table.Rows.Add(cleansedItem, cleansedPrice);

           PrintData(table);
       }

       private (string, double) CleanseData(
           string item, string price)
       {
           string trimmedItem = item.Trim();
           string trimmedPrice = price.Trim();
           double priceValue = double.Parse(trimmedPrice);

           return (trimmedItem, priceValue);
       }

       private void PrintData(DataTable table)
       {
           foreach (DataRow row in table.Rows)
           {
               Console.WriteLine(
                   $"Item: {row["Item"]}, Price: {row["Price"]}");
           }
       }
   }

   // Example usage
   class Program
   {
       static void Main()
       {
           string item = "  Apple  ";
           string price = "  1.50  ";
           var processor = new DataProcessor();
           processor.ProcessData(item, price);
       }
   }
   ```

   In this example, the refactored implementation separates data cleansing and printing into dedicated methods. This improves modularity and makes the individual operations easier to understand and maintain.

5. **Keep or undo the suggested changes.**

   Review the proposed diff in the editor. If the refactoring meets your requirements, select **Keep** to apply the changes. Otherwise, select **Undo** to discard them or provide another prompt to refine the implementation.

6. **Test the refactored code.**

   Run the application and verify that it produces the expected output. Check that the data cleansing and printing operations work correctly and that the refactoring hasn't introduced errors.

## Summary

GitHub Copilot's Inline Chat feature allows you to make focused code changes directly in the Visual Studio Code editor. You can use it to refactor functions, improve code readability, and modify existing implementations without switching to the full Chat view.

Inline Chat generates proposed changes as an inline diff, allowing you to review, keep, or undo them. For broader investigations and changes involving multiple files, use the Chat view and Agent mode instead.