#!/bin/bash

# Check whether exactly one URL argument was provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <CSV_URL>"
    exit 1
fi

CSV_URL="$1"
TEMP_FILE="companies.csv"

# Download the CSV file
echo "Downloading dataset..."

if ! curl -fsSL "$CSV_URL" -o "$TEMP_FILE"; then
    echo "Error: Failed to retrieve the CSV dataset."
    rm -f "$TEMP_FILE"
    exit 1
fi

# Processing the CSV file using Python
if ! python - "$TEMP_FILE" <<'PYTHON'
import csv
import re
import sys


def process_csv(file_name):
    """Read the CSV file, extract required fields, and sort by founding year."""

    records = []

    try:
        with open(file_name, "r", encoding="utf-8-sig", newline="") as csv_file:
            reader = csv.DictReader(csv_file)

            required_columns = {
                "Security",
                "Headquarters Location",
                "Founded"
            }

            if not required_columns.issubset(reader.fieldnames or []):
                print("Error: Required CSV columns were not found.")
                return False

            for row in reader:
                company = row["Security"].strip()
                location = row["Headquarters Location"].strip()
                founded = row["Founded"].strip()

                # Extract the first four-digit year from the Founded field.
                year_match = re.search(r"\d{4}", founded)

                # Skip records where a founding year is unavailable.
                if not year_match:
                    continue

                founded_year = int(year_match.group())

                records.append(
                    (founded_year, company, location)
                )

    except (OSError, csv.Error) as error:
        print(f"Error processing CSV file: {error}")
        return False

    # Sort records by founding year in ascending order.
    records.sort(key=lambda record: record[0])

    # Display the results.
    print()
    print(f"{'Founded':<10} | {'Company':<45} | Location")
    print("-" * 100)

    for founded_year, company, location in records:
        print(f"{founded_year:<10} | {company:<45} | {location}")

    return True


if not process_csv(sys.argv[1]):
    sys.exit(1)
PYTHON
then
    echo "Error: Failed to process the CSV data."
    rm -f "$TEMP_FILE"
    exit 1
fi

# Remove the temporary CSV file
rm -f "$TEMP_FILE"

echo
echo "Processing completed successfully."