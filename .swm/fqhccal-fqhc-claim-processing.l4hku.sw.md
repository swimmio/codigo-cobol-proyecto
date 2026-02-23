---
title: FQHCCAL - FQHC Claim Processing
---
# Overview

This document explains the flow for processing FQHC claims. The system validates each claim and its service lines, applies adjustment factors, calculates payment and coinsurance, and finalizes claim results according to business rules.

```mermaid
flowchart TD
    node1["Claim Processing Loop"]:::HeadingStyle --> node2{"Line Validation Logic
Eligibility and Payment Criteria
(Line Validation Logic)"}:::HeadingStyle
    click node1 goToHeading "Claim Processing Loop"
    click node2 goToHeading "Line Validation Logic"
    node2 -->|"Eligible"| node3["GAF Lookup and Effective Date Selection"]:::HeadingStyle
    click node3 goToHeading "GAF Lookup and Effective Date Selection"
    node2 -->|"Not Eligible"| node4["Reject Service Line"]
    node3 --> node5["Line-Level Payment Calculation"]:::HeadingStyle
    click node5 goToHeading "Line-Level Payment Calculation"
    click node5 goToHeading "Calculating Line Payment Amounts"
    click node5 goToHeading "Calculating Coinsurance and Reimbursement"
    click node5 goToHeading "Handling All-Preventive Service Days"
    click node5 goToHeading "Handling Mixed Preventive and Package Days"
    click node5 goToHeading "Handling Mixed Preventive and Other Service Days"
    click node5 goToHeading "Adjusting Coinsurance for Preventive Services"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

## Dependencies

### Program

- FQHCCAL (track-a/FQHCCAL.cbl)

### Copybooks

- COPYGAF (track-a/copybooks/COPYGAF.cpy)
- COPYBASE (track-a/copybooks/COPYBASE.cpy)
- COPYADD (track-a/copybooks/COPYADD.cpy)
- COPYGFTF (track-a/copybooks/COPYGFTF.cpy)

# Workflow

# Main Control and Initialization

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Initialize claim and outputs"] --> loop1
    click node1 openCode "track-a/FQHCCAL.cbl:237:238"
    subgraph loop1["For each service line (up to 450)"]
        loop1node1["Initialize line-level output and day
summary entry"]
        click loop1node1 openCode "track-a/FQHCCAL.cbl:264:268"
    end
    loop1 --> node2{"Is service date numeric and >= PPS
start date (20141001)?"}
    click node2 openCode "track-a/FQHCCAL.cbl:241:242"
    node2 -->|"Yes"| node3["Process claim and mark as eligible
(Outcome code: 01)"]
    click node3 openCode "track-a/FQHCCAL.cbl:243:246"
    node2 -->|"No"| node4["Mark claim as not eligible (Outcome
code: 02)"]
    click node4 openCode "track-a/FQHCCAL.cbl:250:251"
    node3 --> node5["Finish"]
    click node5 openCode "track-a/FQHCCAL.cbl:254:254"
    node4 --> node5["Finish"]
    click node5 openCode "track-a/FQHCCAL.cbl:254:254"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the initial setup and eligibility screening for claims. It ensures all data is reset before processing and determines if a claim is eligible to proceed based on the service date.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                                                   | Implementation Details                                                                                                                                                                                                                                                                    |
| ------- | --------------- | ------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Service date eligibility check | A claim is eligible for processing if the service date is numeric and on or after October 1, 2014 (20141001).                                                                                 | The service date is compared as an 8-digit number. The PPS start date is 20141001.                                                                                                                                                                                                        |
| BR-002  | Decision Making | Accepted claim outcome         | If the claim is eligible, the outcome code is set to 01 (accepted), and claim processing is performed.                                                                                        | The outcome code for accepted claims is 01, stored as a 2-digit number in both the output and hold variables.                                                                                                                                                                             |
| BR-003  | Decision Making | Rejected claim outcome         | If the claim is not eligible, the outcome code is set to 02 (rejected), and no further processing is performed.                                                                               | The outcome code for rejected claims is 02, stored as a 2-digit number in the output variable.                                                                                                                                                                                            |
| BR-004  | Technical Step  | Output reset before processing | All claim-level and line-level output fields, as well as the day summary table, are cleared before processing a new claim. This ensures no data from previous claims affects the current run. | All output fields and working arrays are reset to their default values. This includes claim-level outputs, line-level outputs for up to 450 service lines, and the day summary table. The calculation version is also stamped into output and hold variables as a string of 7 characters. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="234" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `0000-MAIN-CONTROL`, we kick off the flow by calling 1000-INITIALIZE-ALL. This step wipes all output and working arrays, making sure no junk from previous claims leaks into the current run. Without this, we'd risk returning garbage data. Only after this clean slate do we check if the claim is processable and move on.

```cobol
       0000-MAIN-CONTROL.


             PERFORM 1000-INITIALIZE-ALL
                THRU 1000-INITIALIZE-ALL-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="257" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`1000-INITIALIZE-ALL` clears out all claim-level and line-level output fields, plus the working day summary table for all 450 slots. It also stamps the calculation version into both output and hold variables for traceability. This guarantees every run starts with a blank slate, no matter how many lines the claim actually uses.

```cobol
       1000-INITIALIZE-ALL.


             INITIALIZE HOLD-VARIABLES
                        O-CLAIM-LEVEL-OUTPUT.


             PERFORM VARYING LN-SUB FROM 1 BY 1
               UNTIL LN-SUB > 450
                     INITIALIZE O-LINE-LEVEL-OUTPUT (LN-SUB)
                     INITIALIZE W-DAY-SUM-ENTRY (LN-SUB)
             END-PERFORM.


             MOVE CAL-VERSION TO O-CALC-VERS
                                 HC-CALC-VERS.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="241" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `0000-MAIN-CONTROL`, after initialization, we check if the input service date is valid and on or after the PPS start date. If so, we set the return codes to 01 (claim accepted) and call 2000-PROCESS-CLAIM to actually process the claim. If not, we set the code to 02 (claim rejected) and exit. This keeps invalid claims from going further.

```cobol
              IF I-SRVC-FROM-DATE NUMERIC AND
                 I-SRVC-FROM-DATE >= W-FQHC-PPS-START-DATE
                 MOVE 01 TO O-CLM-RETURN-CODE
                            HC-CLM-RETURN-CODE
                 PERFORM 2000-PROCESS-CLAIM
                    THRU 2000-PROCESS-CLAIM-EXIT


              ELSE
                 MOVE 02 TO O-CLM-RETURN-CODE
              END-IF.


              GOBACK.
```

---

</SwmSnippet>

# Claim Processing Loop

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each service line: Validate"]
        node1["Line Validation Logic"]
        
    end
    node1 --> node2["Day Summary Table Loader"]
    
    node2 --> node3["Day Summary Table Search and Update"]
    
    node3 --> node4["Set geographic adjustment factor
(HC-GEO-ADJ-FACT)"]
    click node4 openCode "track-a/FQHCCAL.cbl:286:287"
    node4 --> node5{"Is summary data available?
(W-DAY-SUM-MAX > 0)"}
    click node5 openCode "track-a/FQHCCAL.cbl:290:290"
    subgraph loop2["For each service line: Process for
payment"]
        node5 -->|"Yes"| node6["Line-Level Payment Calculation"]
        
        node6 --> node7["Finalize claim output"]
        click node7 openCode "track-a/FQHCCAL.cbl:880:883"
    end
    node5 -->|"No"| node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Line Validation Logic"
node1:::HeadingStyle
click node2 goToHeading "Day Summary Table Loader"
node2:::HeadingStyle
click node3 goToHeading "Day Summary Table Search and Update"
node3:::HeadingStyle
click node6 goToHeading "Line-Level Payment Calculation"
node6:::HeadingStyle
```

This section orchestrates the end-to-end processing of a claim by validating each service line, updating summary data, applying geographic adjustments, and calculating payments for eligible lines. It ensures that only valid and properly summarized lines are considered for payment, and that all relevant adjustment factors are applied.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                | Implementation Details                                                                                                                                                                                        |
| ------- | --------------- | ------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Service line validation              | Each service line in the claim is validated before any further processing occurs. Only lines that pass validation are included in subsequent steps.        | Validation is performed for each line from 1 to the total number of service lines indicated in the claim input. Only validated lines are processed further.                                                   |
| BR-002  | Calculation     | Geographic adjustment factor setting | A geographic adjustment factor is set for the claim based on the summary table entry for the current service line's date.                                  | The adjustment factor is a numeric value with one digit before and four digits after the decimal point. It is set from the summary table's GAF field for the current index.                                   |
| BR-003  | Decision Making | Summary data requirement for payment | Payment calculation for each service line is performed only if summary data is available, as indicated by the summary table count being greater than zero. | Summary data availability is determined by the summary table count field being greater than zero. If not, payment calculation is skipped and claim output is finalized without line-level payment processing. |
| BR-004  | Writing Output  | Claim output finalization            | The claim output is finalized after payment calculation or, if summary data is not available, immediately after setting the adjustment factor.             | Finalization includes writing or preparing the claim output with all calculated and set fields. The output includes payment and adjustment fields at both claim and line levels.                              |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="278" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2000-PROCESS-CLAIM`, we start by looping through each service line and calling 3000-VALIDATE-LINE. This step checks each line for validity and sets up the data for further processing. Only lines that pass validation will be processed in the next steps, so this filters out any junk early.

```cobol
       2000-PROCESS-CLAIM.


             PERFORM 3000-VALIDATE-LINE
                THRU 3000-VALIDATE-LINE-EXIT
                  VARYING LN-SUB FROM 1 BY 1
                    UNTIL LN-SUB > I-SRVC-LINE-CNT.
```

---

</SwmSnippet>

## Line Validation Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start service line validation"]
    click node1 openCode "track-a/FQHCCAL.cbl:304:315"
    node1 --> node2{"Is payment indicator for GFTF or
Medicare Advantage with plan amount >
0?"}
    click node2 openCode "track-a/FQHCCAL.cbl:309:326"
    node2 -->|"Yes"| node3["IOCE Flag Checks"]
    
    node2 -->|"No"| node4["Reject line (code 17)"]
    click node4 openCode "track-a/FQHCCAL.cbl:323:326"
    node3 --> node5{"Does line pass rate and factor checks?"}
    
    node5 -->|"Yes"| node6["Final Line Validation and Day Summary"]
    
    node5 -->|"No"| node4

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "IOCE Flag Checks"
node3:::HeadingStyle
click node5 goToHeading "Post-Flag Validation and Rate Selection"
node5:::HeadingStyle
click node6 goToHeading "Final Line Validation and Day Summary"
node6:::HeadingStyle
```

This section governs the initial validation and triage of service lines for FQHC claims, determining whether lines are eligible for further processing, require special handling, or are rejected outright based on business rules.

