# Technical Assignment

This repository contains solutions for the three questions in the technical assignment:

1. Python Web Scraping
2. SQL and Database
3. Unix Shell Scripting

---

## Project Structure

```text
technical-assignment/
├── README.md
├── question1/
│   └── scraper.py
├── question2/
│   └── queries.sql
└── question3/
    └── companies.sh
```
Question 1 - Python Web Scraping
Description

The Python program searches the MDComputers website using a search term provided by the user.

It:

Accepts the search term at runtime.
Constructs the MDComputers search request dynamically.
Retrieves the search-results page.
Parses the HTML using BeautifulSoup.
Extracts product names and selling prices.
Displays the results in a readable format.
Handles basic request failures and empty search results.

The search term is not hard-coded.

Prerequisites
Python 3.8 or later
Internet connection
Installation

Install the required Python packages:

pip install requests beautifulsoup4
Running the Program

From the repository root:

python question1/scraper.py

The program will prompt for a search term:

Enter search term: external hard drive
Example Output
Products found for 'external hard drive':
======================================================================

1. Product Name
   Selling Price: ₹9,999
----------------------------------------------------------------------

2. Product Name
   Selling Price: ₹12,499
----------------------------------------------------------------------

The exact products and prices may change because MDComputers is a live website.

Error Handling

The program handles:

Empty search terms
HTTP request failures
Connection errors
Request timeouts
Cases where no products are found
Assumptions and Limitations
The scraper depends on the current HTML structure of the MDComputers search-results page.
If MDComputers changes its HTML structure, the HTML selectors may need to be updated.
The website may restrict automated requests, which can result in an HTTP 403 response.
Product names and prices can change because the website is live.
---------------------------------------------------------------------------------------------------
Question 2 - SQL and Database
Description

The SQL queries are written for the public Rfam MySQL database.

The queries answer the following:

2A: Count the different Acacia plant types present in the taxonomy table.
2B: Determine which type of wheat has the longest DNA sequence.
2C: Generate a list of Rfam families with a maximum DNA sequence length greater than 1,000,000, sorted by sequence length in descending order, and return page 9 with 15 results per page.

The queries use relevant Rfam tables including:

family
rfamseq
full_region
taxonomy
Prerequisites
Access to the Rfam public MySQL database
MySQL client or MySQL Workbench
Database Connection

Open:

question2/queries.sql

in MySQL Workbench or another MySQL client.

Run each query separately and verify the returned results.

Query Pagination

Question 2C requires 15 results per page and page 9.

The offset is calculated as:

(9 - 1) × 15 = 120

Therefore:

LIMIT 15 OFFSET 120

returns records 121 through 135 after the required sorting.

Assumptions and Limitations
The queries depend on the current Rfam database schema.
The Rfam public database is updated with new releases, so query results may change over time.
The queries should be tested against the public Rfam database before submission.
Question 3 - Unix Shell Scripting
Description

The shell script processes the S&P 500 companies CSV dataset.

The script:

Accepts the CSV URL as a command-line argument.
Downloads the CSV dataset.
Processes the CSV data.
Extracts company name, headquarters location, and founding year.
Sorts the records by founding year.
Displays the processed information in a readable format.
Handles missing arguments and download/processing errors.
Prerequisites
Bash
Git Bash, Linux, macOS, WSL, or another Unix-like environment
curl
Python 3
Running the Script

From the repository root, make the script executable:

chmod +x question3/companies.sh

Run it with the dataset URL:

./question3/companies.sh "https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

Alternatively:

bash question3/companies.sh "https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"
Example Output
Downloading dataset...

Founded    | Company                                       | Location
----------------------------------------------------------------------------------------------------
1781       | Example Company                               | Example Location
1816       | Example Company                               | Example Location
...

The actual output depends on the current version of the dataset.

Error Handling

The script handles:

Missing URL arguments
Invalid or inaccessible URLs
CSV download failures
Missing required CSV columns
Records without a recognizable founding year
Assumptions and Limitations
The supplied URL is expected to point to a valid CSV file containing the required columns.
The script extracts the first four-digit year from the Founded field.
Records without a recognizable founding year are skipped.
The source dataset may change over time.
Dependencies
Question 1
Python 3.8+
requests
beautifulsoup4
Question 2
MySQL client or MySQL Workbench
Rfam public MySQL database
Question 3
Bash
curl
Python 3
References
MDComputers: https://mdcomputers.in/
Rfam Database Documentation: https://docs.rfam.org/en/latest/database.html
S&P 500 Companies Dataset: https://github.com/datasets/s-and-p-500-companies
