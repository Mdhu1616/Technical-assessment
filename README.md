# Technical Assignment

This repository contains solutions for the three questions in the technical assignment.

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

It retrieves the search-results page, parses the HTML using BeautifulSoup, and extracts:

Product name
Selling price

The search term is provided at runtime and is not hard-coded.

Prerequisites
Python 3.8 or later
Internet connection
Installation

Install the required Python packages:

pip install requests beautifulsoup4
Running the Program

From the repository root:

python question1/scraper.py

Enter a search term when prompted:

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
Timeouts
Cases where no products are found
Limitations

The scraper depends on the HTML structure of the MDComputers website. If the website changes its page structure or blocks automated requests, the CSS selectors may need to be updated.

Question 2 - SQL and Database
Description

The SQL queries are written for the public Rfam MySQL database.

The queries answer the following:

Count the types of Acacia plants in the taxonomy table.
Find the wheat type with the longest DNA sequence.
Find Rfam families with a maximum DNA sequence length greater than 1,000,000 and return page 9 with 15 results per page.

The queries use joins between relevant Rfam tables such as:

family
rfamseq
full_region
taxonomy
Prerequisites
Access to the Rfam public MySQL database
MySQL client or MySQL Workbench
Database Connection

Rfam provides a read-only public MySQL database.

Connection details:

Host: mysql-rfam-public.ebi.ac.uk
Port: 4497
Database: Rfam
Username: rfamro
Running the Queries

Open question2/queries.sql in MySQL Workbench or another MySQL client.

Run each query separately and verify the results.

Query Pagination

For Question 2C:

Results per page = 15
Page = 9

OFFSET = (9 - 1) × 15
       = 120

Therefore, the query uses:

LIMIT 15 OFFSET 120

which returns results 121–135 after sorting.

Limitations

The Rfam public database is updated with new releases, so query results may change over time.

Question 3 - Unix Shell Scripting
Description

The shell script accepts the S&P 500 companies CSV dataset URL as a command-line argument.

It:

Downloads the CSV dataset.
Processes the CSV data.
Extracts:
Company name
Headquarters location
Founding year
Sorts the records by founding year.
Displays the processed information.
Prerequisites
Git Bash, Linux, macOS, or another Unix-like environment
curl
Python 3
Running the Script

From the repository root:

chmod +x question3/companies.sh

Then run:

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
Records without a valid founding year
Assumptions and Limitations
The supplied URL is expected to point to a valid CSV file with the required columns.
The script uses the first four-digit year from the Founded field.
Companies without a recognizable founding year are skipped.
The dataset may change over time.
Dependencies
Question 1
Python 3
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

### Before you commit the README

One important thing: **don't leave the example output as generic "Example Company" if you have already tested the script.** Replace it with a small sample of the actual output you observed.

Also, only claim things under **Error Handling** and **Limitations** that your current code actually implements.

Then save it and run:

```bash
git add README.md
git commit -m "Update project documentation"
git push
