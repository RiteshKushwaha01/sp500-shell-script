# S&P 500 Company Data Shell Script

A Bash shell script that downloads the S&P 500 companies CSV dataset and outputs the company name, headquarters location, and founding year sorted by founding year.

## Dataset

The script uses the following CSV dataset:

https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv

## Requirements

- Bash
- curl
- Python 

On Windows, the script can be run using Git Bash.

## Project Structure

```text
sp500-shell-script/
├── companies.sh
├── README.md
└── .gitignore

Usage
Run the script
bash companies.sh

Or make it executable and run:

chmod +x companies.sh
./companies.sh

Save output to a CSV file
bash companies.sh > output.csv

Output
The script outputs three columns:

Company,Location,Founded

Example:
Company,Location,Founded
BNY Mellon,"New York City, New York",1784
State Street Corporation,"Boston, Massachusetts",1792
Colgate-Palmolive,"New York City, New York",1806
Hartford (The),"Hartford, Connecticut",1810
Bunge Global,"Chesterfield, Missouri",1818

The records are sorted by founding year in ascending order.

How It Works
Downloads the CSV data from the provided URL using curl.
Pipes the CSV data directly into Python.
Uses Python's built-in csv.DictReader to parse the CSV.
Extracts:
Security as the company name
Headquarters Location as the location
Founded as the founding year
Skips records with missing or invalid required fields.
Sorts the companies by founding year.
Outputs the result as CSV.


Why Python Is Used

The main program is a Bash shell script, but Python's built-in csv module is used for reliable CSV parsing.

The dataset contains fields with commas inside quoted values, for example:

"New York City, New York"

A simple comma-based split could incorrectly separate the location into multiple fields. Python's csv.DictReader correctly handles these quoted CSV values.

Error Handling

The script skips records where:

Company name is missing
Location is missing
Founding year is missing
Founding year is not a valid number

Verify Sorting
After saving the output:

bash companies.sh > output.csv

You can verify the result using:
head output.csv

To verify that all records are sorted by founding year:

python -c "import csv; rows=list(csv.DictReader(open('output.csv'))); years=[int(r['Founded']) for r in rows]; print('Companies:', len(rows)); print('Sorted:', years == sorted(years))"

Expected:
Sorted: True


Limitations
The script depends on the availability and structure of the provided CSV dataset.
Changes to the dataset column names may require changes to the script.
The script requires Bash, curl, and Python 3.


Author
Ritesh Kushwaha