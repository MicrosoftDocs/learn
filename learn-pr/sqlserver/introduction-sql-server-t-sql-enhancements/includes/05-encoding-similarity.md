SQL Server 2025 introduces new functions for string encoding and similarity measurement. These features support data encoding and approximate string matching directly within T-SQL.
They make it easier to detect duplicates, standardize records, or find near matches without relying on external tools or user-defined functions. Base64 is reversible encoding, not encryption, and doesn't protect secrets.

## Overview of encoding and similarity Functions

### BASE64_ENCODE  
Converts a **varbinary** value into a Base64-encoded **varchar** string. Commonly used to safely encode binary data for storage or transmission in JSON payloads and web APIs. To encode a text string, cast it to **varbinary** first: `BASE64_ENCODE(CAST(@text AS VARBINARY(MAX)))`.

### BASE64_DECODE  
Converts a Base64-encoded **varchar** string back into **varbinary**. To recover a text string, cast the **varbinary** result: `CAST(BASE64_DECODE(@encoded) AS NVARCHAR(MAX))`.

Together, these two functions help manage portable data exchange between SQL Server and other systems.

---

> [!NOTE]
> Fuzzy string matching functions are generally available starting with SQL Server 2025 (17.x) CU11. On earlier builds, they are in preview. If they aren't enabled by default on your build, enable `PREVIEW_FEATURES` before use:
>
> ```sql
> ALTER DATABASE SCOPED CONFIGURATION SET PREVIEW_FEATURES = ON;
> ```
>
> They are generally available on Azure SQL Database, Azure SQL Managed Instance, and SQL database in Microsoft Fabric.

### EDIT_DISTANCE  
Computes the number of single-character edits (insertions, deletions, or substitutions) required to change one string into another.

### EDIT_DISTANCE_SIMILARITY  
Converts edit distance into an integer similarity score from 0 (no similarity) to 100 (exact match), computed as `(1 – edit_distance / max_length) × 100` using the Damerau-Levenshtein algorithm.

### JARO_WINKLER_DISTANCE  
Measures the distance between two strings based on transpositions and prefix matches. Commonly used for comparing names or short identifiers.

### JARO_WINKLER_SIMILARITY  
Returns an integer similarity score from 0 (no match) to 100 (exact match) using the Jaro-Winkler algorithm, which gives extra weight to matching characters at the start of the strings.  
It’s useful for matching names, company records, or user input that might contain typos.

---

## Example 1: Encode and decode text

An application needs to represent text as Base64 in an API payload. The following example encodes and decodes a sample value. Don't use Base64 as a substitute for credential storage or encryption.

### Query: Encode and Decode Example

```sql
DECLARE @ApiKey VARCHAR(100) = 'AppKey-2025-SECURE';
DECLARE @Encoded VARCHAR(MAX);
DECLARE @Decoded VARCHAR(MAX);

-- Encode the sample text (cast varchar to varbinary first)
SET @Encoded = BASE64_ENCODE(CAST(@ApiKey AS VARBINARY(MAX)));

-- Decode using the original character type
SET @Decoded = CAST(BASE64_DECODE(@Encoded) AS VARCHAR(MAX));

SELECT @ApiKey AS OriginalValue, @Encoded AS EncodedValue, @Decoded AS DecodedValue;
```

### Results

| OriginalValue | EncodedValue | DecodedValue |
|----------------|--------------|--------------|
| AppKey-2025-SECURE | QXBwS2V5LTIwMjUtU0VDVVJF | AppKey-2025-SECURE |

This example encodes text for transfer and decodes it using the original character type, all within T-SQL.

---

## Example 2: Compare Strings for Similarity

A data quality engineer needs to detect near-duplicate entries in a customer table caused by inconsistent data entry.  
Using SQL Server 2025’s similarity functions, it’s possible to identify records that differ only slightly, such as typos or extra spaces.

### Sample Data

| CustomerID | CustomerName |
|-------------|--------------|
| 1 | Jonathon Smith |
| 2 | Jonathan Smith |
| 3 | J. Smith |
| 4 | John Smith |

### Query: Compare Names with Similarity Functions

```sql
SELECT 
    A.CustomerName AS NameA,
    B.CustomerName AS NameB,
    EDIT_DISTANCE(A.CustomerName, B.CustomerName) AS EditSteps,
    EDIT_DISTANCE_SIMILARITY(A.CustomerName, B.CustomerName) AS EditSimilarity,
    JARO_WINKLER_SIMILARITY(A.CustomerName, B.CustomerName) AS JaroScore
FROM dbo.Customers A
JOIN dbo.Customers B
    ON A.CustomerID < B.CustomerID
ORDER BY EditSimilarity DESC;
```

### Results

| NameA | NameB | EditSteps | EditSimilarity | JaroScore |
|--------|--------|-----------|----------------|-----------|
| Jonathon Smith | Jonathan Smith | 1 | 93 | 97 |
| Jonathon Smith | John Smith | 4 | 71 | 83 |
| Jonathan Smith | John Smith | 4 | 71 | 83 |
| J. Smith | John Smith | 3 | 70 | 87 |
| Jonathon Smith | J. Smith | 7 | 50 | 68 |
| Jonathan Smith | J. Smith | 7 | 50 | 68 |

This output shows that "Jonathon Smith" and "Jonathan Smith" are nearly identical, while "J. Smith" and "John Smith" share partial similarity.  
These scores can help identify probable duplicates before merging or cleaning data.

---

## Example 3: Combining Encoding and Similarity

In some systems, encoded identifiers need to be compared indirectly. By decoding and then applying similarity, you can still detect patterns or duplicates across encoded data.

```sql
DECLARE @Encoded1 NVARCHAR(MAX) = BASE64_ENCODE(CAST('User-713' AS VARBINARY(MAX)));
DECLARE @Encoded2 NVARCHAR(MAX) = BASE64_ENCODE(CAST('User-713X' AS VARBINARY(MAX)));

SELECT 
    @Encoded1 AS EncodedA,
    @Encoded2 AS EncodedB,
    EDIT_DISTANCE_SIMILARITY(
        CAST(BASE64_DECODE(@Encoded1) AS VARCHAR(MAX)),
        CAST(BASE64_DECODE(@Encoded2) AS VARCHAR(MAX))
    ) AS EditSimilarity;
```

### Result

| EncodedA | EncodedB | EditSimilarity |
|-----------|-----------|----------------|
| VXNlci03MTM= | VXNlci03MTNY | 88 |

This example shows that even after decoding Base64 values, SQL Server can compute similarity scores without extra processing layers.

---

## Summary

SQL Server 2025 extends T-SQL with built-in functions for Base64 encoding and string similarity analysis.  
Developers can now encode, decode, and compare strings directly in SQL queries to enhance data quality, detect near duplicates, and handle text transformations.
These tools simplify tasks that previously required external scripts or CLR integration, improving both performance and maintainability for text-heavy workloads.
