
# Student Fee Payment Update and Report

## Project Overview

This COBOL project processes student fee payments and generates an outstanding fees report.

The program creates a student master file from student input records, updates payment amounts using payment transactions, and generates a report showing students who still have outstanding fees.

## Features

- Creates an indexed student master file.
- Processes sequential student payment records.
- Updates student payment amounts using COBOL REWRITE.
- Reads student records using indexed file access.
- Generates an outstanding fees report.
- Calculates the total outstanding fees.
- Displays students in ascending student-name order.

## Technologies Used

- COBOL
- GnuCOBOL
- VS Code
- Sequential Files
- Indexed Files

## Project Files

| File | Description |
|---|---|
| studentfeeproject.cob | Main COBOL program |
| Fees.rpt | Generated outstanding fees report |

## Program Workflow

1. Reads student input records.
2. Creates the indexed student master file.
3. Processes payment transactions.
4. Updates the amount paid for each student.
5. Reads the master file in student-name order.
6. Generates the outstanding fees report.
7. Calculates the total outstanding fees.

## Sample Output

See [Fees.rpt](Fees.rpt) for the generated outstanding fees report.

## Learning Outcomes

- COBOL file handling
- Indexed file processing
- Sequential file processing
- Direct record access
- Updating records using REWRITE
- Report generation and calculations