| Rule ID | Category        | Rule Name                                  | Description                                                                                                                                                                                | Implementation Details                                                                                                                               |
| ------- | --------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | GFTF Early Service Date Rejection          | If a service line is flagged as paid under GFTF and the service date is before January 1, 2016, the line is rejected, the return code is set to 02, and the line data is cleared.          | The GFTF PPS start date is 20160101. The return code for this rejection is 02. The line is cleared (all fields set to blank or zero as appropriate). |
| BR-002  | Data validation | Medicare Advantage Zero Amount Rejection   | If a service line is flagged as Medicare Advantage (MA) and the MA plan amount is not greater than zero, the line is rejected, the return code is set to 17, and the line data is cleared. | The return code for this rejection is 17. The line is cleared (all fields set to blank or zero as appropriate).                                      |
| BR-003  | Decision Making | Medicare Advantage Valid Amount Acceptance | If a service line is flagged as Medicare Advantage (MA) and the MA plan amount is greater than zero, the line is marked as an MA claim and proceeds to further validation.                 | The MA claim flag is set to 'Y'. No return code is set at this stage. The line proceeds to further validation steps.                                 |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="304" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3000-VALIDATE-LINE`, we start by copying the input service line to the working area. If the line is flagged as PAID-GFTF, we mark it as a GFTF claim and check if the service date is before the allowed GFTF PPS start date. If it is, we set the return code, clear the line, and bail out early—no further validation for this line.

```cobol
       3000-VALIDATE-LINE.

             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.


             IF PAID-GFTF
                SET GFTF-CLAIM TO TRUE
                IF I-SRVC-FROM-DATE < W-GFTF-PPS-START-DATE
                   MOVE 02 TO O-CLM-RETURN-CODE
                   INITIALIZE HL-SERVICE-LINE
                   GOBACK
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="319" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the GFTF check, we handle Medicare Advantage lines. If the line is flagged as MA-CLAIM-REV, we check if the MA plan amount is positive. If not, we set a denial code, clear the line, and skip the rest of the validation for this line.

```cobol
             IF MA-CLAIM-REV
                IF I-MA-PLAN-AMT > 0
                   SET MA-CLAIM TO TRUE
                ELSE
                   MOVE 17 TO O-LITEM-RETURN-CODE (LN-SUB)
                   INITIALIZE HL-SERVICE-LINE
                   GO TO 3000-VALIDATE-LINE-EXIT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="330" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the MA and GFTF checks, we call 3100-CHECK-IOCE-FLAGS. This step inspects a bunch of flags that determine if the line should be paid, denied, or skipped, and sets the appropriate return code for the line.

```cobol
             PERFORM 3100-CHECK-IOCE-FLAGS
                THRU 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

