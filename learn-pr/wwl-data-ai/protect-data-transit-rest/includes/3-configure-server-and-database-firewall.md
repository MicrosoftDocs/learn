Firewalls limit network access to protected resources. Azure SQL Database provides a public endpoint for the logical server, such as `yourservername.database.windows.net`. Clients connect through regional gateway IP addresses, which route connections to the appropriate database.

## How firewall works

As shown in the following diagram, connection attempts coming from the internet and Azure must go through the firewall before they reach your server or database.

:::image type="content" source="../media/module-33-security-final-05-2.png" alt-text="Database and server firewall diagram for Azure SQL Database.":::

Azure provides built-in firewalls to limit access in order to protect your database and your data. In Azure SQL Database there are two distinct sets of firewall rules: server-level firewall rules and database-level firewall rules.

### Server-level firewall rules

Both server-level and database-level firewalls use IP address rules to control network access. Allowing a client IP address doesn't authenticate the user or grant database permissions. Each client must still authenticate and have the required permissions. For most companies, the client IP address seen by the firewall is their outbound public IP address.

Server-level firewalls are configured to allow users to connect to all databases on the server. Database level firewalls are used to grant or block specific IP Addresses from accessing specific databases.

Server level firewall rules can be configured using the Azure portal or using the `sp_set_firewall_rule` stored procedure from within the *master* database.

 > [!NOTE]
 >The **Allow Azure Services and resources to access this server** server setting counts as a single firewall rule when enabled.

### Database-level firewall rules

You create and manage database-level firewall rules only through T-SQL, using `sp_set_database_firewall_rule` in the database you want to configure. This applies to both the `master` database and user databases. Before you create database-level rules, you must configure the first server-level firewall rule. For details, see [Azure SQL Database IP firewall rules](/azure/azure-sql/database/firewall-configure).

Upon connection, Azure SQL Database first checks for a database-level firewall rule corresponding to the database name specified in the connection string. If no matching rule allows the client IP address, the firewall then checks the server-level IP firewall rules. Server-level IP firewall rules apply to all databases on the server. If a matching rule is found at either level, the connection proceeds to authentication.

If neither exist and the user is connecting through SQL Server Management Studio, they'll be prompted to create a firewall rule.

:::image type="content" source="../media/module-33-security-final-15.png" alt-text="New Firewall Rule Screen from SQL Server Management Studio.":::

## Virtual network endpoints

Virtual network endpoints allow traffic from a specific Azure Virtual Network. These rules apply at the server level, not the database level.

Additionally, the service endpoint applies to only one region, which is the underlying endpoint’s region.

Another important consideration is that the virtual network connecting to the Azure SQL Database must have outbound access to the database's public IP address. This can be configured using service tags for Azure SQL Database.

## Private link

The Private Link feature allows you to connect to Azure SQL Database and other PaaS offerings using a private endpoint.

A private endpoint allows for a connection to your Azure SQL Database to go entirely over the Azure backbone network and not over the public internet.

This feature provides a private IP address on your Virtual Network. Another feature of private link is that it allows for Azure Express Route connections through that circuit.

Private link offers several benefits including cross-region private connectivity and protection against data leakage by only allowing connections to specific resources.
