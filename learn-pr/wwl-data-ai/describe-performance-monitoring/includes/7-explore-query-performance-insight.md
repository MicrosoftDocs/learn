Identifying which queries are consuming the most resources is the first step in any database performance tuning endeavor. In older versions of SQL Server, this required extensive tracing and a series of complex SQL scripts, which could make the process of data gathering cumbersome.

## Identify problematic queries

Query Performance Insight allows the administrator to quickly identity expensive queries. You can navigate to Query Performance Insight in the main blade for your Azure SQL Database in the Intelligent Performance section.

When you open Query Performance Insight, you can view resource-consuming queries, long-running queries, or a custom view. By default, it shows the top five CPU-consuming queries. The custom view supports CPU, duration, and execution count metrics.

You can drill into individual queries by selecting the row within the lower grid. Each row is identified with a unique color that correlates to the color within the bar graph above it.

[![Screenshot of Query Performance Insights.](../media/module-44-optimize-resources-final-16.png)](../media/module-44-optimize-resources-final-16.png#lightbox)

Switching to Long Running Queries, you can see a similar layout as before. In this case, the metrics are limited to the top five queries sorted by duration from the previous 24 hours and is a sum aggregation. In the grid below the graph, you can examine specific queries by selecting the row.

[![Screenshot of a query across multiple executions in Query Performance Insight.](../media/module-44-optimize-resources-final-17.png)](../media/module-44-optimize-resources-final-17.png#lightbox)

Switching to the custom tab offers more flexibility compared to the other two options.

Within this tab, select the metric (CPU, duration, or execution count), time interval, number of queries, and aggregation function to control the visual representation of the data.

[![Screenshot of a custom Dashboard in Query Performance Insight.](../media/module-44-optimize-resources-final-18.png)](../media/module-44-optimize-resources-final-18.png#lightbox)

If we drill into an individual query, we're able to see the query ID and the query itself, as well as the query aggregation type and associated time period. Furthermore, the query ID also correlates to the query ID located within the Query Store. Metrics gleaned from Query Performance Insights can then be easily located within the Query Store itself for deeper analysis or possibly problem resolution if needed.

:::image type="content" source="../media/module-44-optimize-resources-final-19.png" alt-text="Screenshot of the details of Query ID 3204 in Query Performance Insight.":::

While Query Performance Insight doesn't show the query’s execution plan, you can quickly identify that query, and use the information to extract the plan from the Query Store in your database.