### IOCE Flag Checks

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is the service line non-covered?
(HL-LITEM-ACT-FLAG = '5')"}
    click node1 openCode "track-a/FQHCCAL.cbl:408:410"
    node1 -->|"Yes"| node2["Mark as Non-covered (code 15)"]
    click node2 openCode "track-a/FQHCCAL.cbl:409:410"
    node1 -->|"No"| node3{"Is the service line denied or rejected?
(HL-LITEM-DENY-REJ-FLAG ≠ '0')"}
    click node3 openCode "track-a/FQHCCAL.cbl:413:415"
    node3 -->|"Yes"| node4["Mark as Denied/Rejected (code 14)"]
    click node4 openCode "track-a/FQHCCAL.cbl:414:415"
    node3 -->|"No"| node5{"Is payment status valid? (Telehealth,
Paid Encounter, Not Paid, No Additional
Payment, Paid with Add-on, Paid GFTF)"}
    click node5 openCode "track-a/FQHCCAL.cbl:418:425"
    node5 -->|"No"| node6["Mark as Invalid Payment Status (code
11)"]
    click node6 openCode "track-a/FQHCCAL.cbl:424:425"
    node5 -->|"Yes"| node7{"Is packaging valid? (Not-PKG,
PKG-ENCOUNTER, PKG-PREVENTIVE)"}
    click node7 openCode "track-a/FQHCCAL.cbl:428:432"
    node7 -->|"No"| node8["Mark as Invalid Packaging (code 13)"]
    click node8 openCode "track-a/FQHCCAL.cbl:431:432"
    node7 -->|"Yes"| node9{"Is this an FQHC PPS Service?
(HL-PYMT-METHOD-FLAG = '5')"}
    click node9 openCode "track-a/FQHCCAL.cbl:435:437"
    node9 -->|"No"| node10["Mark as Not FQHC PPS Service (code 10)"]
    click node10 openCode "track-a/FQHCCAL.cbl:436:437"
    node9 -->|"Yes"| node11{"Is line type recognized? (Other,
Medical, Mental, MOD59)"}
    click node11 openCode "track-a/FQHCCAL.cbl:440:444"
    node11 -->|"No"| node12["Mark as Unrecognized Line Type (code
12)"]
    click node12 openCode "track-a/FQHCCAL.cbl:444:444"
    node11 -->|"Yes"| node13["Line passes all checks and is eligible
for further processing"]
    click node13 openCode "track-a/FQHCCAL.cbl:444:444"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the eligibility and processing status of each service line by applying a series of business checks in a defined order. Each check sets a specific return code that explains the outcome for the user.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                                                                  | Implementation Details                                                                                                                |
| ------- | --------------- | ------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Invalid payment status          | If the service line does not match any valid payment status (telehealth, paid encounter, not paid, no additional payment, paid with add-on, paid GFTF), set the return code to 11 and stop further processing for this line. | Return code 11 indicates invalid payment status. The output is a number (11) stored in the line-level return code field.              |
| BR-002  | Data validation | Invalid packaging status        | If the service line does not match any valid packaging status (not package, package encounter, package preventive), set the return code to 13 and stop further processing for this line.                                     | Return code 13 indicates invalid packaging status. The output is a number (13) stored in the line-level return code field.            |
| BR-003  | Data validation | Unrecognized line type          | If the service line type is not recognized (other, medical, mental, mod59), set the return code to 12. This signals that the line type is not eligible for further processing.                                               | Return code 12 indicates unrecognized line type. The output is a number (12) stored in the line-level return code field.              |
| BR-004  | Decision Making | Non-covered service line        | If the service line is marked as non-covered, set the return code to 15 and stop further processing for this line.                                                                                                           | Return code 15 indicates the line is non-covered. The output is a number (15) stored in the line-level return code field.             |
| BR-005  | Decision Making | Denied or rejected service line | If the service line is denied or rejected, set the return code to 14 and stop further processing for this line.                                                                                                              | Return code 14 indicates the line is denied or rejected. The output is a number (14) stored in the line-level return code field.      |
| BR-006  | Decision Making | Not FQHC PPS service            | If the service line is not an FQHC PPS service, set the return code to 10 and stop further processing for this line.                                                                                                         | Return code 10 indicates the line is not an FQHC PPS service. The output is a number (10) stored in the line-level return code field. |
| BR-007  | Decision Making | Eligible for further processing | If none of the above conditions are met, the service line passes all checks and is eligible for further processing.                                                                                                          | No return code is set for denial or invalid status. The line is eligible for further processing.                                      |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="406" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3100-CHECK-IOCE-FLAGS`, we start by checking if the line is NON-COVERED. If so, we set the return code to 15 and exit. The order here matters—first match wins and sets the reason for denial or special handling.

```cobol
       3100-CHECK-IOCE-FLAGS.

             IF NON-COVERED
                MOVE 15 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="413" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line isn't NON-COVERED, we check if it's NOT-DENY-REJECT. If so, we set the return code to 14 and exit. Each check here is exclusive—once a match is found, the rest are skipped.

```cobol
             IF NOT NOT-DENY-REJECT
                MOVE 14 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="418" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line hasn't matched previous checks, we see if it's missing all the main payment flags (telehealth, paid, etc). If so, we set code 11 and exit. Again, only the first matching rule applies.

```cobol
             IF NOT ( TELEHEALTH       OR
                      PAID-ENCOUNTER   OR
                      NOT-PAID         OR
                      NO-ADDTNL-PYMT   OR
                      PAID-WITH-ADD-ON OR
                      PAID-GFTF )
                MOVE 11 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="428" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, we check if the line isn't a package, package encounter, or package preventive. If not, we set code 13 and exit. This keeps the logic clear—each code means a specific thing for the user.

```cobol
             IF NOT ( NOT-PKG        OR
                      PKG-ENCOUNTER  OR
                      PKG-PREVENTIVE    )
                MOVE 13 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="435" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line still hasn't matched, we check if it's not an FQHC PPS service. If not, we set code 10 and exit. This is the last gate before checking line type flags.

```cobol
             IF NOT FQHC-PPS-SERVICE
                MOVE 10 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="440" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If none of the earlier checks matched, we look for line type flags (other, medical, mental, mod59). If the line doesn't match any, we set code 12. At this point, every line has a reason code explaining its status.

```cobol
             IF NOT ( OTHER-LINE   OR
                      MEDICAL-LINE OR
                      MENTAL-LINE  OR
                      MOD59-LINE      )
                MOVE 12 TO O-LITEM-RETURN-CODE (LN-SUB).
```

---

</SwmSnippet>

### Post-Flag Validation and Rate Selection

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"O-LITEM-RETURN-CODE >= 10, NOT-PAID, or
TELEHEALTH?"}
    node1 -->|"Yes"| node2["Reject line and exit"]
    click node1 openCode "track-a/FQHCCAL.cbl:333:337"
    click node2 openCode "track-a/FQHCCAL.cbl:336:337"
    node1 -->|"No"| node3{"GFTF-CLAIM?"}
    click node3 openCode "track-a/FQHCCAL.cbl:340:340"
    
    subgraph loop1["GFTF payment rate lookup (1 to GFTF-MAX,
until GFTF-EFFDATE > service date)"]
      node3 -->|"Yes"| node4["Find GFTF payment rate for service date"]
      click node4 openCode "track-a/FQHCCAL.cbl:341:346"
    end
    
    subgraph loop2["Base payment rate lookup (1 to BASE-MAX,
until BASE-EFFDATE > service date)"]
      node3 -->|"No"| node5["Find base payment rate for service date"]
      click node5 openCode "track-a/FQHCCAL.cbl:350:355"
    end
    
    node4 --> node6{"Is base payment rate zero?"}
    node5 --> node6
    click node6 openCode "track-a/FQHCCAL.cbl:359:359"
    node6 -->|"Yes"| node7["Reject line (code 18: base rate zero)"]
    click node7 openCode "track-a/FQHCCAL.cbl:360:362"
    node6 -->|"No"| node8{"GFTF-CLAIM?"}
    click node8 openCode "track-a/FQHCCAL.cbl:365:365"
    node8 -->|"Yes"| node9["Set add-on payment rate to 1"]
    click node9 openCode "track-a/FQHCCAL.cbl:366:366"
    node9 --> node13{"GFTF-CLAIM?"}
    node8 -->|"No"| loop3
    
    subgraph loop3["Add-on payment rate lookup (1 to
ADD-MAX, until ADD-EFFDATE > service
date)"]
      node8 -->|"No"| node10["Find add-on payment rate for service
date"]
      click node10 openCode "track-a/FQHCCAL.cbl:368:373"
    end
    node10 --> node11{"Is add-on payment rate zero?"}
    click node11 openCode "track-a/FQHCCAL.cbl:376:376"
    node11 -->|"Yes"| node12["Reject line (code 20: add-on rate zero)"]
    click node12 openCode "track-a/FQHCCAL.cbl:377:379"
    node11 -->|"No"| node13{"GFTF-CLAIM?"}
    click node13 openCode "track-a/FQHCCAL.cbl:382:382"
    node9 --> node14["Set GAF directly"]
    node13 -->|"Yes"| node14["Set GAF directly"]
    click node14 openCode "track-a/FQHCCAL.cbl:383:383"
    node13 -->|"No"| node15["Calculate GAF"]
    click node15 openCode "track-a/FQHCCAL.cbl:385:388"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates each service line and determines the appropriate payment rates and GAF values based on claim type and service date. It ensures only eligible lines proceed to calculation, and handles rejection for invalid or zero-rate scenarios.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                         | Implementation Details                                                                                                                                                                                                                  |
| ------- | --------------- | ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Line rejection for invalid status    | Reject the service line if the return code is 10 or higher, or if the line is flagged as NOT-PAID or TELEHEALTH.                                                                    | NOT-PAID is HL-PYMT-IND = '11'. TELEHEALTH is HL-PYMT-IND = ' 2'. The output is a cleared service line with no payment calculated, and the process exits for this line.                                                                 |
| BR-002  | Data validation | Base rate zero rejection             | Reject the service line if the selected base payment rate is zero, setting return code 18.                                                                                          | Return code 18 is used for this rejection. The output is a cleared service line with no payment calculated.                                                                                                                             |
| BR-003  | Data validation | Add-on rate zero rejection           | Reject the service line if the selected add-on payment rate is zero, setting return code 20.                                                                                        | Return code 20 is used for this rejection. The output is a cleared service line with no payment calculated.                                                                                                                             |
| BR-004  | Decision Making | Payment rate selection by claim type | For GFTF claims, select the payment rate from the GFTF rate table for the service date. For non-GFTF claims, select the payment rate from the base rate table for the service date. | GFTF-CLAIM is HC-GFTF-CLAIM-FLAG = 'Y'. GFTF-MAX = 3, BASE-MAX = 4. The selected rate is the first entry with an effective date after the service date. Rate tables are structured as arrays of entries with effective dates and rates. |
| BR-005  | Decision Making | Add-on rate selection by claim type  | For GFTF claims, set the add-on payment rate to 1. For non-GFTF claims, select the add-on payment rate from the add-on rate table for the service date.                             | GFTF-CLAIM is HC-GFTF-CLAIM-FLAG = 'Y'. ADD-MAX = 1. For GFTF claims, the add-on rate is always 1. For non-GFTF claims, the selected rate is the first entry with an effective date after the service date.                             |
| BR-006  | Decision Making | GAF selection by claim type          | For GFTF claims, set the GAF value to 1. For non-GFTF claims, select the GAF value from the GAF table for the carrier locality and service date.                                    | GFTF-CLAIM is HC-GFTF-CLAIM-FLAG = 'Y'. For GFTF claims, GAF is always 1. For non-GFTF claims, the GAF value is selected based on carrier locality and service date.                                                                    |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="333" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, after the IOCE flag checks, if the line has a return code >= 10 or is flagged as NOT-PAID or TELEHEALTH, we clear the line and exit. Only lines that pass all these checks move on to rate selection.

```cobol
             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10 OR
                NOT-PAID OR
                TELEHEALTH
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="340" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line passed all checks, we figure out which payment rate to use. For GFTF claims, we loop through the GFTF rate table; for others, we use the base rate table. We stop at the first rate with an effective date after the service date. If no rate is found, we handle it in the next step.

```cobol
             IF GFTF-CLAIM
                SET GFTF-INDX TO 1
                PERFORM 3220-GET-GFTF-PMT-RATE
                   THRU 3220-GET-GFTF-PMT-RATE-EXIT
                   VARYING GFTF-INDX FROM 1 BY 1
                   UNTIL (GFTF-INDX > GFTF-MAX) OR
                         (GFTF-EFFDATE (GFTF-INDX) > HL-LINE-SRVC-DATE)


             ELSE
                SET BASE-INDX TO 1
                PERFORM 3200-GET-BASE-PMT-RATE
                   THRU 3200-GET-BASE-PMT-RATE-EXIT
                   VARYING BASE-INDX FROM 1 BY 1
                   UNTIL (BASE-INDX > BASE-MAX) OR
                         (BASE-EFFDATE (BASE-INDX) > HL-LINE-SRVC-DATE)
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="458" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3220-GET-GFTF-PMT-RATE` just copies the payment rate from the GFTF table at the current index to the working variable. This is the rate we'll use for calculations if the line is valid.

```cobol
       3220-GET-GFTF-PMT-RATE.

             MOVE GFTF-PMT-RATE (GFTF-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="450" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3200-GET-BASE-PMT-RATE` copies the base payment rate from the base table at the current index to the working variable. This is the main rate for non-GFTF lines.

```cobol
       3200-GET-BASE-PMT-RATE.

             MOVE BASE-PMT-RATE (BASE-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="359" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, if the base payment rate is zero, we set code 18, clear the line, and exit. No calculations happen for lines without a valid rate.

```cobol
             IF HL-DS-BASE-PMT-RATE = 0
                MOVE 18 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="365" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GFTF claims, we just set the add-on rate to 1. For others, we loop through the add-on rate table to find the right rate for the service date. If we don't find one, we handle it in the next step.

```cobol
             IF GFTF-CLAIM
                MOVE 1 TO HL-DS-ADD-ON-PMT-RATE
             ELSE
                SET ADD-INDX TO 1
                PERFORM 3300-GET-ADD-ON-PMT-RATE
                   THRU 3300-GET-ADD-ON-PMT-RATE-EXIT
                   VARYING ADD-INDX FROM 1 BY 1
                   UNTIL (ADD-INDX > ADD-MAX) OR
                         (ADD-EFFDATE (ADD-INDX) > HL-LINE-SRVC-DATE)
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="466" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3300-GET-ADD-ON-PMT-RATE` just copies the add-on payment rate from the add-on table at the current index to the working variable. This value is used in further calculations for the line.

```cobol
       3300-GET-ADD-ON-PMT-RATE.

             MOVE ADD-ON-PMT-RATE (ADD-INDX) TO HL-DS-ADD-ON-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="376" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, if the add-on payment rate is zero, we set code 20, clear the line, and exit. No further calculations for lines without a valid add-on rate.

```cobol
             IF HL-DS-ADD-ON-PMT-RATE = 0
                MOVE 20 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="382" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GFTF claims, we just set the GAF to 1. For others, we loop through the GAF table to find the right value for the carrier locality and service date. If we don't find one, we handle it in the next step.

```cobol
             IF GFTF-CLAIM
                MOVE 1 TO HL-DS-GAF
             ELSE
                SET GAF-INDX TO 1
                PERFORM 3400-GET-GAF
                   THRU 3400-GET-GAF-EXIT
             END-IF.
```

---

</SwmSnippet>

### GAF Lookup and Effective Date Selection

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Need GAF rate for claim"]
    click node1 openCode "track-a/FQHCCAL.cbl:474:474"
    subgraph loop1["For each GAF entry (1 to 404)"]
        node2{"Does carrier locality match input?"}
        click node2 openCode "track-a/FQHCCAL.cbl:477:482"
        node2 -->|"Yes"| subgraph loop2["For each entry with matching carrier
locality"]
            node3{"Is effective date <= service date?"}
            click node3 openCode "track-a/FQHCCAL.cbl:485:498"
            node3 -->|"Yes"| node4["Assign GAF rate to claim"]
            click node4 openCode "track-a/FQHCCAL.cbl:499:499"
            node4 --> node5["Done"]
            click node5 openCode "track-a/FQHCCAL.cbl:480:481"
            node3 -->|"No"| node6["Check next matching entry"]
            click node6 openCode "track-a/FQHCCAL.cbl:487:490"
            node6 --> node3
        end
        node2 -->|"No"| node7["Check next GAF entry"]
        click node7 openCode "track-a/FQHCCAL.cbl:477:482"
        node7 --> node2
    end
    node5 --> node8["End"]
    click node8 openCode "track-a/FQHCCAL.cbl:480:481"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the appropriate GAF rate for a claim line by matching the carrier locality and selecting the most recent effective rate not after the service date. It ensures claims are adjusted using the correct geographic factor.

| Rule ID | Category        | Rule Name                  | Description                                                                                                                                                                                               | Implementation Details                                                                                                                                     |
| ------- | --------------- | -------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Carrier locality match     | Select the GAF rate for a claim line by matching the carrier locality from the input with entries in the GAF table. Only entries where the carrier locality matches are considered for further selection. | Carrier locality is a 7-character alphanumeric string. The GAF table contains up to 404 entries.                                                           |
| BR-002  | Decision Making | Effective date selection   | Among all GAF entries with matching carrier locality, select the entry with the most recent effective date that is not after the service date of the claim line.                                          | Effective date and service date are both 8-digit numbers in YYYYMMDD format. The most recent applicable GAF rate is selected.                              |
| BR-003  | Decision Making | Missing GAF entry handling | If no GAF entry matches the carrier locality, the process ends for this claim line and the line is flagged as missing a GAF rate.                                                                         | The process checks up to 404 entries. If none match, the claim line is flagged for missing a GAF rate (the specific flagging is implied by the exit path). |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="474" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3400-GET-GAF`, we search the GAF table for entries matching the carrier locality. If we find any, we loop through them to pick the right one based on the service date. If not, we exit and the line is flagged as missing a GAF.

```cobol
       3400-GET-GAF.

           SET GAF-INDX TO 1.
           SEARCH GAF-ENTRY VARYING GAF-INDX

              AT END
                 GO TO 3400-GET-GAF-EXIT

              WHEN GAF-CARRIER-LOC (GAF-INDX) = I-CARRIER-LOCALITY
                 SET GAF-INDX2 TO GAF-INDX
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="485" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finding all entries for the carrier locality, we loop through them with 3410-GET-EFFECTIVE-GAF to pick the one with the right effective date for the service line. This way, we always use the most recent applicable GAF.

```cobol
                     PERFORM 3410-GET-EFFECTIVE-GAF
                        THRU 3410-GET-EFFECTIVE-GAF-EXIT
                        VARYING GAF-INDX2 FROM GAF-INDX BY 1
                        UNTIL GAF-CARRIER-LOC (GAF-INDX2) NOT =
                              I-CARRIER-LOCALITY OR
                              GAF-INDX2 > GAF-MAX.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="496" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3410-GET-EFFECTIVE-GAF` checks if the GAF effective date is before or on the service date. If so, it copies the GAF rate to the working variable for use in calculations. This ensures we use the right adjustment factor for the line.

```cobol
       3410-GET-EFFECTIVE-GAF.

             IF GAF-EFFDATE (GAF-INDX2) <= HL-LINE-SRVC-DATE
                MOVE GAF-RATE (GAF-INDX2) TO HL-DS-GAF.
```

---

</SwmSnippet>

### Final Line Validation and Day Summary

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is HL-DS-GAF = 0 (service line not
eligible)?"}
    click node1 openCode "track-a/FQHCCAL.cbl:390:393"
    node1 -->|"Yes"| node2["Mark line as invalid and stop processing"]
    click node2 openCode "track-a/FQHCCAL.cbl:391:393"
    node1 -->|"No"| node3["Load summary information for valid line"]
    click node3 openCode "track-a/FQHCCAL.cbl:396:397"
    node3 --> node4["Initialize line for further processing"]
    click node4 openCode "track-a/FQHCCAL.cbl:400:400"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a service line is eligible for further processing based on its adjustment factor and, if eligible, aggregates its data for day-level claim summary. Ineligible lines are marked and excluded from further calculations.

| Rule ID | Category        | Rule Name                                | Description                                                                                                                                                                                                  | Implementation Details                                                                                                                                                                                                                          |
| ------- | --------------- | ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Ineligible service line exclusion        | If a service line's adjustment factor is zero, the line is marked as invalid with return code 19 and its data is cleared. No further processing or calculations are performed for this line in this context. | The return code for ineligible lines is 19. The line's data is cleared (all fields reset). No calculations or aggregation are performed for this line. The output format for the return code is a two-digit number.                             |
| BR-002  | Decision Making | Eligible line day summary aggregation    | For service lines that are eligible (adjustment factor not zero), the line's data is aggregated into a day summary for further claim processing.                                                             | Aggregation is performed for lines with a non-zero adjustment factor. The summary is organized by service date. The output is prepared for the next steps in claim processing, but the specific summary format is not detailed in this section. |
| BR-003  | Technical Step  | Line re-initialization after aggregation | After aggregating eligible line data, the service line is re-initialized to prepare for further processing or reuse.                                                                                         | The line's data fields are reset after aggregation. This prepares the structure for further processing or reuse, but does not affect the business outcome of the aggregation.                                                                   |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="390" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, if the GAF is zero, we set code 19, clear the line, and exit. No calculations for lines without a valid adjustment factor.

```cobol
             IF HL-DS-GAF = 0
                MOVE 19 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="396" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the validation and rate lookups, we call 3500-LOAD-DAY-SUMMARY-TBL to aggregate the processed line data by service date. This sets up the data for the next steps in claim processing.

```cobol
             PERFORM 3500-LOAD-DAY-SUMMARY-TBL
                THRU 3500-LOAD-DAY-SUMMARY-TBL-EXIT.


             INITIALIZE HL-SERVICE-LINE.
```

---

</SwmSnippet>

## Day Summary Table Loader

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Search for relevant day summary entry"]
    click node1 openCode "track-a/FQHCCAL.cbl:507:508"
    node1 --> node2["Reset HL-DAY-SUMMARY values to prepare
for new data"]
    click node2 openCode "track-a/FQHCCAL.cbl:510:510"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section prepares a day summary entry for a specific service date by searching for the relevant entry and resetting its values.

| Rule ID | Category        | Rule Name                  | Description                                                                                                       | Implementation Details                                                                                                                                              |
| ------- | --------------- | -------------------------- | ----------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Locate day summary entry   | The system locates the relevant day summary entry for the current service date before any data is loaded into it. | The entry is identified based on the current index for the day summary table. No specific format or constant is enforced at this step.                              |
| BR-002  | Writing Output  | Reset summary entry values | The system resets all values in the selected day summary entry to prepare it for new data.                        | All fields in the summary entry are cleared. The format of each field is determined by the summary entry structure, which includes numeric and alphanumeric fields. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="505" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3500-LOAD-DAY-SUMMARY-TBL` calls 3510-SEARCH-DAY-SUM-TBL to find or prep the right summary entry for the service date. Then it clears the summary entry so it's ready for new data.

```cobol
       3500-LOAD-DAY-SUMMARY-TBL.

             PERFORM 3510-SEARCH-DAY-SUM-TBL
                THRU 3510-SEARCH-DAY-SUM-TBL-EXIT.

             INITIALIZE HL-DAY-SUMMARY.
```

---

</SwmSnippet>

## Day Summary Table Search and Update

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Search for service date in
summary table"]
    click node1 openCode "track-a/FQHCCAL.cbl:516:519"
    subgraph loop1["For each summary entry in the table"]
      node1a{"Does summary entry date = service
date?"}
      click node1a openCode "track-a/FQHCCAL.cbl:525:527"
      node1a -->|"Yes"| node2["Updating Existing Day Summary Entries"]
      
      node2 --> node4["Aggregating Charges and Setting Line Flags"]
      
      node1a -->|"No"| node1a
    end
    loop1 -->|"No match found"| node3["Add and Stage Day Summary Entry"]
    

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node2 goToHeading "Updating Existing Day Summary Entries"
node2:::HeadingStyle
click node3 goToHeading "Add and Stage Day Summary Entry"
node3:::HeadingStyle
click node4 goToHeading "Aggregating Charges and Setting Line Flags"
node4:::HeadingStyle
```

This section is responsible for ensuring that each service date has a corresponding summary entry in the daily summary table. It updates existing entries or adds new ones as needed, aggregating charges and setting appropriate flags.

| Rule ID | Category        | Rule Name                                      | Description                                                                                                     | Implementation Details                                                                                                                                                                            |
| ------- | --------------- | ---------------------------------------------- | --------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Add summary entry for new service date         | If no summary entry exists for the given service date, a new summary entry is added to the table.               | The summary table can contain up to 450 entries. Each entry includes fields for date, payment rates, charges, and line flags. The new entry is staged for the given service date.                 |
| BR-002  | Decision Making | Update summary entry for existing service date | If a summary entry exists for the given service date, the existing entry is updated with new charges and flags. | The update process aggregates new charges and sets line flags in the matched summary entry. The fields updated include charges for medical, mental, MOD59, preventive, and associated line flags. |
| BR-003  | Decision Making | Summary entry date match                       | The summary entry is matched to the service date based on an exact date comparison.                             | The date is compared as an 8-digit number (YYYYMMDD). Only entries with an exact date match are considered for updating; otherwise, a new entry is added.                                         |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="516" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3510-SEARCH-DAY-SUM-TBL`, we look for an existing summary entry for the service date. If we don't find one, we call 3520-ADD-ENTRY to create it. If we do, we update the existing entry instead.

```cobol
       3510-SEARCH-DAY-SUM-TBL.

             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

                AT END
                   PERFORM 3520-ADD-ENTRY
                      THRU 3520-ADD-ENTRY-EXIT
```

---

</SwmSnippet>

### Add and Stage Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Increase maximum summary entries for
daily summary"] --> node2["Initialize new summary entry"]
    click node1 openCode "track-a/FQHCCAL.cbl:535:537"
    click node2 openCode "track-a/FQHCCAL.cbl:538:538"
    node2 --> node3["Set service date for new entry"]
    click node3 openCode "track-a/FQHCCAL.cbl:546:546"
    node3 --> node4["Stage new entry"]
    click node4 openCode "track-a/FQHCCAL.cbl:540:541"
    
    subgraph loop1["Stage new entry until correct position"]
        node4 --> node5{"Is new entry's service date less than
previous entry's date?"}
        click node5 openCode "track-a/FQHCCAL.cbl:543:544"
        node5 -->|"Yes"| node6["Move previous entry data to new entry"]
        click node6 openCode "track-a/FQHCCAL.cbl:568:569"
        node6 --> node7["Decrement entry index"]
        click node7 openCode "track-a/FQHCCAL.cbl:570:570"
        node7 --> node5
        node5 -->|"No"| node8["Exit loop"]
    end
    node8 --> node9["Update flags and charges for new entry"]
    click node9 openCode "track-a/FQHCCAL.cbl:548:549"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the addition of a new daily summary entry, ensuring the summary table remains sorted by service date and that all relevant fields for the new entry are initialized and updated.

| Rule ID | Category        | Rule Name                              | Description                                                                                                                             | Implementation Details                                                                                                                                                         |
| ------- | --------------- | -------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Create new daily summary entry         | When a new service line is processed, a new daily summary entry is created and the total count of summary entries is increased by one.  | The maximum number of summary entries is 450. The summary entry includes fields for date (8-digit number), payment rates, charge totals, and various flags (single character). |
| BR-002  | Calculation     | Set service date for new entry         | The service date for the new summary entry is set to the current service line date.                                                     | The service date is an 8-digit number copied from the current service line date.                                                                                               |
| BR-003  | Calculation     | Update flags and charges for new entry | After a new summary entry is added, all relevant flags and charge totals for the entry are updated to reflect the current service line. | Flags are single-character fields; charge totals are numeric fields with up to 9 digits and 2 decimal places.                                                                  |
| BR-004  | Decision Making | Maintain date order in summary table   | Each new daily summary entry is inserted into the summary table in ascending order by service date.                                     | The summary table is kept sorted by the 8-digit service date field. Entries are shifted as needed to maintain order.                                                           |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="533" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3520-ADD-ENTRY`, we bump up the max index and initialize a new summary entry for the service date. Then we call 3540-STAGE-ENTRY to shift existing entries and keep the table sorted by date.

```cobol
       3520-ADD-ENTRY.

             ADD 1 TO W-DAY-SUM-MAX.

             SET W-DS-INDX TO W-DAY-SUM-MAX.
             INITIALIZE W-DAY-SUM-ENTRY (W-DS-INDX).

             PERFORM 3540-STAGE-ENTRY
                THRU 3540-STAGE-ENTRY-EXIT
                  UNTIL W-DS-INDX = 1 OR
                     HL-LINE-SRVC-DATE NOT <
                       W-DS-DATE (W-DS-INDX - 1).
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="566" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3540-STAGE-ENTRY` is where we shift the W-DAY-SUM-ENTRY array down by one slot. The MOVE copies the previous entry to the current index, and then we decrement the index. This is just making space for a new entry while keeping everything in order.

```cobol
       3540-STAGE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX - 1) TO
                  W-DAY-SUM-ENTRY (W-DS-INDX).
             SET  W-DS-INDX DOWN BY 1.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="546" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3520-ADD-ENTRY, after making space for the new entry, we set HL-DS-DATE to the current service line date. Then we call 3550-UPDATE-FLAGS-CHARGES to make sure all the flags and charge totals for this new entry are up to date.

```cobol
             MOVE HL-LINE-SRVC-DATE TO HL-DS-DATE.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

### Aggregating Charges and Setting Line Flags

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Update flags and charges for current
line"]
    click node1 openCode "track-a/FQHCCAL.cbl:576:608"
    node1 --> node2{"Line type?"}
    click node2 openCode "track-a/FQHCCAL.cbl:578:592"
    node2 -->|"Medical"| node3["Add covered charges to medical total"]
    click node3 openCode "track-a/FQHCCAL.cbl:579:581"
    node3 --> node4{"Paid line?"}
    click node4 openCode "track-a/FQHCCAL.cbl:582:583"
    node4 -->|"Yes"| node5["Mark medical paid line present"]
    click node5 openCode "track-a/FQHCCAL.cbl:583:583"
    node4 -->|"No"| node17["Update day summary entry"]
    node2 -->|"Mental"| node7["Add covered charges to mental total"]
    click node7 openCode "track-a/FQHCCAL.cbl:586:588"
    node7 --> node8{"Paid line?"}
    click node8 openCode "track-a/FQHCCAL.cbl:589:590"
    node8 -->|"Yes"| node9["Mark mental paid line present"]
    click node9 openCode "track-a/FQHCCAL.cbl:590:590"
    node8 -->|"No"| node17
    node2 -->|"MOD59"| node10["Add covered charges to MOD59 total"]
    click node10 openCode "track-a/FQHCCAL.cbl:593:595"
    node10 --> node11{"Paid line?"}
    click node11 openCode "track-a/FQHCCAL.cbl:596:597"
    node11 -->|"Yes"| node12["Mark MOD59 paid line present"]
    click node12 openCode "track-a/FQHCCAL.cbl:597:597"
    node11 -->|"No"| node17
    node2 -->|"Other"| node13{"No additional payment and package type?"}
    click node13 openCode "track-a/FQHCCAL.cbl:599:602"
    node13 -->|"Encounter"| node14["Mark other package line present"]
    click node14 openCode "track-a/FQHCCAL.cbl:600:600"
    node14 --> node17
    node13 -->|"Preventive"| node15["Mark preventive line present"]
    click node15 openCode "track-a/FQHCCAL.cbl:603:603"
    node15 --> node16["Add covered charges to preventive total"]
    click node16 openCode "track-a/FQHCCAL.cbl:604:606"
    node16 --> node17
    node13 -->|"Neither"| node17
    node17["Update day summary entry"]
    click node17 openCode "track-a/FQHCCAL.cbl:608:608"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section aggregates covered charges by line type and sets flags to indicate the presence of paid or package lines. It ensures that the daily summary reflects all relevant line-level activity for further processing.

| Rule ID | Category        | Rule Name                               | Description                                                                                                                                                                                              | Implementation Details                                                                                                                                                                                                                   |
| ------- | --------------- | --------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Medical line aggregation and paid flag  | When a line is identified as medical, its covered charges are added to the medical total for the day. If the line is also marked as paid, the medical paid line flag is set to 'Y' in the daily summary. | Medical line type is identified by '01'. Paid line is identified by payment indicators '10', '13', or '14'. The medical paid flag is set to 'Y'. The medical total is a numeric value with up to 9 digits and 2 decimals.                |
| BR-002  | Calculation     | Mental line aggregation and paid flag   | When a line is identified as mental, its covered charges are added to the mental total for the day. If the line is also marked as paid, the mental paid line flag is set to 'Y' in the daily summary.    | Mental line type is identified by '02'. Paid line is identified by payment indicators '10', '13', or '14'. The mental paid flag is set to 'Y'. The mental total is a numeric value with up to 9 digits and 2 decimals.                   |
| BR-003  | Calculation     | MOD59 line aggregation and paid flag    | When a line is identified as MOD59, its covered charges are added to the MOD59 total for the day. If the line is also marked as paid, the MOD59 paid line flag is set to 'Y' in the daily summary.       | MOD59 line type is identified by '03'. Paid line is identified by payment indicators '10', '13', or '14'. The MOD59 paid flag is set to 'Y'. The MOD59 total is a numeric value with up to 9 digits and 2 decimals.                      |
| BR-004  | Calculation     | Preventive package aggregation and flag | When a line is identified as a preventive package with no additional payment, the preventive line flag is set to 'Y' and the covered charges are added to the preventive total for the day.              | No additional payment is identified by payment indicator '12'. Preventive package is identified by package flag '6'. The preventive line flag is set to 'Y'. The preventive total is a numeric value with up to 9 digits and 2 decimals. |
| BR-005  | Decision Making | Other package encounter flag            | When a line is identified as a package encounter with no additional payment, the other package line flag is set to 'Y' in the daily summary.                                                             | No additional payment is identified by payment indicator '12'. Package encounter is identified by package flag '5'. The other package line flag is set to 'Y'.                                                                           |
| BR-006  | Writing Output  | Daily summary update                    | At the end of processing each line, the daily summary entry is updated to reflect all accumulated totals and flags for that day.                                                                         | The daily summary entry contains totals for medical, mental, MOD59, and preventive charges, as well as flags for paid and package lines. Each field has a defined size and format as per the W-DAY-SUM-ENTRY structure.                  |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="576" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3550-UPDATE-FLAGS-CHARGES`, we start by checking if the line is medical, mental, or MOD59. For each, we add the covered charges to the right accumulator and set the paid flag if needed. This sets up the daily summary for later payment logic.

```cobol
       3550-UPDATE-FLAGS-CHARGES.

             IF MEDICAL-LINE
                COMPUTE HL-DS-TOT-MEDICAL-CHRGS =
                        HL-DS-TOT-MEDICAL-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MEDICAL-PAID-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="585" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we do the same thing for mental lines—add charges to the mental total and set the paid flag if the line is paid. This keeps mental line tracking separate from the others.

```cobol
             IF MENTAL-LINE
                COMPUTE HL-DS-TOT-MENTAL-CHRGS =
                        HL-DS-TOT-MENTAL-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MENTAL-PAID-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="592" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we handle MOD59 lines—add their charges to the MOD59 total and set the paid flag if needed. This keeps MOD59 logic isolated for later checks.

```cobol
             IF MOD59-LINE
                COMPUTE HL-DS-TOT-MOD59-CHRGS =
                        HL-DS-TOT-MOD59-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MOD59-PAID-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="599" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

This part flags the presence of a package encounter line with no extra payment. It’s just a marker for later logic to know these lines exist.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-ENCOUNTER
                SET OTHER-PKG-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="602" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After handling preventive package lines, we update the preventive totals and set the flag. Then we write the HL-DAY-SUMMARY back to the main summary entry so everything’s in sync for later steps.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-PREVENTIVE
                SET PREVENTIVE-LINE-PRESENT TO TRUE
                COMPUTE HL-DS-TOT-PREVENTIVE-CHRGS =
                        HL-DS-TOT-PREVENTIVE-CHRGS +
                        HL-COV-CHARGES.

             MOVE HL-DAY-SUMMARY TO W-DAY-SUM-ENTRY (W-DS-INDX).
```

---

</SwmSnippet>

### Updating Existing Day Summary Entries

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is there a day summary entry with date
equal to service line date?"}
    click node1 openCode "track-a/FQHCCAL.cbl:525:527"
    node1 -->|"Yes"| node2["Update summary and flags/charges for
that day"]
    click node2 openCode "track-a/FQHCCAL.cbl:555:560"
    node1 -->|"No"| node3["Skip updating"]
    click node3 openCode "track-a/FQHCCAL.cbl:525:527"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that day summary entries are kept current by updating them with new line-level information when a matching date is found.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                                                | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                 |
| ------- | --------------- | ----------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Refresh flags and charges on update | When updating a day summary entry, all relevant flags and charge totals are refreshed to reflect the latest service line information.                                      | Flags include medical paid line, mental paid line, MOD59 paid line, other package line, and preventive line. Charges include base payment rate, add-on payment rate, total medical charges, total mental charges, total MOD59 charges, and total preventive charges. All fields are updated to reflect the latest values from the service line, using numeric and single-character formats as defined. |
| BR-002  | Decision Making | Update matching day summary entry   | When a day summary entry exists with a date equal to the service line date, update the summary entry for that day with the latest flags and charges from the service line. | The summary entry includes fields for base payment rate, add-on payment rate, total medical charges, total mental charges, total MOD59 charges, total preventive charges, and various paid line flags. All fields are numeric or single-character flags as defined in the struct. Updates reflect the latest values from the service line.                                                             |
| BR-003  | Decision Making | Skip update when no matching date   | If no day summary entry exists with a date equal to the service line date, skip updating and leave the summary table unchanged.                                            | No fields are updated; the summary table remains as is.                                                                                                                                                                                                                                                                                                                                                |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="525" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3510-SEARCH-DAY-SUM-TBL, once we find a matching date in the summary table, we call 3530-UPDATE-ENTRY to update that entry with the latest line info. This keeps the summary accurate for each date.

```cobol
                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   PERFORM 3530-UPDATE-ENTRY
                      THRU 3530-UPDATE-ENTRY-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="555" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3530-UPDATE-ENTRY`, we copy the summary entry for the current date into HL-DAY-SUMMARY, update all the flags and totals with 3550-UPDATE-FLAGS-CHARGES, and then write it back. This keeps the summary entry current with the latest line data.

```cobol
       3530-UPDATE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO HL-DAY-SUMMARY.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

## Processing Validated Service Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Apply geographic adjustment factor to
claim payments"] --> node2{"Are there any service lines to
process?"}
    click node1 openCode "track-a/FQHCCAL.cbl:286:287"
    node2 -->|"Yes"| loop1
    node2 -->|"No"| node4["Finalize claim pricing"]
    click node2 openCode "track-a/FQHCCAL.cbl:290:290"
    
    subgraph loop1["For each service line in the claim (1 to
number of service lines)"]
        node3["Process service line"]
        click node3 openCode "track-a/FQHCCAL.cbl:291:294"
    end
    loop1 --> node4["Finalize claim pricing"]
    click node4 openCode "track-a/FQHCCAL.cbl:297:298"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section processes validated claim service lines, applies geographic adjustment factors, and finalizes claim pricing. It ensures that claim payments are calculated according to business rules and outputs the finalized pricing information.

| Rule ID | Category                        | Rule Name                                | Description                                                                                                                                                                                               | Implementation Details                                                                                             |
| ------- | ------------------------------- | ---------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation                     | Geographic adjustment factor application | The geographic adjustment factor is applied to claim payments based on the summary index value. The adjustment factor is sourced from the summary table entry corresponding to the current summary index. | The adjustment factor is a number with up to 1 digit before the decimal and 4 digits after (e.g., 9.9999).         |
| BR-002  | Decision Making                 | Conditional service line processing      | Service line processing is conditional on the presence of at least one valid day summary. If there are no valid day summaries, service line processing is skipped.                                        | The maximum day summary value is a number; service line processing occurs only if this value is greater than zero. |
| BR-003  | Writing Output                  | Claim pricing finalization               | Claim pricing is finalized after service line processing, regardless of whether any service lines were processed.                                                                                         | Finalized claim pricing includes total payment values and adjustment factors as output fields.                     |
| BR-004  | Invoking a Service or a Process | Service line iteration for payment       | Each service line in the claim is processed individually for payment logic, iterating from the first to the last service line as indicated by the service line count.                                     | Service line count is a number up to 450; each line is processed in sequence from 1 to the service line count.     |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="286" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After validating all lines in 2000-PROCESS-CLAIM, we set up the summary index and geo adjustment factor. If there’s at least one valid day summary, we loop through the lines again and call 4000-PROCESS-LINE to do the actual payment logic. Then we wrap up with the end-of-price routine.

```cobol
             SET W-DS-INDX TO W-DAY-SUM-MAX.
             MOVE W-DS-GAF (W-DS-INDX) TO HC-GEO-ADJ-FACT.


             IF W-DAY-SUM-MAX > 0
                PERFORM 4000-PROCESS-LINE
                   THRU 4000-PROCESS-LINE-EXIT
                     VARYING LN-SUB FROM 1 BY 1
                       UNTIL LN-SUB > I-SRVC-LINE-CNT.


             PERFORM 5000-END-PRICE-RTN
                THRU 5000-END-PRICE-RTN-EXIT.
```

---

</SwmSnippet>

## Line-Level Payment Calculation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line finalized? (Return code >= 10)"}
    click node1 openCode "track-a/FQHCCAL.cbl:616:617"
    node1 -->|"Yes"| node6["Exit: No further processing"]
    click node6 openCode "track-a/FQHCCAL.cbl:617:617"
    node1 -->|"No"| node2{"Not paid (11) or Telehealth ( 2)?"}
    click node2 openCode "track-a/FQHCCAL.cbl:621:622"
    node2 -->|"Yes"| node6
    node2 -->|"No"| node3{"No additional payment (12) &
Package/Preventive (5/6)?"}
    click node3 openCode "track-a/FQHCCAL.cbl:624:625"
    node3 -->|"Yes"| node6
    node3 -->|"No"| node4{"Paid line (10/13/14)?"}
    click node4 openCode "track-a/FQHCCAL.cbl:627:629"
    node4 -->|"Yes"| node5["Calculating Line Payment Amounts"]
    
    node4 -->|"No"| node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "Calculating Line Payment Amounts"
node5:::HeadingStyle
```

This section governs the calculation of payment amounts for individual service lines in a claim, applying business rules to determine eligibility, special handling, and calculation triggers for each line.

| Rule ID | Category        | Rule Name                                         | Description                                                                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                                              |
| ------- | --------------- | ------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Reading Input   | Day summary matching for paid lines               | For paid lines, the day summary record is selected by matching the service date of the line. Only the summary entry with the same date is used for calculations.                                                                  | Service date is an 8-digit number. Only the summary entry with a matching date is used for calculations.                                                                                                                                            |
| BR-002  | Calculation     | Paid line calculation trigger                     | For paid lines (payment indicator '10', '13', or '14'), the program retrieves the day summary record matching the service date, then performs line payment and coinsurance calculations, and updates claim totals.                | Payment indicator values: '10', '13', '14' for paid lines. Service date must be non-zero. Output fields updated: payment amount, add-on payment, coinsurance, claim totals. Output format: payment fields are numeric with 9 digits and 2 decimals. |
| BR-003  | Decision Making | Finalized line early exit                         | If a service line is finalized (return code is 10 or higher), no further processing is performed for that line.                                                                                                                   | Return code values: 10 and above indicate finalized or not payable lines. No output fields are updated for these lines beyond their existing state.                                                                                                 |
| BR-004  | Decision Making | Not paid or telehealth line handling              | If a service line is marked as not paid (payment indicator '11') or telehealth (payment indicator ' 2'), the line's return code is set to 08 and no payment calculation is performed.                                             | Payment indicator values: '11' for not paid, ' 2' for telehealth. Return code set to 08. Output format: return code field is a 2-digit number.                                                                                                      |
| BR-005  | Decision Making | Package/preventive no additional payment handling | If a service line has no additional payment (payment indicator '12') and is a package encounter (package flag '5') or preventive (package flag '6'), the line's return code is set to 09 and no payment calculation is performed. | Payment indicator value: '12' for no additional payment. Package flag values: '5' for encounter, '6' for preventive. Return code set to 09. Output format: return code field is a 2-digit number.                                                   |
| BR-006  | Writing Output  | Line output and reset                             | After processing each line, the output record is updated with the calculated payment, add-on payment, coinsurance, and return code, and hold variables are reset for the next line.                                               | Output fields: payment amount, add-on payment, coinsurance, return code. Payment fields are numeric with 9 digits and 2 decimals. Return code is a 2-digit number. Hold variables are reset for the next line.                                      |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="614" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4000-PROCESS-LINE`, we bail out early for any line with a return code 10 or higher—those lines are already marked as not payable or invalid.

```cobol
       4000-PROCESS-LINE.

             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10
                GO TO 4000-PROCESS-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="619" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After passing the early exit, we prep the line data for calculations and set special return codes for not paid, telehealth, or package lines with no extra payment.

```cobol
             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.

             IF NOT-PAID OR TELEHEALTH
                MOVE 08 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="624" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we catch package lines with no extra payment and set their return code to 09, so they’re handled differently downstream.

```cobol
             IF NO-ADDTNL-PYMT AND (PKG-ENCOUNTER OR PKG-PREVENTIVE)
                MOVE 09 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="627" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For paid lines, we pull the day summary record, run the payment and coinsurance calcs, and update claim totals. All this only happens if the service date is set.

```cobol
             IF PAID-LINE
                PERFORM 4100-GET-DAY-SUM-REC
                   THRU 4100-GET-DAY-SUM-REC-EXIT
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="652" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4100-GET-DAY-SUM-REC`, we loop through the summary entries to find the one matching the line’s service date and copy it into HL-DAY-SUMMARY for calculations.

```cobol
       4100-GET-DAY-SUM-REC.

             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

                AT END
                   GO TO 4100-GET-DAY-SUM-REC-EXIT

                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO
                   HL-DAY-SUMMARY.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="631" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4000-PROCESS-LINE, after pulling the day summary, we jump straight into the line payment calculation, then coinsurance, then update totals. Finally, we write the output and reset the hold variables for the next line.

```cobol
                IF HL-DS-DATE NOT = ZEROS

                   PERFORM 4200-CALC-LINE-PYMT
                      THRU 4200-CALC-LINE-PYMT-EXIT

                   PERFORM 4300-CALC-COIN-REIM
                      THRU 4300-CALC-COIN-REIM-EXIT

                   PERFORM 4400-UPDATE-CLAIM-TOTALS
                      THRU 4400-UPDATE-CLAIM-TOTALS-EXIT
                END-IF
             END-IF.

             MOVE HL-LINE-O TO O-LINE-LEVEL-OUTPUT (LN-SUB).

             INITIALIZE HOLD-LINE-LEVEL-ITEMS.
```

---

</SwmSnippet>

### Calculating Line Payment Amounts

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Determine payment scenario for service
line"]
    click node1 openCode "track-a/FQHCCAL.cbl:668:669"
    node1 --> node2{"Which payment scenario applies?"}
    click node2 openCode "track-a/FQHCCAL.cbl:670:681"
    node2 -->|"Paid Encounter or Paid GFTF"| node3["Calculate payment rate: base rate * geo
factor"]
    click node3 openCode "track-a/FQHCCAL.cbl:671:672"
    node2 -->|"Paid With Add-On"| node4["Calculate pre-add-on rate and add-on
payment"]
    click node4 openCode "track-a/FQHCCAL.cbl:675:681"
    node2 -->|"MA Claim with revenue code"| node5{"Is payment rate > MA plan amount?"}
    click node5 openCode "track-a/FQHCCAL.cbl:684:694"
    node5 -->|"Yes"| node6["Set payment = rate - plan amount, return
code 06"]
    click node6 openCode "track-a/FQHCCAL.cbl:687:689"
    node5 -->|"No"| node7["Set payment = 0, return code 07"]
    click node7 openCode "track-a/FQHCCAL.cbl:692:693"
    node2 -->|"Medical, Mental, or MOD59 line"| node8{"Service line type?"}
    click node8 openCode "track-a/FQHCCAL.cbl:699:723"
    node8 -->|"Medical"| node9{"Total medical charges < payment rate?"}
    click node9 openCode "track-a/FQHCCAL.cbl:700:704"
    node9 -->|"Yes"| node10["Set payment = total medical charges"]
    click node10 openCode "track-a/FQHCCAL.cbl:701:701"
    node9 -->|"No"| node11["Set payment = payment rate"]
    click node11 openCode "track-a/FQHCCAL.cbl:703:703"
    node8 -->|"Mental"| node12{"Total mental charges < payment rate?"}
    click node12 openCode "track-a/FQHCCAL.cbl:709:713"
    node12 -->|"Yes"| node13["Set payment = total mental charges"]
    click node13 openCode "track-a/FQHCCAL.cbl:710:710"
    node12 -->|"No"| node14["Set payment = payment rate"]
    click node14 openCode "track-a/FQHCCAL.cbl:712:712"
    node8 -->|"MOD59"| node15{"Total MOD59 charges < payment rate?"}
    click node15 openCode "track-a/FQHCCAL.cbl:718:722"
    node15 -->|"Yes"| node16["Set payment = total MOD59 charges"]
    click node16 openCode "track-a/FQHCCAL.cbl:719:719"
    node15 -->|"No"| node17["Set payment = payment rate"]
    click node17 openCode "track-a/FQHCCAL.cbl:721:721"
    %% Return code assignment for paid scenarios
    node3 --> node18{"Is Paid Encounter, Paid With Add-On, or
Paid GFTF?"}
    click node18 openCode "track-a/FQHCCAL.cbl:726:751"
    node18 -->|"Paid Encounter"| node19{"Is payment = payment rate?"}
    click node19 openCode "track-a/FQHCCAL.cbl:727:732"
    node19 -->|"Yes"| node20["Return code 01"]
    click node20 openCode "track-a/FQHCCAL.cbl:728:728"
    node19 -->|"No"| node21["Return code 02, add-on payment = 0"]
    click node21 openCode "track-a/FQHCCAL.cbl:730:731"
    node18 -->|"Paid With Add-On"| node22{"Is payment = payment rate?"}
    click node22 openCode "track-a/FQHCCAL.cbl:736:741"
    node22 -->|"Yes"| node23["Return code 05"]
    click node23 openCode "track-a/FQHCCAL.cbl:737:737"
    node22 -->|"No"| node24["Return code 02, add-on payment = 0"]
    click node24 openCode "track-a/FQHCCAL.cbl:739:740"
    node18 -->|"Paid GFTF"| node25{"Is payment = payment rate?"}
    click node25 openCode "track-a/FQHCCAL.cbl:745:750"
    node25 -->|"Yes"| node26["Return code 21"]
    click node26 openCode "track-a/FQHCCAL.cbl:746:746"
    node25 -->|"No"| node27["Return code 22, add-on payment = 0"]
    click node27 openCode "track-a/FQHCCAL.cbl:748:749"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment amount and return code for each service line in a claim, based on the payment scenario and service line type. It ensures that payments are calculated according to business rules for each scenario, including special handling for add-ons and MA plan coordination.

| Rule ID | Category        | Rule Name                    | Description                                                                                                                                                                                                                                                                     | Implementation Details                                                                                                                                                                      |
| ------- | --------------- | ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Base Rate with Geo Factor    | For Paid Encounter or Paid GFTF scenarios, the payment rate is calculated as the base rate multiplied by the geographic adjustment factor.                                                                                                                                      | The payment rate is a number calculated as: base rate \* geographic adjustment factor. No additional add-on is applied in this rule.                                                        |
| BR-002  | Calculation     | Add-On Payment Calculation   | For Paid With Add-On scenarios, the pre-add-on rate is calculated as base rate times geo factor, then the final payment rate is the pre-add-on rate multiplied by the add-on rate. The add-on payment is the difference between the pre-add-on rate and the final payment rate. | The add-on payment is a number calculated as: (base rate \* geo factor) - ((base rate \* geo factor) \* add-on rate).                                                                       |
| BR-003  | Calculation     | Lesser of Charges or Rate    | For Medical, Mental, or MOD59 service lines, the payment is set to the lower of the total charges for that line type or the payment rate.                                                                                                                                       | Payment is a number equal to the lesser of total charges (including covered charges) or the payment rate.                                                                                   |
| BR-004  | Decision Making | MA Plan Coordination         | For MA Claims with the special revenue code, if the payment rate is greater than the MA plan amount, the payment is set to the difference and return code 06 is assigned. If not, payment is zero and return code 07 is assigned.                                               | Return code 06 indicates payment is the difference between payment rate and MA plan amount. Return code 07 indicates payment is zero. Payment is a number, return code is a two-digit code. |
| BR-005  | Decision Making | Paid Encounter Return Code   | For Paid Encounter, if the payment equals the payment rate, return code 01 is assigned. Otherwise, return code 02 is assigned and the add-on payment is set to zero.                                                                                                            | Return code 01 indicates payment matches the rate. Return code 02 indicates a mismatch and add-on payment is zeroed. Return code is a two-digit code.                                       |
| BR-006  | Decision Making | Paid With Add-On Return Code | For Paid With Add-On, if the payment equals the payment rate, return code 05 is assigned. Otherwise, return code 02 is assigned and the add-on payment is set to zero.                                                                                                          | Return code 05 indicates payment matches the rate. Return code 02 indicates a mismatch and add-on payment is zeroed. Return code is a two-digit code.                                       |
| BR-007  | Decision Making | Paid GFTF Return Code        | For Paid GFTF, if the payment equals the payment rate, return code 21 is assigned. Otherwise, return code 22 is assigned and the add-on payment is set to zero.                                                                                                                 | Return code 21 indicates payment matches the rate. Return code 22 indicates a mismatch and add-on payment is zeroed. Return code is a two-digit code.                                       |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="668" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4200-CALC-LINE-PYMT`, we start by multiplying the base rate by the GAF for encounter and GFTF payments. For add-on payments, we do the same, then apply the add-on rate and track the add-on amount separately.

```cobol
       4200-CALC-LINE-PYMT.

             IF PAID-ENCOUNTER OR PAID-GFTF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="675" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on lines, we first get the base\*GAF, then multiply by the add-on rate, and the difference is stored as the add-on payment. This keeps the add-on logic clear and traceable.

```cobol
             IF PAID-WITH-ADD-ON
                COMPUTE HL-PPS-RATE-PRE-ADD-ON ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-PPS-RATE-PRE-ADD-ON * HL-DS-ADD-ON-PMT-RATE
                COMPUTE HL-LITEM-ADD-ON-PYMT =
                        HL-PPS-RATE-PRE-ADD-ON - HL-PPS-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="684" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For MA claims with the special revenue code, we check if the PPS rate beats the MA plan amount. If yes, we pay the difference and set code 06; if not, payment is zero and code 07. Then we’re done with this line.

```cobol
             IF MA-CLAIM AND MA-CLAIM-REV

                IF HL-PPS-RATE > I-MA-PLAN-AMT
                   COMPUTE HL-LITEM-PYMT =
                           HL-PPS-RATE - I-MA-PLAN-AMT
                   MOVE 06 TO HL-LITEM-RETURN-CODE

                ELSE
                   MOVE 0  TO HL-LITEM-PYMT
                   MOVE 07 TO HL-LITEM-RETURN-CODE
                END-IF
                GO TO 4200-CALC-LINE-PYMT-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="699" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For medical lines, we pay the lower of the total charges or the PPS rate. Same logic applies for mental and MOD59 lines in the next blocks.

```cobol
             IF MEDICAL-LINE
                IF HL-DS-TOT-MEDICAL-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MEDICAL-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="708" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Same deal for mental lines—pay the lower of the mental charges or the PPS rate.

```cobol
             IF MENTAL-LINE
                IF HL-DS-TOT-MENTAL-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MENTAL-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="717" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

MOD59 lines get the same treatment—pay the lower of MOD59 charges or the PPS rate.

```cobol
             IF MOD59-LINE
                IF HL-DS-TOT-MOD59-CHRGS < HL-PPS-RATE
                   MOVE HL-DS-TOT-MOD59-CHRGS TO HL-LITEM-PYMT
                ELSE
                   MOVE HL-PPS-RATE TO HL-LITEM-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="726" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For encounter payments, if the payment matches the PPS rate, we set code 01. If not, code 02 and zero out the add-on. Same logic applies for add-on and GFTF payments in the next blocks.

```cobol
             IF PAID-ENCOUNTER
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 01 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 02 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="735" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on payments, code 05 means everything matched, otherwise code 02 and the add-on is set to zero.

```cobol
             IF PAID-WITH-ADD-ON
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 05 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 02 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="744" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GFTF payments, code 21 means the payment matches the rate, otherwise code 22 and the add-on is zeroed out.

```cobol
             IF PAID-GFTF
                IF HL-LITEM-PYMT = HL-PPS-RATE
                   MOVE 21 TO HL-LITEM-RETURN-CODE
                ELSE
                   MOVE 22 TO HL-LITEM-RETURN-CODE
                   MOVE 0 TO HL-LITEM-ADD-ON-PYMT
                END-IF
             END-IF.
```

---

</SwmSnippet>

### Calculating Coinsurance and Reimbursement

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
  node1{"Is this a Medicare Advantage claim with
specific revenue code?"}
  click node1 openCode "track-a/FQHCCAL.cbl:760:764"
  node1 -->|"Yes"| node2["Set coinsurance to 0 and reimbursement
to payment amount"]
  click node2 openCode "track-a/FQHCCAL.cbl:761:762"
  node1 -->|"No"| node3["Handling Mixed Preventive and Package Days"]
  
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Handling Mixed Preventive and Package Days"
node3:::HeadingStyle
```

This section determines how coinsurance and reimbursement are calculated for a claim line, based on claim type and line characteristics. It ensures that special rules for Medicare Advantage and preventive/package lines are applied where appropriate.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                                                             | Implementation Details                                                                                                                                    |
| ------- | --------------- | ------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Standard Coinsurance Calculation                 | If there is no preventive line present, calculate coinsurance as 20% of the payment amount for the line, rounded to two decimal places.                                                 | Coinsurance is calculated as 20% (0.20) of the payment amount, rounded to two decimal places. Output is a number with two decimal places.                 |
| BR-002  | Decision Making | Medicare Advantage Special Revenue Code Shortcut | If the claim is a Medicare Advantage claim with the special revenue code, set the coinsurance amount to zero and set the reimbursement amount equal to the payment amount for the line. | Coinsurance is set to 0. Reimbursement is set to the payment amount for the line. Both are numbers with two decimal places.                               |
| BR-003  | Decision Making | All-Preventive Line Calculation                  | If a preventive line is present and no other package line is present, perform the all-preventive calculation for coinsurance and reimbursement.                                         | The calculation is delegated to the all-preventive calculation logic. Output is coinsurance and reimbursement amounts as numbers with two decimal places. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="758" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4300-CALC-COIN-REIM`, if it’s a Medicare Advantage claim with the special revenue code, we set coinsurance to zero, move the payment to reimbursement, and exit. No further coin logic needed.

```cobol
       4300-CALC-COIN-REIM.

             IF MA-CLAIM AND MA-CLAIM-REV
                MOVE 0 TO HL-LITEM-COIN
                MOVE HL-LITEM-PYMT TO HL-LITEM-REIM
                GO TO 4300-CALC-COIN-REIM-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="767" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If there’s no preventive line, we just run the standard coinsurance calculation. The other branches handle special cases with preventive/package lines.

```cobol
             IF NOT PREVENTIVE-LINE-PRESENT
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="796" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4320-STANDARD-COIN`, we just multiply the payment by 0.20 to get the coinsurance amount. Nothing fancy here.

```cobol
       4320-STANDARD-COIN.

             COMPUTE HL-LITEM-COIN ROUNDED =
                     HL-LITEM-PYMT * W-COIN-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="773" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If there’s a preventive line and no other package lines, we jump to the all-preventive calculation. This handles the special cost-sharing rules for those cases.

```cobol
             IF PREVENTIVE-LINE-PRESENT AND
                NOT OTHER-PKG-LINE-PRESENT

                PERFORM 4330-ALL-PREVENTIVE
                   THRU 4330-ALL-PREVENTIVE-EXIT
             END-IF.
```

---

</SwmSnippet>

#### Handling All-Preventive Service Days

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Reset coinsurance amount to zero for
preventive service"]
    click node1 openCode "track-a/FQHCCAL.cbl:807:807"
    node1 --> node2{"Is return code 01 or 05?"}
    click node2 openCode "track-a/FQHCCAL.cbl:809:810"
    node2 -->|"Yes"| node3["Set return code to 03 (Preventive
covered)"]
    click node3 openCode "track-a/FQHCCAL.cbl:810:810"
    node2 -->|"No"| node4{"Is return code 02?"}
    click node4 openCode "track-a/FQHCCAL.cbl:813:814"
    node4 -->|"Yes"| node5["Set return code to 04 (Preventive not
covered)"]
    click node5 openCode "track-a/FQHCCAL.cbl:814:814"
    node4 -->|"No"| node6["No change to return code"]
    click node6 openCode "track-a/FQHCCAL.cbl:807:815"
    node3 --> node6
    node5 --> node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that when a service day is classified as all-preventive, coinsurance is not charged and the return code is updated to reflect preventive coverage for reporting and payment consistency.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                     | Implementation Details                                                                                                                        |
| ------- | --------------- | ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Zero coinsurance for preventive     | For all-preventive service days, the coinsurance amount is set to zero, ensuring that no coinsurance is charged to the patient. | The coinsurance amount is set to the numeric value 0. The output format for coinsurance is a number with up to 9 digits and 2 decimal places. |
| BR-002  | Decision Making | Preventive covered code mapping     | If the return code for the service line is 01 or 05, it is updated to 03 to indicate that the preventive service is covered.    | Return code 03 indicates 'preventive covered'. The return code is a 2-digit number.                                                           |
| BR-003  | Decision Making | Preventive not covered code mapping | If the return code for the service line is 02, it is updated to 04 to indicate that the preventive service is not covered.      | Return code 04 indicates 'preventive not covered'. The return code is a 2-digit number.                                                       |
| BR-004  | Decision Making | No change for other codes           | If the return code is not 01, 02, or 05, it remains unchanged for all-preventive service days.                                  | Return code remains as originally set. The return code is a 2-digit number.                                                                   |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="805" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4330-ALL-PREVENTIVE`, we zero out coinsurance and remap the return code to flag this as an all-preventive day.

```cobol
       4330-ALL-PREVENTIVE.

             MOVE 0 TO HL-LITEM-COIN.

             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="813" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the return code was 02, we flip it to 04 for all-preventive. This keeps the reporting codes consistent with the payment logic.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

#### Handling Mixed Preventive and Package Days

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are both PREVENTIVE-LINE-PRESENT and
OTHER-PKG-LINE-PRESENT true?"}
    click node1 openCode "track-a/FQHCCAL.cbl:781:782"
    node1 -->|"Yes"| node2["Adjust for preventive and other package
lines"]
    click node2 openCode "track-a/FQHCCAL.cbl:784:785"
    node2 --> node3["Set reimbursable amount = Payment -
Coinsurance"]
    click node3 openCode "track-a/FQHCCAL.cbl:789:790"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how to handle claims that include both preventive and other package service lines, ensuring the correct adjustments are made and the reimbursable amount is calculated appropriately.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                  | Implementation Details                                                                                                                                                            |
| ------- | --------------- | ------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Reimbursable amount calculation | The reimbursable amount for a line is always calculated as the payment amount minus the coinsurance amount, regardless of the presence of preventive or other package lines. | The reimbursable amount is a number with up to 9 digits before the decimal and 2 digits after the decimal (e.g., 999999999.99).                                                   |
| BR-002  | Decision Making | Mixed line adjustment           | When both preventive and other package lines are present in a claim, an adjustment routine is performed before calculating the reimbursable amount.                          | The adjustment is performed only when both flags are set to 'Y'. No specific output format is changed by this rule, but it may affect the values used in subsequent calculations. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="781" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If both preventive and other package lines are present, we call the mixed-case routine. After all the coin logic, we always set reimbursement to payment minus coinsurance.

```cobol
             IF PREVENTIVE-LINE-PRESENT AND
                OTHER-PKG-LINE-PRESENT

                PERFORM 4340-SOME-PREVENTIVE
                   THRU 4340-SOME-PREVENTIVE-EXIT
             END-IF.


             COMPUTE HL-LITEM-REIM =
                     HL-LITEM-PYMT - HL-LITEM-COIN.
```

---

</SwmSnippet>

### Handling Mixed Preventive and Other Service Days

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is either: (Mental health adjustment
(HL-COMP-ADJ-FLAG = '02') AND Medical
paid line present
(HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y')) OR
(MOD59 modifier (HL-COMP-ADJ-FLAG =
'03') AND (Medical paid line
(HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y') OR
Mental paid line
(HL-DS-MENTAL-PAID-LINE-FLAG = 'Y')))?"}
    click node1 openCode "track-a/FQHCCAL.cbl:823:825"
    node1 -->|"Yes"| node2["Apply standard coinsurance calculation
for preventive claim"]
    click node2 openCode "track-a/FQHCCAL.cbl:826:827"
    node1 -->|"No"| node3["Apply adjustment for preventive claim"]
    click node3 openCode "track-a/FQHCCAL.cbl:830:831"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply standard coinsurance or a preventive adjustment for claims involving mixed preventive and other service days, based on the presence of specific service types and paid lines.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                                                                                                                            | Implementation Details                                                                                                                                                                                                                              |
| ------- | --------------- | ------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Mental health with medical paid line | When the claim line is a mental health adjustment (HL-COMP-ADJ-FLAG = '02') and a medical paid line is present (HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y'), the standard coinsurance calculation is applied to the preventive claim.                                                          | HL-COMP-ADJ-FLAG value '02' indicates a mental health adjustment. HL-DS-MEDICAL-PAID-LINE-FLAG value 'Y' indicates a paid medical line. The output is the selection of the standard coinsurance calculation for the preventive claim.               |
| BR-002  | Decision Making | MOD59 with paid line                 | When the claim line is a MOD59 adjustment (HL-COMP-ADJ-FLAG = '03') and either a medical paid line (HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y') or a mental paid line (HL-DS-MENTAL-PAID-LINE-FLAG = 'Y') is present, the standard coinsurance calculation is applied to the preventive claim. | HL-COMP-ADJ-FLAG value '03' indicates a MOD59 adjustment. HL-DS-MEDICAL-PAID-LINE-FLAG and HL-DS-MENTAL-PAID-LINE-FLAG value 'Y' indicate paid lines. The output is the selection of the standard coinsurance calculation for the preventive claim. |
| BR-003  | Decision Making | Preventive adjustment fallback       | If neither the mental health with medical paid line nor the MOD59 with paid line conditions are met, the preventive adjustment calculation is applied to the claim line.                                                                                                               | This rule applies when neither of the above conditions are met. The output is the selection of the preventive adjustment calculation for the claim line.                                                                                            |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="821" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4340-SOME-PREVENTIVE` checks if the line is a mental health service with a paid medical line, or a MOD59 line with a paid medical or mental line. If either is true, it calls 4320-STANDARD-COIN to run the regular coinsurance logic. Otherwise, it calls 4341-ADJ-FOR-PREVENTIVE to apply the preventive adjustment. This split makes sure we only reduce coinsurance for preventive services when the rules say so.

```cobol
       4340-SOME-PREVENTIVE.

             IF (MENTAL-LINE AND MEDICAL-PAID-LINE-PRESENT) OR
                (MOD59-LINE AND (MEDICAL-PAID-LINE-PRESENT OR
                 MENTAL-PAID-LINE-PRESENT))
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT

             ELSE
                PERFORM 4341-ADJ-FOR-PREVENTIVE
                   THRU 4341-ADJ-FOR-PREVENTIVE-EXIT
             END-IF.
```

---

</SwmSnippet>

### Adjusting Coinsurance for Preventive Services

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line item payment greater than total
preventive charges?"}
    click node1 openCode "track-a/FQHCCAL.cbl:840:850"
    node1 -->|"Yes"| node2["Calculate coinsurance: (payment -
preventive charges) × 20%"]
    click node2 openCode "track-a/FQHCCAL.cbl:842:846"
    node1 -->|"No"| node3["Set coinsurance to 0"]
    click node3 openCode "track-a/FQHCCAL.cbl:849:849"
    node2 --> node4{"Is return code 01 or 05?"}
    node3 --> node4
    click node4 openCode "track-a/FQHCCAL.cbl:853:855"
    node4 -->|"Yes"| node5["Set return code to 03"]
    click node5 openCode "track-a/FQHCCAL.cbl:854:854"
    node4 -->|"No"| node6{"Is return code 02?"}
    click node6 openCode "track-a/FQHCCAL.cbl:857:859"
    node5 --> node8["Finish"]
    node6 -->|"Yes"| node7["Set return code to 04"]
    click node7 openCode "track-a/FQHCCAL.cbl:858:858"
    node6 -->|"No"| node8["Finish"]
    node7 --> node8
    click node8 openCode "track-a/FQHCCAL.cbl:859:859"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that coinsurance is only applied to the non-preventive portion of a line item and updates the return code to reflect preventive adjustments, supporting accurate downstream reporting and compliance with preventive service rules.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                   | Implementation Details                                                                                                                                                                    |
| ------- | --------------- | ------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Non-preventive coinsurance calculation           | If the line item payment exceeds the total preventive charges, coinsurance is calculated only on the non-preventive portion at a rate of 20%. | The coinsurance rate is 20%. The coinsurance amount is calculated as (payment - preventive charges) × 0.20. The output is a numeric value representing the coinsurance for the line item. |
| BR-002  | Calculation     | Zero coinsurance for all-preventive lines        | If the line item payment does not exceed the total preventive charges, coinsurance for the line is set to zero.                               | The coinsurance amount is set to zero. The output is a numeric value representing the coinsurance for the line item, which will be zero in this case.                                     |
| BR-003  | Decision Making | Return code update for preventive adjustment     | If the return code is 01 or 05 after coinsurance adjustment, update it to 03 to indicate a preventive adjustment was made.                    | The return code is updated to 03. The output is a two-digit numeric code indicating the adjustment status for the line item.                                                              |
| BR-004  | Decision Making | Return code update for all-preventive adjustment | If the return code is 02 after coinsurance adjustment, update it to 04 to indicate an all-preventive adjustment was made.                     | The return code is updated to 04. The output is a two-digit numeric code indicating the adjustment status for the line item.                                                              |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="838" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4341-ADJ-FOR-PREVENTIVE`, if the line payment is more than the total preventive charges, we only apply coinsurance to the non-preventive part. If not, coinsurance is zero. This keeps preventive services from triggering coinsurance when they shouldn't.

```cobol
       4341-ADJ-FOR-PREVENTIVE.

             IF HL-LITEM-PYMT > HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-BASE-COIN-AMT ROUNDED =
                        HL-LITEM-PYMT - HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-LITEM-COIN ROUNDED =
                        HL-BASE-COIN-AMT * W-COIN-RATE

             ELSE
                MOVE 0 TO HL-LITEM-COIN
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="853" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After calculating coinsurance, if the return code was 01 or 05, we flip it to 03. This flags the line as having a preventive adjustment instead of a regular payment, so reporting stays consistent.

```cobol
             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="857" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the return code was 02, we set it to 04. This marks the line as an all-preventive adjustment, so downstream logic and reports know coinsurance was handled under the preventive rules.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

### Accumulating Claim Totals

This section is responsible for accumulating the total payment, coinsurance, and reimbursement amounts for a claim by adding each service line's values to the claim-level totals.

| Rule ID | Category    | Rule Name                        | Description                                                                                                            | Implementation Details                                                                                                                                                     |
| ------- | ----------- | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Claim payment accumulation       | The total claim payment amount is calculated as the sum of all service line payment amounts for the claim.             | The payment amount is a number with up to 9 digits before the decimal and 2 digits after the decimal. The accumulated total is stored in a field of the same format.       |
| BR-002  | Calculation | Claim coinsurance accumulation   | The total claim coinsurance amount is calculated as the sum of all service line coinsurance amounts for the claim.     | The coinsurance amount is a number with up to 9 digits before the decimal and 2 digits after the decimal. The accumulated total is stored in a field of the same format.   |
| BR-003  | Calculation | Claim reimbursement accumulation | The total claim reimbursement amount is calculated as the sum of all service line reimbursement amounts for the claim. | The reimbursement amount is a number with up to 9 digits before the decimal and 2 digits after the decimal. The accumulated total is stored in a field of the same format. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="865" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4400-UPDATE-CLAIM-TOTALS` just adds the current line's payment, coinsurance, and reimbursement to the running claim totals. This is how we get the final numbers for the whole claim.

```cobol
       4400-UPDATE-CLAIM-TOTALS.

             COMPUTE HC-TOT-CLM-PYMT =
                     HC-TOT-CLM-PYMT + HL-LITEM-PYMT.

             COMPUTE HC-TOT-CLM-COIN =
                     HC-TOT-CLM-COIN + HL-LITEM-COIN.

             COMPUTE HC-TOT-CLM-REIM =
                     HC-TOT-CLM-REIM + HL-LITEM-REIM.
```

---

</SwmSnippet>

## Finalizing and Outputting Claim Results

This section finalizes the processing of a claim by outputting the claim-level results and resetting the internal state to prepare for the next claim.

| Rule ID | Category       | Rule Name                  | Description                                                                                                                                  | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                                |
| ------- | -------------- | -------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Writing Output | Output claim-level results | The finalized claim-level results are transferred to the output record for downstream use at the end of claim processing.                    | The output record contains the finalized claim-level results, including calculation version (string, 7 bytes), total claim payment (number, 11 bytes with 2 decimals), total claim coinsurance (number, 11 bytes with 2 decimals), geographic adjustment factor (number, 6 bytes with 4 decimals), and claim return code (number, 2 bytes). The output format matches the structure of the claim-level output fields. |
| BR-002  | Technical Step | Reset claim-level state    | After outputting the claim-level results, all holding variables related to the claim are cleared to prepare for the next claim's processing. | All fields in the holding variables related to the claim are reset to their initial state (e.g., numeric fields to zero, alphanumeric fields to spaces). This ensures no residual data from the previous claim affects the next claim.                                                                                                                                                                                |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="880" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`5000-END-PRICE-RTN` copies all the claim-level results to the output record for downstream use, then clears out the holding variables so the next claim starts fresh.

```cobol
       5000-END-PRICE-RTN.

             MOVE HC-CLAIM-O TO O-CLAIM-LEVEL-OUTPUT.
             INITIALIZE HOLD-CLAIM-LEVEL-ITEMS.
```

---

</SwmSnippet>

&nbsp;

*This is an auto-generated document by Swimm 🌊 and has not yet been verified by a human*

<SwmMeta version="3.0.0"><sup>Powered by [Swimm](https://staging.swimm.cloud/)</sup></SwmMeta>
