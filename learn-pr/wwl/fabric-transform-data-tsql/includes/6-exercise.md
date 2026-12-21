In this exercise, you write T-SQL queries to filter, join, and aggregate staging data in a Fabric warehouse. You create a view for reusable transformation logic, build a stored procedure with parameters for repeatable processing, and create and load dimensional tables. The exercise reinforces the query, view, stored procedure, and dimensional modeling techniques covered in this module.

> [!NOTE]
> You need a tenant with Fabric enabled, access to a paid or trial Fabric capacity, and permission to create the workspace and warehouse used in the exercise. You also need permission to create and modify SQL objects in that warehouse. A lakehouse SQL analytics endpoint isn't a substitute because this exercise writes data. For information about trial availability and requirements, see [Getting started with Fabric](/fabric/get-started/fabric-trial).

The exercise supplies the setup instructions and sample staging data. The conceptual examples in this module illustrate transformation patterns; they aren't a complete setup script to run in order.

As you complete the existing tasks, check that your queries return the intended grain and totals, your view shares the expected logic, your stored procedure refreshes the selected period, and your fact rows link to the intended dimension records. If results differ, inspect filters, join matches, and load state before assuming the query syntax is the problem.

This lab takes approximately **45** minutes to complete.

Launch the exercise and follow the instructions.

[![Button to launch exercise.](../media/launch-exercise.png)](https://go.microsoft.com/fwlink/?linkid=2361022)
