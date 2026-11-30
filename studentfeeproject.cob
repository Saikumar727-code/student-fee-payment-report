       >>SOURCE FORMAT IS FREE
       IDENTIFICATION DIVISION.
       PROGRAM-ID. StudentFeeProject.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.

       SELECT Student-Input-File
        ASSIGN TO "StudIn.dat"
        ORGANIZATION IS LINE SEQUENTIAL.

       SELECT Payment-File
        ASSIGN TO "StudPay.dat"
        ORGANIZATION IS LINE SEQUENTIAL.

       SELECT Student-Master-File
        ASSIGN TO "StudMast.dat"
        ORGANIZATION IS INDEXED
        ACCESS MODE IS DYNAMIC
        RECORD KEY IS SM-Student-Number
        ALTERNATE RECORD KEY IS SM-Student-Name
            WITH DUPLICATES
        FILE STATUS IS SM-File-Status.

       SELECT Fees-Report-File
        ASSIGN TO "Fees.rpt"
        ORGANIZATION IS LINE SEQUENTIAL.

       DATA DIVISION.
       FILE SECTION.

       FD Student-Input-File.
           01 Student-Input-Record.
           02 Student-Number       PIC 9(7).
           02 Student-Name         PIC X(30).
           02 Student-Gender       PIC X.
           02 Student-Course-Code  PIC X(4).
           02 Fees-Owed            PIC 9(4).
           02 Amount-Paid          PIC 9(4)V99.

       FD Payment-File.
       01 Payment-Record.
           02 Payment-Student-Number PIC 9(7).
           02 Payment-Amount         PIC 9(4)V99.

       FD Student-Master-File.
       01 Student-Master-Record.
           02 SM-Student-Number  PIC 9(7).
           02 SM-Student-Name    PIC X(30).
           02 SM-Student-Gender  PIC X.
           02 SM-Course-Code     PIC X(4).
           02 SM-Fees-Owed       PIC 9(4).
           02 SM-Amount-Paid     PIC 9(4)V99.

       FD Fees-Report-File.
       01 Fees-Report-Line PIC X(100).

       WORKING-STORAGE SECTION.

       01 SM-File-Status PIC XX.

       01 End-Of-Student-Input PIC X VALUE "N".
       01 End-Of-Payment-File  PIC X VALUE "N".
       01 End-Of-Master-File   PIC X VALUE "N".

       01 Amount-Outstanding PIC 9(4)V99 VALUE ZERO.
       01 Total-Outstanding  PIC 9(7)V99 VALUE ZERO.

       01 Report-Detail.
           02 Report-Student-Name PIC X(30).
           02 FILLER              PIC X(2) VALUE SPACES.
           02 Report-Student-No   PIC 9(7).
           02 FILLER              PIC X(2) VALUE SPACES.
           02 Report-Fees          PIC Z,ZZ9.
           02 FILLER              PIC X(2) VALUE SPACES.
           02 Report-Paid          PIC Z,ZZ9.99.
           02 FILLER              PIC X(2) VALUE SPACES.
           02 Report-Outstanding   PIC Z,ZZ9.99.

       01 Total-Outstanding-Display PIC Z,ZZZ,ZZ9.99.

       PROCEDURE DIVISION.

       Main-Program.

       PERFORM Create-Student-Master
       PERFORM Update-Student-Master
       PERFORM Create-Outstanding-Report

       STOP RUN.


       Create-Student-Master.

       OPEN INPUT Student-Input-File
       OPEN OUTPUT Student-Master-File

       PERFORM UNTIL End-Of-Student-Input = "Y"

        READ Student-Input-File
            AT END
                MOVE "Y" TO End-Of-Student-Input

            NOT AT END

                IF Student-Name(1:16)
                    NOT = "SHOULD NOT PRINT"

                    MOVE Student-Number
                        TO SM-Student-Number

                    MOVE Student-Name
                        TO SM-Student-Name

                    MOVE Student-Gender
                        TO SM-Student-Gender

                    MOVE Student-Course-Code
                        TO SM-Course-Code

                    MOVE Fees-Owed
                        TO SM-Fees-Owed

                    MOVE Amount-Paid
                        TO SM-Amount-Paid

                    WRITE Student-Master-Record

                END-IF

        END-READ

       END-PERFORM

       CLOSE Student-Input-File
       CLOSE Student-Master-File.


       Update-Student-Master.

       OPEN I-O Student-Master-File
       OPEN INPUT Payment-File

       PERFORM UNTIL End-Of-Payment-File = "Y"

        READ Payment-File
            AT END
                MOVE "Y" TO End-Of-Payment-File

            NOT AT END

                MOVE Payment-Student-Number
                    TO SM-Student-Number

                READ Student-Master-File
                    KEY IS SM-Student-Number

                    INVALID KEY

                        CONTINUE 

                    NOT INVALID KEY

                        ADD Payment-Amount
                            TO SM-Amount-Paid

                        REWRITE Student-Master-Record

                END-READ

        END-READ

       END-PERFORM

       CLOSE Payment-File
       CLOSE Student-Master-File.


       Create-Outstanding-Report.

       OPEN INPUT Student-Master-File
       OPEN OUTPUT Fees-Report-File

       MOVE SPACES TO Fees-Report-Line

       STRING
        "                    OUTSTANDING FEES REPORT"
        DELIMITED BY SIZE
        INTO Fees-Report-Line
    END-STRING

       WRITE Fees-Report-Line

       MOVE SPACES TO Fees-Report-Line
       WRITE Fees-Report-Line

       MOVE SPACES TO Fees-Report-Line

        MOVE "STUDENT NAME"
        TO Fees-Report-Line(1:12)

       MOVE "STUD NO."
        TO Fees-Report-Line(33:8)

       MOVE "FEES"
        TO Fees-Report-Line(42:5)

       MOVE "AMT PAID"
        TO Fees-Report-Line(49:8)

       MOVE "AMT OUTSTND"
        TO Fees-Report-Line(59:12)

       WRITE Fees-Report-Line

       MOVE LOW-VALUES TO SM-Student-Name

       START Student-Master-File
        KEY IS GREATER THAN SM-Student-Name

        INVALID KEY
            MOVE "Y" TO End-Of-Master-File

    END-START

          PERFORM UNTIL End-Of-Master-File = "Y"

           READ Student-Master-File NEXT RECORD

            AT END
                MOVE "Y" TO End-Of-Master-File

            NOT AT END

                IF SM-Amount-Paid < SM-Fees-Owed

                    COMPUTE Amount-Outstanding =
                        SM-Fees-Owed - SM-Amount-Paid

                    ADD Amount-Outstanding
                        TO Total-Outstanding

                    MOVE SM-Student-Name
                        TO Report-Student-Name

                    MOVE SM-Student-Number
                        TO Report-Student-No

                    MOVE SM-Fees-Owed
                        TO Report-Fees

                    MOVE SM-Amount-Paid
                        TO Report-Paid

                    MOVE Amount-Outstanding
                        TO Report-Outstanding

                    MOVE Report-Detail
                        TO Fees-Report-Line

                    WRITE Fees-Report-Line

                END-IF

        END-READ

       END-PERFORM

       MOVE SPACES TO Fees-Report-Line
       WRITE Fees-Report-Line

        MOVE Total-Outstanding
        TO Total-Outstanding-Display

       MOVE SPACES TO Fees-Report-Line

       STRING
        "TOTAL OUTSTANDING = "
        DELIMITED BY SIZE
        Total-Outstanding-Display
        DELIMITED BY SIZE
        INTO Fees-Report-Line
       END-STRING

       WRITE Fees-Report-Line

       CLOSE Student-Master-File
       CLOSE Fees-Report-File.
