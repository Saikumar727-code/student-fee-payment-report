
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
## Prerequisites

- GnuCOBOL compiler
- VS Code or any COBOL-compatible development environment
- Student input and payment transaction files

## Input Files

| File | Description |
|---|---|
| `StudIn.dat` | Contains student details used to create the student master file |
| `StudPay.dat` | Contains student payment transactions |

## How to Run

1. Install GnuCOBOL.
2. Place the COBOL source file and required input files in the project directory.
3. Compile the program:

   ```bash
   cobc -x studentfeeproject.cob
   ```

4. Run the executable:

   ```bash
   ./studentfeeproject
   ```

   On Windows, run:

   ```bash
   studentfeeproject.exe
   ```

5. Check `Fees.rpt` for the generated outstanding fees report.

## Output

The program generates an outstanding fees report containing students with unpaid fees and the total outstanding amount.

## Sample Output

See [Fees.rpt](Fees.rpt) for the generated outstanding fees report.

## Learning Outcomes

- COBOL file handling
- Indexed file processing
- Sequential file processing
- Direct record access
- Updating records using REWRITE
- Report generation and calculations
