#!/bin/bash

URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"

curl -s "$URL" | python -c '
import sys
import csv

reader = csv.DictReader(sys.stdin)

companies = []

for row in reader:
    company = row.get("Security", "").strip()
    location = row.get("Headquarters Location", "").strip()
    founded = row.get("Founded", "").strip()

    if company and location and founded.isdigit():
        companies.append((company, location, int(founded)))

companies.sort(key=lambda x: x[2])

writer = csv.writer(sys.stdout)
writer.writerow(["Company", "Location", "Founded"])

for company, location, founded in companies:
    writer.writerow([company, location, founded])
'