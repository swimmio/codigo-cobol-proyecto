---
title: FQHCCAL - FQHC Claim Processing
---
# Overview

This document explains the flow of processing FQHC claims. The system validates claim eligibility, processes each service line according to business rules, calculates payments and adjustments, and produces a finalized claim output.

```mermaid
flowchart TD
    node1["Input Validation and Claim Routing"]:::HeadingStyle
    click node1 goToHeading "Input Validation and Claim Routing"
    node1 --> node2["Service Line Validation Loop"]:::HeadingStyle
    click node2 goToHeading "Service Line Validation Loop"
    node2 --> node3["IOCE Flag Checks and Line Classification"]:::HeadingStyle
    click node3 goToHeading "IOCE Flag Checks and Line Classification"
    node3 --> node4["Medical HCPCS Code Validation"]:::HeadingStyle
    click node4 goToHeading "Medical HCPCS Code Validation"
    node4 --> node5["Mental Health HCPCS Validation"]:::HeadingStyle
    click node5 goToHeading "Mental Health HCPCS Validation"
    node5 --> node6["Other HCPCS Validation"]:::HeadingStyle
    click node6 goToHeading "Other HCPCS Validation"
    node6 --> node7["Looking Up the Geographic Adjustment Factor"]:::HeadingStyle
    click node7 goToHeading "Looking Up the Geographic Adjustment Factor"
    node7 --> node8["Handling Missing Geographic Adjustment Factors"]:::HeadingStyle
    click node8 goToHeading "Handling Missing Geographic Adjustment Factors"
    node8 --> node9["Processing Each Service Line for Payment"]:::HeadingStyle
    click node9 goToHeading "Processing Each Service Line for Payment"
    node9 --> node10["Calculating the Line Payment Rate"]:::HeadingStyle
    click node10 goToHeading "Calculating the Line Payment Rate"
    node10 --> node11["Calculating Coinsurance and Reimbursement"]:::HeadingStyle
    click node11 goToHeading "Calculating Coinsurance and Reimbursement"
    node11 --> node12["Handling All-Preventive Lines"]:::HeadingStyle
    click node12 goToHeading "Handling All-Preventive Lines"
    node12 --> node13["Handling Mixed Preventive and Package Lines"]:::HeadingStyle
    click node13 goToHeading "Handling Mixed Preventive and Package Lines"
    node13 --> node14["Handling Mixed Preventive Calculations"]:::HeadingStyle
    click node14 goToHeading "Handling Mixed Preventive Calculations"
    node14 --> node15["Adjusting Coinsurance for Preventive Lines"]:::HeadingStyle
    click node15 goToHeading "Adjusting Coinsurance for Preventive Lines"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

## Dependencies

### Programs

- FQHCCAL (track-b/FQHCCAL-ENHANCED.cbl)
- FQHCADJ (track-b/subroutines/FQHCADJ.cbl)

### Copybooks

- COPYGAF (track-a/copybooks/COPYGAF.cpy)
- COPYBASE (track-a/copybooks/COPYBASE.cpy)
- COPYADD (track-a/copybooks/COPYADD.cpy)
- COPYGFTF (track-a/copybooks/COPYGFTF.cpy)
- COPYCALC (track-b/copybooks/COPYCALC.cpy)

# Workflow

# Main Entry and Initialization

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Setup of Calculation Factors and Output Structures"]
    
    node1 --> node2{"Is service start date numeric and >=
PPS start date?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:267:268"
    node2 -->|"Yes"| node3["Process claim and set return code to 01"]
    node2 -->|"No"| node3["Set return code to 02"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:269:280"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Setup of Calculation Factors and Output Structures"
node1:::HeadingStyle
```

This section determines whether a claim is eligible for processing based on the service start date. It sets the appropriate return code to indicate the result of this eligibility check.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                  | Implementation Details                                                                                                                               |
| ------- | --------------- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Service Start Date Eligibility   | If the service start date is numeric and is greater than or equal to the PPS start date (20141001), the claim is processed and the return code is set to 01. | The PPS start date constant is 20141001. The return code for eligible claims is 01. The return code is a two-digit number in the output structure.   |
| BR-002  | Decision Making | Service Start Date Ineligibility | If the service start date is not numeric or is less than the PPS start date (20141001), the claim is not processed and the return code is set to 02.         | The PPS start date constant is 20141001. The return code for ineligible claims is 02. The return code is a two-digit number in the output structure. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="260" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `0000-MAIN-CONTROL`, we kick things off by calling 1000-INITIALIZE-ALL. This sets up all the working storage and output variables so we don't get garbage from previous claims. Without this, the rest of the logic could behave unpredictably. The next step after this is to check the input date and decide if we process the claim or just set a return code and exit.

```cobol
       0000-MAIN-CONTROL.


             PERFORM 1000-INITIALIZE-ALL
                THRU 1000-INITIALIZE-ALL-EXIT.
```

---

</SwmSnippet>

## Setup of Calculation Factors and Output Structures

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Initialize claim and output variables"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:286:288"
    node1 --> node2["Set calculation factors: rural adj
(1.0000), urban adj (1.0000), threshold
(250.00)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:294:296"
    node2 --> node3["Set calculation version ('C2018.1') and
override flag ('N')"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:297:308"
    node3 --> node4["Initialize line-level and day summary
outputs"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:300:304"
    subgraph loop1["For each service line (LN-SUB from 1 to
450)"]
        node5["Initialize O-LINE-LEVEL-OUTPUT and
W-DAY-SUM-ENTRY for service line"]
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:302:303"
    end
    node4 --> loop1
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section establishes the baseline environment for claim calculations by setting all adjustment factors, thresholds, and output structures to their default values. It ensures that each calculation run begins with a consistent and predictable setup.

| Rule ID | Category       | Rule Name                           | Description                                                                                                                                                    | Implementation Details                                                                                                                                                                 |
| ------- | -------------- | ----------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | Default rural adjustment factor     | The rural adjustment factor for calculations is set to 1.0000 at the start of each calculation run.                                                            | The rural adjustment factor is a decimal number with four digits after the decimal point. The default value is 1.0000.                                                                 |
| BR-002  | Calculation    | Default urban adjustment factor     | The urban adjustment factor for calculations is set to 1.0000 at the start of each calculation run.                                                            | The urban adjustment factor is a decimal number with four digits after the decimal point. The default value is 1.0000.                                                                 |
| BR-003  | Calculation    | Default calculation threshold       | The calculation threshold is set to 250.00 at the start of each calculation run.                                                                               | The threshold is a decimal number with two digits after the decimal point. The default value is 250.00.                                                                                |
| BR-004  | Calculation    | Calculation override off by default | The calculation override flag is set to 'N' (off) at the start of each calculation run.                                                                        | The override flag is a single character, with 'N' indicating override is off and 'Y' indicating override is on. The default value is 'N'.                                              |
| BR-005  | Calculation    | Calculation version stamping        | The calculation version identifier is set to 'C2018.1' in both the output and internal hold variables at the start of each calculation run.                    | The calculation version is a string of 7 characters. The default value is 'C2018.1'.                                                                                                   |
| BR-006  | Writing Output | Service line output initialization  | For each service line from 1 to 450, the line-level output and day summary entry are initialized to their default states at the start of each calculation run. | There are up to 450 service lines. Each line-level output and day summary entry is reset to its default state, which includes zeroing numeric fields and blanking alphanumeric fields. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="283" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `1000-INITIALIZE-ALL`, we set the rural and urban adjustment factors and the threshold to their default values (1.0000 and 250.00). We also make sure the calculation override is off by default. This means the calculation logic starts with a known baseline every time.

```cobol
       1000-INITIALIZE-ALL.


             INITIALIZE HOLD-VARIABLES
                        O-CLAIM-LEVEL-OUTPUT.

             INITIALIZE W-RATE-DETAIL.
             MOVE ZERO TO WS-ERROR-COUNT.
             MOVE SPACES TO WS-ERROR-TYPE.
             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

             MOVE 1.0000 TO FQHC-CALC-RURAL-ADJ.
             MOVE 1.0000 TO FQHC-CALC-URBAN-ADJ.
             MOVE 00250.00 TO FQHC-CALC-THRESHOLD.
             SET FQHC-CALC-OVERRIDE-OFF TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="300" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the main variable setup, we loop through all possible service lines (up to 450) and initialize both the output and working summary arrays. We also stamp the calculation version into both the output and internal hold variables so we know exactly which logic version was used for this run.

```cobol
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

## Input Validation and Claim Routing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start"] --> node2{"Is service-from date numeric and >=
20141001?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:267:267"
    node2 -->|"Yes"| node3["Set return code 01 (Eligible), update
output and hold variables, and process
claim"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:267:268"
    node2 -->|"No"| node4["Set return code 02 (Ineligible)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:269:272"
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:276:277"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates the service-from date of a claim and determines whether the claim should be processed or rejected based on FQHC PPS eligibility criteria.

| Rule ID | Category        | Rule Name                 | Description                                                                                                           | Implementation Details                                                                                    |
| ------- | --------------- | ------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | FQHC PPS Eligibility Date | A claim is considered eligible for processing if the service-from date is numeric and is on or after October 1, 2014. | The eligibility threshold is October 1, 2014 (20141001). The service-from date must be an 8-digit number. |
| BR-002  | Decision Making | Eligible Claim Routing    | If a claim is eligible, set the claim-level return code to 01 and route the claim for further processing.             | Return code 01 indicates eligibility. The claim is routed for further processing.                         |
| BR-003  | Decision Making | Ineligible Claim Handling | If a claim is not eligible, set the claim-level return code to 02 and do not process the claim further.               | Return code 02 indicates ineligibility. No further processing is performed for the claim.                 |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="267" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `0000-MAIN-CONTROL`, after initialization, we check if the input service-from date is valid and meets the FQHC PPS start date. If it does, we set the return codes to 01 and call 2000-PROCESS-CLAIM to actually process the claim. If not, we set the return code to 02 and exit. This keeps invalid claims out of the main processing logic.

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

# Service Line Validation Loop

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each service line: Validate"]
        node1["Service Line Validation and Error Handling"]
        
    end
    loop1 --> node2["Loading and Initializing the Day Summary Table"]
    
    node2 --> node3["Searching or Adding to the Day Summary Table"]
    
    node3 --> node4["Apply geographic adjustment
(HC-GEO-ADJ-FACT)"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:322:323"
    node4 --> node5{"Is summary data available?
(W-DAY-SUM-MAX > 0)"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:326:326"
    node5 -->|"Yes"| subgraph loop2["For each service line: Process payment"]
        node6["Processing Each Service Line for Payment"]
        
    end
    loop2 --> node7["Finalize claim output"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1038:1041"
    node5 -->|"No"| node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Service Line Validation and Error Handling"
node1:::HeadingStyle
click node2 goToHeading "Loading and Initializing the Day Summary Table"
node2:::HeadingStyle
click node3 goToHeading "Searching or Adding to the Day Summary Table"
node3:::HeadingStyle
click node6 goToHeading "Processing Each Service Line for Payment"
node6:::HeadingStyle
```

This section manages the end-to-end processing of claim service lines, ensuring each is validated, adjusted, and processed according to business rules before finalizing the claim output.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                    | Implementation Details                                                                                                                                                   |
| ------- | --------------- | --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Per-line validation               | Each service line in the claim is validated individually before any further processing occurs.                                                 | The maximum number of service lines is 450. Validation is performed per line, not in aggregate.                                                                          |
| BR-002  | Calculation     | Geographic adjustment application | A geographic adjustment factor is applied to each service line as part of the processing workflow.                                             | The adjustment factor is a decimal value (up to 1.9999) sourced from the day summary table entry for the relevant service line date. The adjustment is applied per line. |
| BR-003  | Decision Making | Conditional payment processing    | Payment processing for service lines is performed only if summary data is available (i.e., the day summary table contains at least one entry). | The summary table can contain up to 450 entries. Payment processing is contingent on the presence of summary data.                                                       |
| BR-004  | Writing Output  | Claim output finalization         | After all service lines are processed, the claim output is finalized.                                                                          | The finalized claim output includes all processed service lines and any adjustments or payment calculations performed.                                                   |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="314" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2000-PROCESS-CLAIM`, we loop through each service line and call 3000-VALIDATE-LINE for each one. This is where all the per-line validation and processing happens, so each line gets checked and handled on its own.

```cobol
       2000-PROCESS-CLAIM.


             PERFORM 3000-VALIDATE-LINE
                THRU 3000-VALIDATE-LINE-EXIT
                  VARYING LN-SUB FROM 1 BY 1
                    UNTIL LN-SUB > I-SRVC-LINE-CNT.
```

---

</SwmSnippet>

## Service Line Validation and Error Handling

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start line validation"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:340:344"
    node1 --> node2{"Paid as GFTF?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:345:352"
    node2 -->|"Yes"| node3{"Service date before GFTF start?"}
    node2 -->|"No"| node4{"MA-CLAIM-REV and I-MA-PLAN-AMT > 0?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:347:351"
    node3 -->|"Yes"| node9["Set error code 02, exit"]
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:348:350"
    node3 -->|"No"| node5["IOCE Flag Checks and Line Classification"]
    
    node4 -->|"No"| node10["Set error code 17, exit"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:359:362"
    node4 -->|"Yes"| node5
    node5 --> node6{"Return code >= 10, not paid, or
telehealth?"}
    
    node6 -->|"Yes"| node11["Set error code, exit"]
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:373:374"
    node6 -->|"No"| node7["Mental Health HCPCS Validation"]
    
    node7 --> node8{"HCPCS valid?"}
    
    node8 -->|"No"| node12["Set error code 25, exit"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:381:383"
    node8 -->|"Yes"| node13["Other HCPCS Validation"]
    
    node13 --> node14{"Any rate is zero?"}
    
    node14 -->|"Yes"| node15["Set error code, exit"]
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:406:425,437:439"
    node14 -->|"No"| node16["Finalize line"]
    click node16 openCode "track-b/FQHCCAL-ENHANCED.cbl:442:451"

    %% Loops for payment rate lookup (business logic, not shown as extra nodes due to node limit)
    %% subgraph loop1["Find GFTF/BASE/ADD-ON rates"]
    %%   node13
    %% end
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "IOCE Flag Checks and Line Classification"
node5:::HeadingStyle
click node6 goToHeading "Early Exit for Ineligible Lines"
node6:::HeadingStyle
click node7 goToHeading "Mental Health HCPCS Validation"
node7:::HeadingStyle
click node8 goToHeading "Other HCPCS Validation"
node8:::HeadingStyle
click node13 goToHeading "Other HCPCS Validation"
node13:::HeadingStyle
click node14 goToHeading "Handling Missing Geographic Adjustment Factors"
node14:::HeadingStyle
```

This section governs the validation of individual service lines in a claim, determining their eligibility for payment or marking them with specific error codes if they fail business criteria. It ensures that only lines meeting all business requirements proceed, while all errors are consistently handled and recorded.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                        | Implementation Details                                                                                                   |
| ------- | --------------- | ----------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | GFTF Early Service Date       | If a service line is paid as GFTF and its service date is before January 1, 2016, the line is rejected with error code 02 and is not processed further.                            | Error code 02 is assigned. The service date threshold is January 1, 2016. The line is cleared and not processed further. |
| BR-002  | Data validation | MA Plan Amount Validation     | If a service line is a Medicare Advantage (MA) claim with a non-positive MA plan amount, the line is rejected with error code 17 and error type 'V', and is not processed further. | Error code 17 and error type 'V' are assigned. The MA plan amount must be positive for the line to be valid.             |
| BR-003  | Data validation | Default Error Type Assignment | If an error is detected and the error type is not already set, the error type is set to 'E' to ensure all errors are clearly marked.                                               | Error type 'E' is assigned if no other error type is set. This ensures all errors are consistently marked.               |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="340" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3000-VALIDATE-LINE`, we start by copying the input line to a working variable. If it's a GFTF claim with a too-early date, we set a return code and bail out. The rest of the function handles MA claim checks, IOCE flag checks, and more, with error handling at each step. Each failure point sets a specific code and skips further processing for that line.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="355" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the MA plan amount isn't positive for a Medicare Advantage claim, we set the error code and type, clear the working line, and jump to 6000-ERROR-HANDLER. This makes sure all error cases go through the same logic for marking errors.

```cobol
             IF MA-CLAIM-REV
                IF I-MA-PLAN-AMT > 0
                   SET MA-CLAIM TO TRUE
                ELSE
                   MOVE 17 TO O-LITEM-RETURN-CODE (LN-SUB)
                   MOVE 'V' TO WS-ERROR-TYPE
                   INITIALIZE HL-SERVICE-LINE
                   GO TO 6000-ERROR-HANDLER
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1047" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`6000-ERROR-HANDLER` checks if the error type is still blank and, if so, sets it to 'E'. This way, every error case gets a clear marker, even if nothing more specific was set earlier.

```cobol
       6000-ERROR-HANDLER.

             IF WS-ERROR-TYPE = SPACES
                MOVE 'E' TO WS-ERROR-TYPE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="367" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, after handling any immediate errors, we call 3100-CHECK-IOCE-FLAGS. This step checks a bunch of flags to see if the line should be processed further or marked with a specific return code.

```cobol
             PERFORM 3100-CHECK-IOCE-FLAGS
                THRU 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

### IOCE Flag Checks and Line Classification

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is service line non-covered?
(HL-LITEM-ACT-FLAG = '5')"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:459:461"
    node1 -->|"Yes"| node2["Set return code 15 (Non-covered)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:460:460"
    node1 -->|"No"| node3{"Is service line denied or rejected?
(HL-LITEM-DENY-REJ-FLAG ≠ '0')"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:464:466"
    node3 -->|"Yes"| node4["Set return code 14 (Denied/Rejected)"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:465:465"
    node3 -->|"No"| node5{"Is service line not paid or not
eligible for additional payment?
(HL-PYMT-IND not in ['
2','10','11','12','13','14'])"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:469:476"
    node5 -->|"Yes"| node6["Set return code 11 (Not paid/No
additional payment)"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:475:475"
    node5 -->|"No"| node7{"Is service line not part of a package
or not a package encounter/preventive?
(HL-PKG-FLAG not in ['0','5','6'])"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:479:483"
    node7 -->|"Yes"| node8["Set return code 13 (Not package)"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:482:482"
    node7 -->|"No"| node9{"Is service line not FQHC PPS service?
(HL-PYMT-METHOD-FLAG ≠ '5')"}
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:486:488"
    node9 -->|"Yes"| node10["Set return code 10 (Not FQHC PPS
service)"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:487:487"
    node9 -->|"No"| node11{"Is service line not a recognized line
type? (HL-COMP-ADJ-FLAG not in
['00','01','02','03'])"}
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:491:495"
    node11 -->|"Yes"| node12["Set return code 12 (Unrecognized line
type)"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:495:495"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the classification of each service line by evaluating a series of business rules based on line-level flags. The main product role is to assign a return code that reflects the eligibility and type of each service line for further processing or payment.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                                                                                                                                                | Implementation Details                                                                                                                    |
| ------- | --------------- | ------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Non-covered line classification                  | If a service line is marked as non-covered (coverage flag equals '5'), assign return code 15 to indicate the line is non-covered and stop further classification for this line.                                                                                            | Return code 15 is used to indicate a non-covered line. The return code is a two-digit number.                                             |
| BR-002  | Decision Making | Denied or rejected line classification           | If a service line is denied or rejected (denial/rejection flag not equal to '0'), assign return code 14 to indicate the line is denied or rejected and stop further classification for this line.                                                                          | Return code 14 is used to indicate a denied or rejected line. The return code is a two-digit number.                                      |
| BR-003  | Decision Making | Not paid or no additional payment classification | If a service line does not have a payment indicator matching any of the eligible values (' 2', '10', '11', '12', '13', '14'), assign return code 11 to indicate the line is not paid or not eligible for additional payment and stop further classification for this line. | Return code 11 is used to indicate a line that is not paid or not eligible for additional payment. The return code is a two-digit number. |
| BR-004  | Decision Making | Not package classification                       | If a service line is not part of a package, encounter, or preventive package (package flag not in '0', '5', '6'), assign return code 13 to indicate the line is not a package and stop further classification for this line.                                               | Return code 13 is used to indicate a line that is not a package. The return code is a two-digit number.                                   |
| BR-005  | Decision Making | Not FQHC PPS service classification              | If a service line is not flagged as FQHC PPS service (payment method flag not equal to '5'), assign return code 10 to indicate the line is not an FQHC PPS service and stop further classification for this line.                                                          | Return code 10 is used to indicate a line that is not an FQHC PPS service. The return code is a two-digit number.                         |
| BR-006  | Decision Making | Unrecognized line type classification            | If a service line does not match any recognized line type (component adjustment flag not in '00', '01', '02', '03'), assign return code 12 to indicate the line is an unrecognized type.                                                                                   | Return code 12 is used to indicate a line that is an unrecognized type. The return code is a two-digit number.                            |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="457" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3100-CHECK-IOCE-FLAGS`, we start by checking if the line is NON-COVERED. If so, we set the return code to 15 and exit this check early, since there's no point in further processing a non-covered line.

```cobol
       3100-CHECK-IOCE-FLAGS.

             IF NON-COVERED
                MOVE 15 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="464" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after NON-COVERED, we check if the line is denied or rejected (NOT-DENY-REJECT). If it fails, we set return code 14 and exit, so denied/rejected lines don't go through the rest of the checks.

```cobol
             IF NOT NOT-DENY-REJECT
                MOVE 14 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="469" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line doesn't match any of the main payment indicator flags (like TELEHEALTH or PAID-ENCOUNTER), we set return code 11 and exit. This filters out lines that aren't eligible for payment under any of the expected scenarios.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="479" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After payment checks, we look at package flags. If the line isn't a package, encounter, or preventive, we set return code 13 and exit. This step weeds out lines that don't fit any package type.

```cobol
             IF NOT ( NOT-PKG        OR
                      PKG-ENCOUNTER  OR
                      PKG-PREVENTIVE    )
                MOVE 13 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="486" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line isn't flagged as FQHC-PPS-SERVICE, we set return code 10 and exit. This is the last main eligibility check before we look at the specific line types.

```cobol
             IF NOT FQHC-PPS-SERVICE
                MOVE 10 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="491" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

At the end of `3100-CHECK-IOCE-FLAGS`, if the line doesn't match any allowed type (OTHER, MEDICAL, MENTAL, MOD59), we set return code 12. This is the final filter to make sure only supported line types get processed further.

```cobol
             IF NOT ( OTHER-LINE   OR
                      MEDICAL-LINE OR
                      MENTAL-LINE  OR
                      MOD59-LINE      )
                MOVE 12 TO O-LITEM-RETURN-CODE (LN-SUB).
```

---

</SwmSnippet>

### Early Exit for Ineligible Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Should line be excluded? (Return code
>= 10, Not paid, Telehealth)"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:370:374"
    node1 -->|"Yes"| node2["Initialize service line and exit
(excluded from further processing)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:373:374"
    node1 -->|"No"| node3["Validate HCPCS code"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:377:378"
    node3 --> node4["Continue processing line"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:378:378"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the early exclusion of ineligible service lines and the initiation of HCPCS code validation for eligible lines. It ensures that only lines meeting basic eligibility criteria are processed further.

| Rule ID | Category                        | Rule Name                           | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                |
| ------- | ------------------------------- | ----------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making                 | Early exclusion of ineligible lines | If a service line has a return code of 10 or higher, is marked as not paid, or is identified as telehealth, the line is excluded from further processing and its data is cleared. | A return code of 10 or higher, not paid indicator (payment indicator = '11'), or telehealth indicator (payment indicator = ' 2') triggers exclusion. The service line is cleared (all fields reset to initial state). |
| BR-002  | Invoking a Service or a Process | HCPCS code validation initiation    | If a service line is not excluded by the early exit criteria, its HCPCS code is validated before any further processing occurs.                                                   | The HCPCS code is validated by invoking the HCPCS validation routine. Only lines that pass the exclusion criteria reach this step.                                                                                    |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="370" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, after the IOCE flag checks, if the line is marked with a high return code, is NOT-PAID, or is TELEHEALTH, we clear the working line and exit. No point in doing more work on lines that are already filtered out.

```cobol
             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10 OR
                NOT-PAID OR
                TELEHEALTH
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="377" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For lines that make it this far in `3000-VALIDATE-LINE`, we call 3600-VALIDATE-HCPCS to check if the HCPCS code is valid. This is where we catch any code issues before moving on to payment calculations.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="665" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3600-VALIDATE-HCPCS` starts by assuming the code is invalid. If the code doesn't start with 'G04', we bail out immediately. Only 'G04' codes get further validation here.

```cobol
       3600-VALIDATE-HCPCS.

             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

             IF HL-HCPCS (1:3) NOT = 'G04'
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="377" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After `3600-VALIDATE-HCPCS` in `3000-VALIDATE-LINE`, we move on to 3610-VALIDATE-MEDICAL-HCPCS. This is where we check if the code matches medical visit rules. If not, we'll check mental and other types next.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Medical HCPCS Code Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a New Medical Visit (HCPCS =
G0466)?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:675:679"
    node1 -->|"Yes"| node2{"Are covered units >= 1?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:676:677"
    node2 -->|"Yes"| node3["Medical visit is valid"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:677:677"
    node2 -->|"No"| node4["End validation"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:679:679"
    node1 -->|"No"| node5{"Is this an Established Medical Visit
(HCPCS = G0467)?"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:681:685"
    node5 -->|"Yes"| node6{"Are covered charges > 0?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:682:683"
    node6 -->|"Yes"| node3
    node6 -->|"No"| node4
    node5 -->|"No"| node7{"Is this an IPPE/AWV Medical Visit
(HCPCS = G0468)?"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:687:693"
    node7 -->|"Yes"| node8{"Modifier 1 or 2 = '33' or Revenue Code
= '0770'?"}
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:688:691"
    node8 -->|"Yes"| node3
    node8 -->|"No"| node4
    node7 -->|"No"| node4
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a medical visit, identified by its HCPCS code and related data, meets the criteria to be considered valid for processing. The validation is based on explicit business rules for each visit type.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                                                  | Implementation Details                                                                                                          |
| ------- | --------------- | ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | New Medical Visit Validity         | A medical visit is considered valid if the HCPCS code is 'G0466' (New Medical Visit) and the number of covered units is greater than or equal to 1.          | HCPCS code must be exactly 'G0466'. Covered units must be a number greater than or equal to 1.                                  |
| BR-002  | Data validation | Established Medical Visit Validity | A medical visit is considered valid if the HCPCS code is 'G0467' (Established Medical Visit) and the covered charges are greater than 0.                     | HCPCS code must be exactly 'G0467'. Covered charges must be a number greater than 0.                                            |
| BR-003  | Data validation | IPPE/AWV Medical Visit Validity    | A medical visit is considered valid if the HCPCS code is 'G0468' (IPPE/AWV Medical Visit) and either modifier 1 or 2 is '33', or the revenue code is '0770'. | HCPCS code must be exactly 'G0468'. Modifier 1 and modifier 2 must be strings of length 2. Revenue code must be exactly '0770'. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="673" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3610-VALIDATE-MEDICAL-HCPCS`, we check if the code is for a new, established, or IPPE/AWV medical visit. Each has its own rule—like units, charges, or modifiers. If any rule matches, we mark the code as valid and exit.

```cobol
       3610-VALIDATE-MEDICAL-HCPCS.

             IF MEDICAL-NEW
                IF HL-COV-UNITS >= 1
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="681" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the code isn't a new visit, we check if it's an established visit (G0467) with charges > 0. If so, we mark it valid and exit. Otherwise, we keep checking the next category.

```cobol
             IF MEDICAL-ESTAB
                IF HL-COV-CHARGES > 0
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="687" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if the code is for IPPE/AWV (G0468) and matches the modifier or revenue code rules, we mark it valid and exit. If none of the checks pass, the code stays invalid.

```cobol
             IF MEDICAL-IPPE-AWV
                IF HL-MODIFIER-1 = '33' OR
                   HL-MODIFIER-2 = '33' OR
                   HL-REVENUE-CODE = '0770'
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Mental Health HCPCS Validation

This section validates whether a service line's HCPCS code qualifies as a mental health visit according to business rules. It ensures that only recognized mental health HCPCS codes are accepted for further processing.

| Rule ID | Category        | Rule Name                            | Description                                                                                                      | Implementation Details                                                                                      |
| ------- | --------------- | ------------------------------------ | ---------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Mental health visit code recognition | A service line is considered a mental health visit if its HCPCS code is either 'G0469' or 'G0470'.               | The valid mental health HCPCS codes are 'G0469' and 'G0470'. The code is a 5-character alphanumeric string. |
| BR-002  | Data validation | Invalid mental health visit code     | If a service line's HCPCS code does not match 'G0469' or 'G0470', it is not recognized as a mental health visit. | Any HCPCS code other than 'G0469' or 'G0470' is not considered a valid mental health visit code.            |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="377" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After `3610-VALIDATE-MEDICAL-HCPCS` in `3000-VALIDATE-LINE`, we move on to 3620-VALIDATE-MENTAL-HCPCS. This is where we check if the code matches mental health visit rules.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Mental Health Code Checks

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a new mental health visit?
(HCPCS = 'G0469')"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:698:703"
    node1 -->|"Yes"| node2{"Are units >= 1 and service indicator
valid? (Units >= 1, Indicator != '00')"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:699:701"
    node2 -->|"Yes"| node3["Accept HCPCS for processing"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:701:701"
    node2 -->|"No"| node4["Reject HCPCS"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:703:703"
    node1 -->|"No"| node5{"Is this an established mental health
visit? (HCPCS = 'G0470')"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:705:710"
    node5 -->|"Yes"| node6{"Are charges > 0 and service date >=
20141001?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:706:708"
    node6 -->|"Yes"| node3
    node6 -->|"No"| node4
    node5 -->|"No"| node4
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a mental health HCPCS code is valid for processing based on visit type and associated criteria.

| Rule ID | Category        | Rule Name                                  | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                |
| ------- | --------------- | ------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | New mental health visit acceptance         | A new mental health visit (HCPCS code 'G0469') is accepted for processing if the number of covered units is at least 1 and the service indicator is not '00'.                     | The HCPCS code must be exactly 'G0469' (5-character string). The number of covered units is a numeric value. The service indicator is a 2-character string and must not be '00'.                                      |
| BR-002  | Data validation | Established mental health visit acceptance | An established mental health visit (HCPCS code 'G0470') is accepted for processing if the covered charges are greater than 0 and the service date is on or after October 1, 2014. | The HCPCS code must be exactly 'G0470' (5-character string). The covered charges is a numeric value and must be greater than 0. The service date is a numeric value in YYYYMMDD format and must be at least 20141001. |
| BR-003  | Data validation | Mental health visit rejection              | If the criteria for new or established mental health visits are not met, the HCPCS code is rejected for processing.                                                               | The rejection applies to any mental health HCPCS code that does not meet the acceptance criteria for new or established visits as described above.                                                                    |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="696" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3620-VALIDATE-MENTAL-HCPCS`, for new mental health visits (G0469), we need at least one covered unit and a non-'00' service indicator. If both are good, we mark the code as valid and exit.

```cobol
       3620-VALIDATE-MENTAL-HCPCS.

             IF MENTAL-HEALTH-NEW
                IF HL-COV-UNITS >= 1 AND
                   HL-SRVC-IND NOT = '00'
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="705" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For established mental health visits (G0470), we need charges > 0 and the service date to be on or after the PPS start date. If both are good, we mark the code as valid and exit. Otherwise, it's not valid.

```cobol
             IF MENTAL-HEALTH-ESTAB
                IF HL-COV-CHARGES > 0 AND
                   HL-LINE-SRVC-DATE >= W-FQHC-PPS-START-DATE
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Other HCPCS Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Validate procedure code"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:377:379"
    node1 --> node2{"Is procedure code valid?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:380:383"
    node2 -->|"No"| node3["Mark line as invalid (code 25), stop
processing"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:381:383"
    node2 -->|"Yes"| node4{"Is this a GFTF claim?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:386:402"
    node4 -->|"Yes"| loop1
    node4 -->|"No"| loop2
    
    subgraph loop1["For each rate in GFTF table (max 3)"]
      loop1start["Start GFTF rate search"]
      loop1start --> node5["Find GFTF payment rate for service date"]
      click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:388:392"
      node5 --> loop1end["End GFTF rate search"]
    end
    
    subgraph loop2["For each rate in base table (max 4)"]
      loop2start["Start base rate search"]
      loop2start --> node6["Find base payment rate for service date"]
      click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:397:401"
      node6 --> loop2end["End base rate search"]
    end
    
    loop1end --> node7{"Is payment rate found?"}
    loop2end --> node7
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:405:408"
    node7 -->|"No"| node8["Mark line as invalid (code 18), stop
processing"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:406:408"
    node7 -->|"Yes"| loop3
    
    subgraph loop3["For each add-on rate (max 1)"]
      loop3start["Start add-on rate search"]
      loop3start --> node9["Find add-on payment rate for service
date"]
      click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:415:419"
      node9 --> loop3end["End add-on rate search"]
    end
    
    loop3end --> node10{"Is add-on rate found?"}
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:422:425"
    node10 -->|"No"| node11["Mark line as invalid (code 20), stop
processing"]
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:423:425"
    node10 -->|"Yes"| node12{"Is this a GFTF claim?"}
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:428:434"
    node12 -->|"Yes"| node13["Set adjustment factor to 1"]
    click node13 openCode "track-b/FQHCCAL-ENHANCED.cbl:429"
    node12 -->|"No"| node14["Find adjustment factor (GAF)"]
    click node14 openCode "track-b/FQHCCAL-ENHANCED.cbl:431:433"
    node13 --> node15["Line is valid, continue processing"]
    node14 --> node15
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:434"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and payment rate assignment for service lines with other (non-medical, non-mental health) HCPCS codes. It ensures only lines with valid codes and rates proceed, and assigns error codes for lines that fail validation.

| Rule ID | Category        | Rule Name                                  | Description                                                                                                                                                                                                                                         | Implementation Details                                                                                                                                   |
| ------- | --------------- | ------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Invalid procedure code rejection           | If the procedure code is invalid, the line is marked as invalid with return code 25, the line data is cleared, and no further processing occurs for this line.                                                                                      | Return code 25 is used to indicate an invalid procedure code. The line data is cleared before exiting. No further processing is performed for this line. |
| BR-002  | Data validation | Missing payment rate rejection             | If no payment rate is found for the service date, the line is marked as invalid with return code 18, the line data is cleared, and no further processing occurs for this line.                                                                      | Return code 18 is used to indicate a missing payment rate. The line data is cleared before exiting. No further processing is performed for this line.    |
| BR-003  | Data validation | Missing add-on rate rejection              | If no add-on payment rate is found for the service date, the line is marked as invalid with return code 20, the line data is cleared, and no further processing occurs for this line.                                                               | Return code 20 is used to indicate a missing add-on rate. The line data is cleared before exiting. No further processing is performed for this line.     |
| BR-004  | Decision Making | Payment rate selection by claim type       | For GFTF claims, the payment rate is selected from the GFTF rate table for the service date, searching up to 3 entries. For non-GFTF claims, the payment rate is selected from the base rate table for the service date, searching up to 4 entries. | GFTF claims use up to 3 entries (GFTF-MAX = 3); base claims use up to 4 entries (BASE-MAX = 4). The rate is selected based on the service date.          |
| BR-005  | Decision Making | Add-on rate assignment by claim type       | For GFTF claims, the add-on payment rate is set to 1. For non-GFTF claims, the add-on payment rate is selected from the add-on rate table for the service date, searching up to 1 entry.                                                            | GFTF claims use a fixed add-on rate of 1. Non-GFTF claims search up to 1 entry (ADD-MAX = 1) in the add-on rate table for the service date.              |
| BR-006  | Decision Making | Adjustment factor assignment by claim type | For GFTF claims, the adjustment factor (GAF) is set to 1. For non-GFTF claims, the adjustment factor is looked up using the service date.                                                                                                           | GFTF claims use a fixed adjustment factor of 1. Non-GFTF claims perform a lookup for the adjustment factor based on the service date.                    |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="377" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After `3620-VALIDATE-MENTAL-HCPCS` in `3000-VALIDATE-LINE`, we call 3630-VALIDATE-OTHER-HCPCS. This is where we'd handle any codes that aren't medical or mental health, but right now it's just a stub.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="713" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3630-VALIDATE-OTHER-HCPCS` is just a CONTINUE. No logic here yet—it's just a stub for possible future use.

```cobol
       3630-VALIDATE-OTHER-HCPCS.

             CONTINUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="380" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After `3630-VALIDATE-OTHER-HCPCS` in `3000-VALIDATE-LINE`, if the code is still invalid, we set return code 25, clear the line, and exit. No further processing for invalid codes.

```cobol
             IF WS-HCPCS-IS-INVALID
                MOVE 25 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="386" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line is a GFTF claim, we loop through the GFTF payment rate table to find the right rate for the service date. Otherwise, we do the same with the BASE table. This makes sure we always pick the correct rate for the date in question.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="509" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3220-GET-GFTF-PMT-RATE` just grabs the payment rate from the GFTF table using GFTF-INDX and puts it into HL-DS-BASE-PMT-RATE. This is how the code pulls the right base rate for the current service line when processing GFTF claims.

```cobol
       3220-GET-GFTF-PMT-RATE.

             MOVE GFTF-PMT-RATE (GFTF-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="501" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3200-GET-BASE-PMT-RATE` just pulls the base payment rate from the BASE table using BASE-INDX and puts it into HL-DS-BASE-PMT-RATE. It's a straight copy—no extra logic—so we get the right rate for the current line.

```cobol
       3200-GET-BASE-PMT-RATE.

             MOVE BASE-PMT-RATE (BASE-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="405" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if HL-DS-BASE-PMT-RATE is zero, we set a return code, clear the line, and exit early. This stops lines with no valid rate from going any further.

```cobol
             IF HL-DS-BASE-PMT-RATE = 0
                MOVE 18 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="411" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we either set the add-on rate to 1 for GFTF claims or loop (just once, since ADD-MAX is 1) to call 3300-GET-ADD-ON-PMT-RATE for non-GFTF claims. This step makes sure we grab the right add-on rate for the line.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="517" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3300-GET-ADD-ON-PMT-RATE` just copies the add-on rate from the ADD-ON table (using ADD-INDX) into HL-DS-ADD-ON-PMT-RATE. This is how the code pulls in any extra adjustment for the line.

```cobol
       3300-GET-ADD-ON-PMT-RATE.

             MOVE ADD-ON-PMT-RATE (ADD-INDX) TO HL-DS-ADD-ON-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="422" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if HL-DS-ADD-ON-PMT-RATE is zero, we set a return code, clear the line, and exit. This stops lines with no add-on rate from going any further.

```cobol
             IF HL-DS-ADD-ON-PMT-RATE = 0
                MOVE 20 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="428" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we either set the GAF to 1 for GFTF claims or call 3400-GET-GAF to look up the right adjustment for other claims. If no GAF is found, we bail out with an error.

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

### Looking Up the Geographic Adjustment Factor

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start GAF rate search"] --> loop1
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:525:527"
    subgraph loop1["For each GAF entry (up to 404)"]
        node2{"Does carrier locality match input?"}
        click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:533:534"
        node2 -->|"Yes"| node3{"Is effective date <= service date?"}
        click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:549:549"
        node3 -->|"Yes"| node4["Select GAF rate"]
        click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:549:550"
        node3 -->|"No"| node5["Skip entry"]
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:540:541"
        node2 -->|"No"| node5
        node5 --> node6{"More GAF entries?"}
        click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:541:541"
        node6 -->|"Yes"| node2
        node6 -->|"No"| node7["Exit"]
        click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:531:531"
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the correct GAF rate to apply to a service line by matching the input locality and selecting the rate effective as of the service date.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                                           | Implementation Details                                                                                                         |
| ------- | --------------- | ---------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | Locality match for GAF selection   | For each service line, the GAF rate is selected by matching the input carrier locality to the carrier locality in the GAF table.                      | The carrier locality is a 7-character alphanumeric string. The GAF table contains up to 404 entries.                           |
| BR-002  | Decision Making | Effective date eligibility         | When multiple GAF entries exist for the same locality, the GAF rate is selected only if its effective date is less than or equal to the service date. | The effective date and service date are both 8-digit numbers in YYYYMMDD format.                                               |
| BR-003  | Decision Making | Latest eligible GAF rate selection | The GAF rate selected for a service line is the one associated with the latest effective date that is still less than or equal to the service date.   | If multiple eligible rates exist, the one with the highest effective date (closest to but not after the service date) is used. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="525" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3400-GET-GAF`, we search the GAF table for entries matching the input locality. Once we find a match, we loop through all entries with that locality to handle cases where there are multiple rates with different effective dates.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="536" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finding the right locality, we loop through all its entries and call 3410-GET-EFFECTIVE-GAF for each. This lets us pick the GAF rate that's actually effective for the service date.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="547" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3410-GET-EFFECTIVE-GAF` checks if the GAF entry's effective date is before or on the service date. If it is, it moves that rate into HL-DS-GAF, so we use the right adjustment for the line.

```cobol
       3410-GET-EFFECTIVE-GAF.

             IF GAF-EFFDATE (GAF-INDX2) <= HL-LINE-SRVC-DATE
                MOVE GAF-RATE (GAF-INDX2) TO HL-DS-GAF.
```

---

</SwmSnippet>

### Handling Missing Geographic Adjustment Factors

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is adjustment factor (HL-DS-GAF) zero?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:436:436"
    node1 -->|"Yes (0)"| node2["Mark line as invalid (set return code
19), clear service line, exit"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:437:439"
    node1 -->|"No (non-zero)"| node3["Prepare line for calculation"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:442:444"
    node3 --> node4["Load summary data for service line"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:447:448"
    node4 --> node5["Clear service line"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:451:451"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how service lines are processed based on the presence of a valid geographic adjustment factor. It ensures that only lines with a non-zero adjustment factor proceed to calculation and aggregation.

| Rule ID | Category                        | Rule Name                             | Description                                                                                                                                                                                                                | Implementation Details                                                                                                                                                                                                                                      |
| ------- | ------------------------------- | ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation                 | Invalid adjustment factor exclusion   | If the geographic adjustment factor for a service line is zero, the line is marked as invalid, assigned a return code of 19, and all service line data is cleared. The process then exits for this line.                   | Return code is set to 19. The service line data is cleared (all fields reset to their initial state). No further processing occurs for this line. Output format: return code is a number (2 digits), service line fields are reset to their default values. |
| BR-002  | Decision Making                 | Prepare valid line for calculation    | If the geographic adjustment factor for a service line is non-zero, the line is prepared for calculation by moving the service date, base payment rate, and adjustment factor into working storage for further processing. | The service date, base payment rate, and adjustment factor are moved to working storage fields for calculation. Output format: service date (8 digits), base payment rate (7 digits with 2 decimals), adjustment factor (5 digits with 4 decimals).         |
| BR-003  | Invoking a Service or a Process | Load summary and clear processed line | For service lines with a non-zero adjustment factor, summary data is loaded for the line and the service line data is cleared after processing.                                                                            | Summary data is loaded for the service line. After loading, the service line data is cleared (all fields reset to their initial state).                                                                                                                     |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="436" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if HL-DS-GAF is zero, we set a return code, clear the line, and exit. This stops lines with no GAF from going any further.

```cobol
             IF HL-DS-GAF = 0
                MOVE 19 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="442" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the validation and rate lookups in 3000-VALIDATE-LINE, we move the calculated values into working storage and call 3500-LOAD-DAY-SUMMARY-TBL. This sets up the daily summary for later aggregation.

```cobol
             MOVE HL-LINE-SRVC-DATE TO W-RATE-EFF-DATE.
             MOVE HL-DS-BASE-PMT-RATE TO W-RATE-AMOUNT.
             MOVE HL-DS-GAF TO W-RATE-ADJ-FACTOR.


             PERFORM 3500-LOAD-DAY-SUMMARY-TBL
                THRU 3500-LOAD-DAY-SUMMARY-TBL-EXIT.


             INITIALIZE HL-SERVICE-LINE.
```

---

</SwmSnippet>

## Loading and Initializing the Day Summary Table

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Search for existing daily summary data"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:558:559"
    node1 --> node2["Reset HL-DAY-SUMMARY for today's
calculations"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:561:561"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that the daily summary table is prepared for the current day's calculations by searching for the relevant entry and initializing it. It is foundational for later business processing.

| Rule ID | Category       | Rule Name                      | Description                                                                                                                          | Implementation Details                                                                                                                                            |
| ------- | -------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Technical Step | Prepare daily summary entry    | The system prepares the daily summary entry for the current day by searching for an existing entry or preparing a new one as needed. | No specific constants or output formats are defined in this section. The action is preparatory and ensures the correct entry is available for further processing. |
| BR-002  | Technical Step | Initialize daily summary entry | The system resets the daily summary entry to a known initial state before any calculations for the day are performed.                | No specific constants or output formats are defined in this section. The initialization ensures all fields in the summary entry are set to their default values.  |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="556" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3500-LOAD-DAY-SUMMARY-TBL` calls a search on the day summary table to find or prep the right entry, then initializes HL-DAY-SUMMARY so it's ready for updates or new data.

```cobol
       3500-LOAD-DAY-SUMMARY-TBL.

             PERFORM 3510-SEARCH-DAY-SUM-TBL
                THRU 3510-SEARCH-DAY-SUM-TBL-EXIT.

             INITIALIZE HL-DAY-SUMMARY.
```

---

</SwmSnippet>

## Searching or Adding to the Day Summary Table

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each day summary entry"]
        node1["Search for service date in day summary
table"]
        click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:567:574"
        node1 --> node4{"Does entry match service date?"}
        
        node4 -->|"Yes"| node3["Updating Flags and Charge Totals for the Day"]
        
        node4 -->|"No"| node2["Adding and Staging a New Day Summary Entry"]
        
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node2 goToHeading "Adding and Staging a New Day Summary Entry"
node2:::HeadingStyle
click node3 goToHeading "Updating Flags and Charge Totals for the Day"
node3:::HeadingStyle
click node4 goToHeading "Updating an Existing Day Summary Entry"
node4:::HeadingStyle
```

This section governs the logic for searching the day summary table for a specific service date and adding a new entry if one does not exist. It ensures that each service date is represented in the summary table before any further updates are made to that day's summary.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                      | Implementation Details                                                                                                                                                                                                                                         |
| ------- | --------------- | ------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Ensure Day Summary Entry Exists | When processing a service date, the system checks if an entry for that date exists in the day summary table. If no entry is found, a new entry is created for that service date. | The day summary table can contain up to 450 entries. Each entry includes fields for date, payment rates, charge totals, and various flags. The service date is an 8-digit number. The new entry is created only if no existing entry matches the service date. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="567" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3510-SEARCH-DAY-SUM-TBL`, we look for an entry matching the service date. If we don't find one, we call 3520-ADD-ENTRY to add a new summary for that date.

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

### Adding and Staging a New Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Add new daily summary entry"] --> node2["Increment entry count and initialize"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:584:586"
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:586:589"
    node2 --> node3{"Is current index > 1 AND service line
date < previous entry's date?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:591:595"
    subgraph loop1["Stage entries until correct position
found"]
        node3 -->|"Yes"| node4["Move previous entry data to current
entry"]
        click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:617:620"
        node4 --> node5["Decrement index"]
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:621:621"
        node5 --> node3
    end
    node3 -->|"No"| node6["Move service line date to new entry"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:597:597"
    node6 --> node7["Update flags and charges"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:599:600"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the addition of a new daily summary entry, ensuring the table remains sorted by service line date and that summary data for the new entry is updated accordingly.

| Rule ID | Category       | Rule Name                                 | Description                                                                                                                                      | Implementation Details                                                                                                     |
| ------- | -------------- | ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | Maintain date order in summary table      | The daily summary table is kept sorted in ascending order by service line date when a new entry is added.                                        | Entries are sorted by an 8-digit date field. The table supports up to 450 entries.                                         |
| BR-002  | Writing Output | Create daily summary entry                | A new daily summary entry is created for each new service line date and added to the summary table.                                              | The summary table can contain up to 450 entries. Each entry includes an 8-digit date and various numeric and flag fields.  |
| BR-003  | Writing Output | Update summary entry with date and totals | After a new entry is staged, the service line date is assigned to the new summary entry and summary flags and charges are updated for that date. | The date is an 8-digit number. Flags and charges are updated according to the business logic in the called update routine. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="584" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3520-ADD-ENTRY`, we bump up the max entry count, set up the new entry, and then call 3540-STAGE-ENTRY to shift things around so the new date lands in the right order.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="617" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3540-STAGE-ENTRY` just moves the previous entry down one slot and decrements the index. This keeps the table sorted by date as we add new entries.

```cobol
       3540-STAGE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX - 1) TO
                  W-DAY-SUM-ENTRY (W-DS-INDX).
             SET  W-DS-INDX DOWN BY 1.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="597" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After staging the new entry in 3520-ADD-ENTRY, we move the service date into place and call 3550-UPDATE-FLAGS-CHARGES to update totals and flags for that day.

```cobol
             MOVE HL-LINE-SRVC-DATE TO HL-DS-DATE.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

### Updating Flags and Charge Totals for the Day

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Update flags and charges for
claim day"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:627:628"
    node1 --> node2{"Line type?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:629:643"
    node2 -->|"Medical"| node3["Add covered charges to medical total"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:629:633"
    node3 --> node4{"Is line paid?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:633:634"
    node4 -->|"Yes"| node5["Set medical paid line present"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:633:634"
    node4 -->|"No"| node6["Continue to update day summary entry"]
    node2 -->|"Mental"| node7["Add covered charges to mental total"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:636:640"
    node7 --> node8{"Is line paid?"}
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:640:641"
    node8 -->|"Yes"| node9["Set mental paid line present"]
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:640:641"
    node8 -->|"No"| node6
    node2 -->|"MOD59"| node10["Add covered charges to MOD59 total"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:643:647"
    node10 --> node11{"Is line paid?"}
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:647:648"
    node11 -->|"Yes"| node12["Set MOD59 paid line present"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:647:648"
    node11 -->|"No"| node6
    node2 -->|"Other"| node13{"No additional payment?"}
    click node13 openCode "track-b/FQHCCAL-ENHANCED.cbl:650:653"
    node13 -->|"Yes"| node14{"Package type?"}
    click node14 openCode "track-b/FQHCCAL-ENHANCED.cbl:650:653"
    node14 -->|"Encounter"| node15["Set other package line present"]
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:650:651"
    node14 -->|"Preventive"| node16["Set preventive line present and add
covered charges to preventive total"]
    click node16 openCode "track-b/FQHCCAL-ENHANCED.cbl:653:657"
    node13 -->|"No"| node6
    node6 --> node17["Update day summary entry"]
    click node17 openCode "track-b/FQHCCAL-ENHANCED.cbl:659:659"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section updates daily summary totals and flags for each claim day based on the characteristics of each processed claim line. It ensures that all relevant charge totals and presence indicators are accurately reflected for later payment processing.

| Rule ID | Category        | Rule Name                             | Description                                                                                                                                        | Implementation Details                                                                                                                                                                                                                          |
| ------- | --------------- | ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Medical charge accumulation           | Add covered charges to the medical total for the day when the claim line is identified as medical.                                                 | Covered charges are added to the medical total. The medical total is a number with up to 9 digits and 2 decimal places.                                                                                                                         |
| BR-002  | Calculation     | Mental charge accumulation            | Add covered charges to the mental total for the day when the claim line is identified as mental.                                                   | Covered charges are added to the mental total. The mental total is a number with up to 9 digits and 2 decimal places.                                                                                                                           |
| BR-003  | Calculation     | MOD59 charge accumulation             | Add covered charges to the MOD59 total for the day when the claim line is identified as MOD59.                                                     | Covered charges are added to the MOD59 total. The MOD59 total is a number with up to 9 digits and 2 decimal places.                                                                                                                             |
| BR-004  | Calculation     | Preventive line accumulation and flag | Set the preventive line flag and add covered charges to the preventive total when a package preventive line with no additional payment is present. | The preventive line flag is set to 'Y' in the daily summary entry. Covered charges are added to the preventive total, which is a number with up to 9 digits and 2 decimal places.                                                               |
| BR-005  | Decision Making | Medical paid line flag                | Set the medical paid line flag when a paid medical line is present.                                                                                | The medical paid line flag is set to 'Y' in the daily summary entry.                                                                                                                                                                            |
| BR-006  | Decision Making | Mental paid line flag                 | Set the mental paid line flag when a paid mental line is present.                                                                                  | The mental paid line flag is set to 'Y' in the daily summary entry.                                                                                                                                                                             |
| BR-007  | Decision Making | MOD59 paid line flag                  | Set the MOD59 paid line flag when a paid MOD59 line is present.                                                                                    | The MOD59 paid line flag is set to 'Y' in the daily summary entry.                                                                                                                                                                              |
| BR-008  | Decision Making | Other package line flag               | Set the other package line flag when a package encounter line with no additional payment is present.                                               | The other package line flag is set to 'Y' in the daily summary entry.                                                                                                                                                                           |
| BR-009  | Writing Output  | Daily summary entry update            | Update the daily summary entry for the claim day with the accumulated totals and flags.                                                            | The daily summary entry contains totals for medical, mental, MOD59, and preventive charges (each up to 9 digits and 2 decimal places), and flags for paid lines and package lines (each flag is a single character, typically 'Y' for present). |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="627" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3550-UPDATE-FLAGS-CHARGES`, we add up charges for each line type and set flags if a paid line is present. This keeps the daily summary up to date for later payment logic.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="636" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After handling medical lines, we do the same for mental lines—add up charges and set the paid flag if needed. This keeps mental health data separate for later steps.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="643" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next up, we handle MOD59 lines—add their charges and set the paid flag if it's a paid line. This keeps MOD59 data isolated for any special handling.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="650" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we flag if there's a package encounter line with no extra payment. This helps track special cases for package lines.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-ENCOUNTER
                SET OTHER-PKG-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="653" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the updates, we move the HL-DAY-SUMMARY back into the summary table at the right index. This locks in the totals and flags for that day.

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

### Updating an Existing Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Does summary entry date match service
line date?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:576:576"
    node1 -->|"Yes"| node2["Update summary entry and recalculate
charges"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:577:611"
    node1 -->|"No"| node3["No update needed"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:576:576"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section updates an existing day summary entry when a service line's date matches an entry in the summary table, ensuring that totals and flags are recalculated to reflect the new line's data.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                               | Implementation Details                                                                                                                                                                 |
| ------- | --------------- | ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Recalculate Charges and Flags | When updating a day summary entry, the totals for medical, mental, mod59, and preventive charges, as well as the associated paid line flags, are recalculated to include the current service line's data. | Totals include medical, mental, mod59, and preventive charges (each up to 11 digits with 2 decimals). Flags are single-character values indicating paid line status for each category. |
| BR-002  | Decision Making | Update on Date Match          | When a service line's date matches an existing day summary entry's date, the summary entry is updated to include the current line's data.                                                                 | Date is an 8-digit number (YYYYMMDD). The update applies only when the dates match exactly.                                                                                            |
| BR-003  | Decision Making | No Update on Date Mismatch    | If a service line's date does not match any existing day summary entry, no update is performed on the summary table in this section.                                                                      | No changes are made to the summary table when dates do not match.                                                                                                                      |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="576" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3510-SEARCH-DAY-SUM-TBL, if we find an entry for the date, we call 3530-UPDATE-ENTRY to update it with the current line's data instead of adding a new one.

```cobol
                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   PERFORM 3530-UPDATE-ENTRY
                      THRU 3530-UPDATE-ENTRY-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="606" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3530-UPDATE-ENTRY`, we copy the day's summary into HL-DAY-SUMMARY, then call 3550-UPDATE-FLAGS-CHARGES to update totals and flags with the current line's info.

```cobol
       3530-UPDATE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO HL-DAY-SUMMARY.

             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

## Finalizing Claim-Level Aggregation and Line Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Set geographic adjustment factor for
claim (HC-GEO-ADJ-FACT)"] --> node2{"Are there days in summary
(W-DAY-SUM-MAX > 0)?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:322:323"
    node2 -->|"Yes"| loop1
    node2 -->|"No"| node4["Finalize claim pricing"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:326:326"
    subgraph loop1["For each service line in claim (1 to
I-SRVC-LINE-CNT)"]
        node3["Process service line for payment and
adjustments"]
        click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:327:330"
    end
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:333:334"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes claim-level aggregation by setting the geographic adjustment factor, processing each service line for payment and adjustments, and wrapping up claim pricing.

| Rule ID | Category                        | Rule Name                       | Description                                                                                                                                                             | Implementation Details                                                                                                                                                                              |
| ------- | ------------------------------- | ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation                     | Claim geo adjustment assignment | Assign the claim-level geographic adjustment factor based on the summary day index. The adjustment factor is set to the value corresponding to the maximum summary day. | The adjustment factor is a number with 1 digit before and 4 digits after the decimal (e.g., 9.9999). The value is sourced from the adjustment factor array at the index of the maximum summary day. |
| BR-002  | Decision Making                 | Service line payment processing | Process each service line for payment and adjustments when there are summary days present in the claim.                                                                 | The number of service lines processed is determined by the claim input field for service line count. Each line is processed individually.                                                           |
| BR-003  | Invoking a Service or a Process | Claim pricing finalization      | Finalize claim pricing after processing service lines and setting the adjustment factor.                                                                                | The claim pricing finalization step wraps up the aggregation and outputs the final claim-level pricing values.                                                                                      |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="322" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finishing 3000-VALIDATE-LINE in 2000-PROCESS-CLAIM, we set the claim-level geo adjustment, then loop over all service lines to process payments and totals. After that, we call the end routine to wrap up the claim.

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

## Processing Each Service Line for Payment

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line already finalized?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:723:724"
    node1 -->|"Yes"| node6["Stop processing this line"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:724:724"
    node1 -->|"No"| node2{"Is line not paid or telehealth?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:728:729"
    node2 -->|"Yes"| node7["Mark line as not payable"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:728:729"
    node2 -->|"No"| node3{"No additional payment and package?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:731:732"
    node3 -->|"Yes"| node8["Mark line as package not payable"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:731:732"
    node3 -->|"No"| node4{"Is line paid?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:734:735"
    node4 -->|"Yes"| node5{"Is service date present?"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:738:748"
    node5 -->|"Yes"| node9["Calculate payment, coinsurance,
preventive adjustments, update claim"]
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:740:747"
    node5 -->|"No"| node6
    node4 -->|"No"| node6
    node9 --> node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment status and calculates payment amounts for each service line in a claim, applying business rules to flag lines for special handling or payment calculation.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                                     |
| ------- | --------------- | ---------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Payment calculation for paid lines | For paid lines, if the service date is present and valid, payment, coinsurance, and claim totals are calculated and updated.                              | Payment indicator values: '10', '13', '14' for paid lines. Service date must be valid (not zero). Output format: payment, add-on payment, coinsurance, and return code fields as defined in OUTPUT-RECORD (numeric, 11 bytes for payment fields, 2 bytes for return code). |
| BR-002  | Decision Making | Early exit for finalized lines     | If a service line's return code is 10 or higher, the line is not processed further and is excluded from payment calculation.                              | Return code threshold is 10. No further processing occurs for lines meeting this condition.                                                                                                                                                                                |
| BR-003  | Decision Making | Not paid or telehealth flag        | If a service line is marked as not paid or telehealth, it is flagged as not payable by setting the return code to 08.                                     | Return code for not payable lines is 08. Payment indicator values: '11' for not paid, ' 2' for telehealth.                                                                                                                                                                 |
| BR-004  | Decision Making | Package not payable flag           | If a service line is a package encounter or preventive with no additional payment, it is flagged as package not payable by setting the return code to 09. | Return code for package not payable lines is 09. Payment indicator value: '12' for no additional payment. Package flag values: '5' for encounter, '6' for preventive.                                                                                                      |
| BR-005  | Writing Output  | Output and cleanup                 | After processing, the output data for each line is written and hold variables are cleared for the next line.                                              | Output format: payment, add-on payment, coinsurance, and return code fields as defined in OUTPUT-RECORD (numeric, 11 bytes for payment fields, 2 bytes for return code).                                                                                                   |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="721" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4000-PROCESS-LINE`, if the line's return code is 10 or higher, we bail out early—no more processing for that line.

```cobol
       4000-PROCESS-LINE.

             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10
                GO TO 4000-PROCESS-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="726" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the early exit check, we copy the input line into HL-SERVICE-LINE. If it's NOT-PAID or TELEHEALTH, we set the return code to 08 to flag it for special handling.

```cobol
             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.

             IF NOT-PAID OR TELEHEALTH
                MOVE 08 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="731" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the line is a package encounter or preventive with no extra payment, we set the return code to 09. This flags it for special handling in later steps.

```cobol
             IF NO-ADDTNL-PYMT AND (PKG-ENCOUNTER OR PKG-PREVENTIVE)
                MOVE 09 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="734" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For paid lines, we call 4100-GET-DAY-SUM-REC to pull the day's summary. If the date is valid, we go on to payment, coinsurance, and claim total calculations.

```cobol
             IF PAID-LINE
                PERFORM 4100-GET-DAY-SUM-REC
                   THRU 4100-GET-DAY-SUM-REC-EXIT
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="759" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4100-GET-DAY-SUM-REC` searches the summary table for the current line's service date. If it finds a match, it copies the summary into HL-DAY-SUMMARY for use in payment calculations.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="738" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After getting the day summary in 4000-PROCESS-LINE, if the date is valid, we go on to payment, coinsurance, and claim total calculations. Finally, we move the output data and clear the hold variables for the next line.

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

### Calculating the Line Payment Rate

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Calculate payment for service
line"] --> node2{"Payment type?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:775:776"
    node2 -->|"Paid Encounter or Paid GFTF"| node3["Compute payment rate"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:777:779"
    node2 -->|"Paid with Add-On"| node4["Compute add-on payment rate"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:782:788"
    node2 -->|"Other"| node5["Skip to service type checks"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:837:861"
    node3 --> node6{"Override flag ON and rate > $250.00?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:791:795"
    node4 --> node6
    node6 -->|"Yes"| node7["Set payment rate to $250.00"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:793:793"
    node6 -->|"No"| node8["Continue"]
    node7 --> node8
    node8 --> node9{"GFTF payment type?"}
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:798:805"
    node9 -->|"Yes"| node10{"Is GFTF claim already set?"}
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:800:804"
    node10 -->|"No"| node11["Multiply rate by 1.15, set code 25"]
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:801:803"
    node10 -->|"Yes"| node12["Continue"]
    node9 -->|"No"| node12
    node11 --> node12
    node12 --> node13{"MA claim and MA revenue code?"}
    click node13 openCode "track-b/FQHCCAL-ENHANCED.cbl:822:834"
    node13 -->|"Yes"| node14{"Is payment rate > MA plan amount?"}
    click node14 openCode "track-b/FQHCCAL-ENHANCED.cbl:824:832"
    node14 -->|"Yes"| node15["Set payment = rate - MA plan amount,
code 06"]
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:825:827"
    node14 -->|"No"| node16["Set payment = 0, code 07"]
    click node16 openCode "track-b/FQHCCAL-ENHANCED.cbl:830:831"
    node15 --> node17["End"]
    node16 --> node17
    node13 -->|"No"| node18{"Service type?"}
    click node18 openCode "track-b/FQHCCAL-ENHANCED.cbl:837:861"
    node18 -->|"Medical"| node19{"Total medical charges < payment rate?"}
    click node19 openCode "track-b/FQHCCAL-ENHANCED.cbl:838:842"
    node19 -->|"Yes"| node20["Set payment = total medical charges"]
    click node20 openCode "track-b/FQHCCAL-ENHANCED.cbl:839:839"
    node19 -->|"No"| node21["Set payment = payment rate"]
    click node21 openCode "track-b/FQHCCAL-ENHANCED.cbl:841:841"
    node18 -->|"Mental"| node22{"Total mental charges < payment rate?"}
    click node22 openCode "track-b/FQHCCAL-ENHANCED.cbl:847:851"
    node22 -->|"Yes"| node23["Set payment = total mental charges"]
    click node23 openCode "track-b/FQHCCAL-ENHANCED.cbl:848:848"
    node22 -->|"No"| node24["Set payment = payment rate"]
    click node24 openCode "track-b/FQHCCAL-ENHANCED.cbl:850:850"
    node18 -->|"Modifier 59"| node25{"Total mod59 charges < payment rate?"}
    click node25 openCode "track-b/FQHCCAL-ENHANCED.cbl:856:860"
    node25 -->|"Yes"| node26["Set payment = total mod59 charges"]
    click node26 openCode "track-b/FQHCCAL-ENHANCED.cbl:857:857"
    node25 -->|"No"| node27["Set payment = payment rate"]
    click node27 openCode "track-b/FQHCCAL-ENHANCED.cbl:859:859"
    node20 --> node28["Assign return code based on payment type"]
    node21 --> node28
    node23 --> node28
    node24 --> node28
    node26 --> node28
    node27 --> node28
    click node28 openCode "track-b/FQHCCAL-ENHANCED.cbl:864:889"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rate and final payment for a service line, applying business rules based on payment type, claim attributes, and service line characteristics. It ensures payments are calculated, capped, or adjusted according to program policy and regulatory requirements.

| Rule ID | Category        | Rule Name                                              | Description                                                                                                                                                                                                                                                                                    | Implementation Details                                                                                                                                                                                                                |
| ------- | --------------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Base rate calculation for Paid Encounter and Paid GFTF | When the payment type is Paid Encounter or Paid GFTF, the payment rate is calculated as the base payment rate multiplied by the geographic adjustment factor.                                                                                                                                  | The payment rate is a number calculated as: base payment rate \* geographic adjustment factor. The result is rounded.                                                                                                                 |
| BR-002  | Calculation     | Add-On payment calculation                             | When the payment type is Paid with Add-On, the payment rate is calculated as the base payment rate times the geographic adjustment factor, then multiplied by the add-on payment rate. The add-on payment is the difference between the pre-add-on rate and the final rate.                    | The payment rate is a number calculated as: (base payment rate \* geographic adjustment factor) \* add-on payment rate. The add-on payment is the difference between the pre-add-on rate and the final rate. All results are rounded. |
| BR-003  | Calculation     | GFTF claim adjustment                                  | For Paid GFTF lines, if the GFTF claim flag is not already set, the payment rate is increased by 15% and a special return code is assigned.                                                                                                                                                    | The payment rate is multiplied by 1.15. The return code is set to 25.                                                                                                                                                                 |
| BR-004  | Decision Making | Override threshold cap                                 | If the override flag is ON and the calculated payment rate exceeds $250.00, the payment rate is capped at $250.00.                                                                                                                                                                             | The cap value is $250.00. The payment rate is set to this value if the condition is met.                                                                                                                                              |
| BR-005  | Decision Making | Medicare Advantage payment calculation                 | For Medicare Advantage claims with the correct revenue code, if the payment rate is greater than the plan amount, the payment is the difference and a specific return code is set. If not, payment is zero and a different return code is set. Processing for this line ends after this logic. | If payment rate > plan amount, payment = payment rate - plan amount, return code = 06. If not, payment = 0, return code = 07. Payment and plan amount are numbers. Processing for this line ends after this logic.                    |
| BR-006  | Decision Making | Medical line payment cap                               | For medical service lines, the payment is set to the lower of total medical charges or the calculated payment rate.                                                                                                                                                                            | Payment is the lesser of total medical charges or the calculated payment rate. Both are numbers.                                                                                                                                      |
| BR-007  | Decision Making | Mental line payment cap                                | For mental service lines, the payment is set to the lower of total mental charges or the calculated payment rate.                                                                                                                                                                              | Payment is the lesser of total mental charges or the calculated payment rate. Both are numbers.                                                                                                                                       |
| BR-008  | Decision Making | MOD59 line payment cap                                 | For MOD59 service lines, the payment is set to the lower of total MOD59 charges or the calculated payment rate.                                                                                                                                                                                | Payment is the lesser of total MOD59 charges or the calculated payment rate. Both are numbers.                                                                                                                                        |
| BR-009  | Decision Making | Return code assignment for Paid Encounter              | For Paid Encounter lines, the return code is set to 01 if the payment matches the calculated rate, otherwise it is set to 02 and the add-on payment is cleared.                                                                                                                                | Return code is 01 if payment equals calculated rate, 02 otherwise. Add-on payment is set to zero if not matching.                                                                                                                     |
| BR-010  | Decision Making | Return code assignment for Paid with Add-On            | For Paid with Add-On lines, the return code is set to 05 if the payment matches the calculated rate, otherwise it is set to 02 and the add-on payment is cleared.                                                                                                                              | Return code is 05 if payment equals calculated rate, 02 otherwise. Add-on payment is set to zero if not matching.                                                                                                                     |
| BR-011  | Decision Making | Return code assignment for Paid GFTF                   | For Paid GFTF lines, the return code is set to 21 if the payment matches the calculated rate, otherwise it is set to 22 and the add-on payment is cleared.                                                                                                                                     | Return code is 21 if payment equals calculated rate, 22 otherwise. Add-on payment is set to zero if not matching.                                                                                                                     |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="775" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4200-CALC-LINE-PYMT`, we set HL-PPS-RATE based on the payment indicator. For PAID-ENCOUNTER and PAID-GFTF, it's just base rate times GAF. For PAID-WITH-ADD-ON, we first calculate the pre-add-on rate, then apply the add-on factor and track the add-on payment separately. This splits out the logic for each payment scenario.

```cobol
       4200-CALC-LINE-PYMT.

             IF PAID-ENCOUNTER OR PAID-GFTF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="782" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the payment indicator is PAID-WITH-ADD-ON, we calculate the base rate times GAF, then apply the add-on rate. The add-on payment is the difference between the pre-add-on and final rate. This section only runs if the line qualifies for add-on logic.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="791" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if the override flag is on and the calculated rate is above the threshold, we cap HL-PPS-RATE at the threshold. This prevents overpayment when the override is active.

```cobol
             IF FQHC-CALC-OVERRIDE-ON
                IF HL-PPS-RATE > FQHC-CALC-THRESHOLD
                   MOVE FQHC-CALC-THRESHOLD TO HL-PPS-RATE
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="798" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, for PAID-GFTF lines, we set the GFTF-CLAIM flag. If it's not set, we bump the rate by 15% and set a special return code. This handles edge cases for GFTF claims.

```cobol
             IF PAID-GFTF
                SET GFTF-CLAIM TO TRUE
                IF NOT GFTF-CLAIM
                   COMPUTE HL-PPS-RATE =
                           HL-PPS-RATE * 1.15
                   MOVE 25 TO HL-LITEM-RETURN-CODE
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="822" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if it's a Medicare Advantage claim with the right revenue code, we compare the calculated rate to the plan amount. If the rate is higher, we pay the difference; if not, payment is zero. We set a specific return code and exit early for these lines.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="837" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, for medical lines, we set the payment to the lower of total charges or the calculated rate. This keeps payments from going over the actual charges.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="846" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, for mental lines, we do the same—payment is the lower of mental charges or the calculated rate.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="855" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, for MOD59 lines, we also cap payment at the lower of MOD59 charges or the calculated rate. Each line type gets its own check.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="864" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, for PAID-ENCOUNTER lines, we set the return code based on whether the payment matches the calculated rate. If not, we flag it and clear the add-on payment.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="873" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, for PAID-WITH-ADD-ON lines, we do the same check—set a special return code if payment matches, otherwise use the adjustment code and clear the add-on payment.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="882" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, for PAID-GFTF lines, we set a unique return code depending on whether payment matches the calculated rate. If not, we use a different code and clear the add-on payment.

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
revenue code 0519?"}
  click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:918:922"
  node1 -->|"Yes"| node2["Set coinsurance to 0, reimbursement to
payment amount"]
  click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:919:921"
  node1 -->|"No"| node3["Handling Mixed Preventive and Package Lines"]
  
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Handling Mixed Preventive and Package Lines"
node3:::HeadingStyle
```

This section determines how coinsurance and reimbursement are calculated for each claim line, applying special rules for Medicare Advantage claims and preventive services.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                          | Implementation Details                                                                                                                                           |
| ------- | --------------- | ----------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Standard coinsurance calculation    | For claim lines without a preventive line, coinsurance is calculated as 20% of the payment amount, rounded.                                          | Coinsurance is calculated as 20% of payment amount, rounded to nearest cent. Payment amount is a number with up to 9 digits and 2 decimals.                      |
| BR-002  | Decision Making | Medicare Advantage zero coinsurance | For Medicare Advantage claims with revenue code 0519, coinsurance is set to zero and reimbursement is set equal to the payment amount.               | Coinsurance is set to numeric value 0. Reimbursement is set to the payment amount, which is a number with up to 9 digits and 2 decimals.                         |
| BR-003  | Decision Making | All preventive coinsurance          | For claim lines where a preventive line is present and no other package line is present, coinsurance is calculated using the all preventive routine. | Coinsurance is calculated according to the all preventive routine. The output format is numeric, matching the coinsurance field (up to 9 digits and 2 decimals). |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="916" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4300-CALC-COIN-REIM`, if it's a Medicare Advantage claim with the right revenue code, we skip coinsurance and set reimbursement equal to payment. This exits early for these cases.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="925" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if there's no preventive line, we call the standard coinsurance routine. This handles the usual calculation for coinsurance.

```cobol
             IF NOT PREVENTIVE-LINE-PRESENT
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="954" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

4320-STANDARD-COIN computes coinsurance as 20% of the payment amount, rounded. This is the default coinsurance logic.

```cobol
       4320-STANDARD-COIN.

             COMPUTE HL-LITEM-COIN ROUNDED =
                     HL-LITEM-PYMT * W-COIN-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="931" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4300-CALC-COIN-REIM, if there's a preventive line and no other package line, we branch to the all preventive routine. This handles coinsurance for claims made up entirely of preventive services.

```cobol
             IF PREVENTIVE-LINE-PRESENT AND
                NOT OTHER-PKG-LINE-PRESENT

                PERFORM 4330-ALL-PREVENTIVE
                   THRU 4330-ALL-PREVENTIVE-EXIT
             END-IF.
```

---

</SwmSnippet>

#### Handling All-Preventive Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Reset coinsurance amount to 0 for
preventive service"] --> node2{"Is return code 01 or 05?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:965:965"
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:967:969"
    node2 -->|"Yes"| node3["Update return code to 03 (Preventive
service processed)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:968:968"
    node2 -->|"No"| node4{"Is return code 02?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:971:973"
    node4 -->|"Yes"| node5["Update return code to 04 (Preventive
service processed)"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:972:972"
    node4 -->|"No"| node6["End"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:973:973"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures preventive service lines are flagged and processed distinctly by zeroing coinsurance and remapping return codes, supporting compliance and accurate reporting.

| Rule ID | Category        | Rule Name                                | Description                                                                                                      | Implementation Details                                                                         |
| ------- | --------------- | ---------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Zero coinsurance for preventive          | Coinsurance amount for preventive service lines is set to zero, regardless of its previous value.                | Coinsurance is set to 0. The coinsurance field is a number with up to 9 digits and 2 decimals. |
| BR-002  | Decision Making | Remap return code for preventive (01/05) | Return code is updated to 03 to indicate preventive service processed when the original return code is 01 or 05. | Return code is set to 03. The return code field is a 2-digit number.                           |
| BR-003  | Decision Making | Remap return code for preventive (02)    | Return code is updated to 04 to indicate preventive service processed when the original return code is 02.       | Return code is set to 04. The return code field is a 2-digit number.                           |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="963" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4330-ALL-PREVENTIVE`, we zero out coinsurance and remap return codes for preventive lines. This ensures the line is flagged correctly for downstream processing.

```cobol
       4330-ALL-PREVENTIVE.

             MOVE 0 TO HL-LITEM-COIN.

             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="971" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, we finish remapping return codes for preventive lines. This keeps preventive processing distinct from other line types.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

#### Handling Mixed Preventive and Package Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are both PREVENTIVE-LINE-PRESENT and
OTHER-PKG-LINE-PRESENT = 'Y'?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:939:940"
    node1 -->|"Yes"| node2["Perform preventive adjustment"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:942:943"
    node2 --> node3["Calculate reimbursement: HL-LITEM-PYMT
minus HL-LITEM-COIN"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:947:948"
    node1 -->|"No"| node3

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a claim line qualifies for mixed preventive and package processing, applies preventive adjustments if needed, and calculates the final reimbursement amount.

| Rule ID | Category        | Rule Name                                | Description                                                                                                                                  | Implementation Details                                                                                                                                                                            |
| ------- | --------------- | ---------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Reimbursement calculation                | Reimbursement for a claim line is calculated as the payment amount minus the coinsurance amount.                                             | Payment and coinsurance are numeric fields with up to 9 digits and 2 decimal places. Reimbursement is calculated as payment minus coinsurance and stored as a numeric value with the same format. |
| BR-002  | Decision Making | Mixed line preventive adjustment         | When both preventive and other package lines are present in a claim, a preventive adjustment is applied before reimbursement is calculated.  | The preventive line flag and other package line flag are alphanumeric fields, each with value 'Y' indicating presence. The adjustment routine is invoked only when both are present.              |
| BR-003  | Decision Making | Direct reimbursement for non-mixed lines | If both preventive and other package lines are not present, preventive adjustment is not performed and reimbursement is calculated directly. | The absence of either flag means the preventive adjustment routine is skipped. Reimbursement is calculated as payment minus coinsurance.                                                          |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="939" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4300-CALC-COIN-REIM, if both preventive and other package lines are present, we branch to the mixed routine. After all the branching, reimbursement is set as payment minus coinsurance.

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

### Handling Mixed Preventive Calculations

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a mental health line with a
paid medical line, or a MOD59 line with
a paid medical or paid mental line?
(MENTAL-LINE &
MEDICAL-PAID-LINE-PRESENT) OR
(MOD59-LINE & (MEDICAL-PAID-LINE-PRESENT
OR MENTAL-PAID-LINE-PRESENT))"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:981:983"
    node1 -->|"Yes"| node2["Calculate standard coinsurance
(4320-STANDARD-COIN)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:984:985"
    node1 -->|"No"| node3["Adjust for preventive service
(4341-ADJ-FOR-PREVENTIVE)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:988:989"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the selection of coinsurance calculation method for claim lines based on their type and the presence of paid lines.

| Rule ID | Category        | Rule Name                              | Description                                                                                                                                                                | Implementation Details                                                                                                                                                    |
| ------- | --------------- | -------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Mental health with paid medical line   | When a claim line is a mental health line and a paid medical line is present, standard coinsurance calculation is performed.                                               | Mental health line is defined as line type flag = '02'. Paid medical line is defined as paid medical line flag = 'Y'.                                                     |
| BR-002  | Decision Making | MOD59 with paid medical or mental line | When a claim line is a MOD59 line and either a paid medical line or a paid mental line is present, standard coinsurance calculation is performed.                          | MOD59 line is defined as line type flag = '03'. Paid medical line is defined as paid medical line flag = 'Y'. Paid mental line is defined as paid mental line flag = 'Y'. |
| BR-003  | Decision Making | Preventive adjustment for other lines  | If neither the mental health with paid medical line nor MOD59 with paid medical or paid mental line conditions are met, the claim line is adjusted for preventive service. | Adjustment for preventive service is performed when the above conditions are not met.                                                                                     |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="979" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

4340-SOME-PREVENTIVE checks if the line is mental with a paid medical line, or MOD59 with paid medical or mental lines. If so, we use standard coinsurance; otherwise, we adjust for preventive.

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

### Adjusting Coinsurance for Preventive Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
  node1{"Is line item payment > total preventive
charges?"}
  click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:998:998"
  node2["Set coinsurance to (payment -
preventive charges) x 20%"]
  click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1000:1004"
  node3["Set coinsurance to 0 (no patient
responsibility)"]
  click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1007:1007"
  node4{"Is return code 01 or 05?"}
  click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1011:1011"
  node5["Set return code to 03"]
  click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1012:1012"
  node6{"Is return code 02?"}
  click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1015:1015"
  node7["Set return code to 04"]
  click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1016:1016"
  node8["End"]

  node1 -->|"Yes"| node2
  node1 -->|"No"| node3
  node2 --> node4
  node3 --> node4
  node4 -->|"Yes"| node5
  node4 -->|"No"| node6
  node5 --> node6
  node6 -->|"Yes"| node7
  node6 -->|"No"| node8
  node7 --> node8

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the patient coinsurance responsibility for preventive service lines and flags lines for special handling based on the result of the adjustment.

| Rule ID | Category        | Rule Name                                | Description                                                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                  |
| ------- | --------------- | ---------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Coinsurance on Excess Payment            | If the payment amount for a line item exceeds the total preventive charges, coinsurance is calculated as 20% of the excess amount (payment minus preventive charges).                     | The coinsurance rate is 20%. The excess amount is calculated as the difference between the payment and the total preventive charges. The coinsurance amount is rounded to the nearest cent. The output is a number representing the coinsurance amount. |
| BR-002  | Calculation     | Zero Coinsurance for Preventive Coverage | If the payment amount for a line item is less than or equal to the total preventive charges, the coinsurance amount is set to zero, indicating no patient responsibility for coinsurance. | The coinsurance amount is set to zero. The output is a number representing the coinsurance amount, which will be zero in this case.                                                                                                                     |
| BR-003  | Decision Making | Remap Return Code 01 or 05 to 03         | After coinsurance adjustment, if the return code for the line item is 01 or 05, it is remapped to 03 to flag the line for downstream processing.                                          | The return code is set to 03. The output is a two-digit number representing the return code.                                                                                                                                                            |
| BR-004  | Decision Making | Remap Return Code 02 to 04               | After coinsurance adjustment, if the return code for the line item is 02, it is remapped to 04 to flag the line for downstream processing.                                                | The return code is set to 04. The output is a two-digit number representing the return code.                                                                                                                                                            |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="996" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4341-ADJ-FOR-PREVENTIVE`, if payment is above preventive charges, we calculate coinsurance on the excess. Otherwise, coinsurance is zeroed.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1011" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, we remap return codes after adjusting coinsurance for preventive lines. This flags the line for downstream processing.

```cobol
             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1015" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, we finish remapping return codes after coinsurance adjustment. This keeps the line flagged for special handling.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

### Updating Claim Totals

This section ensures that the claim-level totals for payment, coinsurance, and reimbursement are kept up to date by accumulating the values from each processed service line.

| Rule ID | Category    | Rule Name                            | Description                                                                                                    | Implementation Details                                                                                                                                      |
| ------- | ----------- | ------------------------------------ | -------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Accumulate claim payment total       | The claim's total payment amount is increased by the payment amount from the current service line.             | The payment amount is a number with up to 9 digits and 2 decimal places. The claim total is updated by adding the service line's payment value.             |
| BR-002  | Calculation | Accumulate claim coinsurance total   | The claim's total coinsurance amount is increased by the coinsurance amount from the current service line.     | The coinsurance amount is a number with up to 9 digits and 2 decimal places. The claim total is updated by adding the service line's coinsurance value.     |
| BR-003  | Calculation | Accumulate claim reimbursement total | The claim's total reimbursement amount is increased by the reimbursement amount from the current service line. | The reimbursement amount is a number with up to 9 digits and 2 decimal places. The claim total is updated by adding the service line's reimbursement value. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1023" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

4400-UPDATE-CLAIM-TOTALS adds each line's payment, coinsurance, and reimbursement to the claim-level totals. This keeps the running totals up to date.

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

## Finalizing Claim Output

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Move finalized claim output (HC-CLAIM-O)
to output structure
(O-CLAIM-LEVEL-OUTPUT)"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1040:1040"
    node1 --> node2["Reset claim-level items
(HOLD-CLAIM-LEVEL-ITEMS) for next
operation"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1041:1041"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes the claim output by moving the completed claim-level data to the output structure and resetting the holding area for the next claim. It ensures that each claim's output is distinct and that temporary data does not persist across claims.

| Rule ID | Category       | Rule Name                      | Description                                                                                                        | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                        |
| ------- | -------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Writing Output | Claim output transfer          | The finalized claim-level data is transferred to the output structure at the end of claim processing.              | The output structure receives all fields from the finalized claim-level data, including calculation version (7 characters), total claim payment (11 digits, 2 decimals), total claim coinsurance (11 digits, 2 decimals), geographic adjustment factor (6 digits, 1 decimal, 4 decimals), and claim return code (2 digits). Field sizes and formats are preserved as defined in the claim-level holding area. |
| BR-002  | Technical Step | Reset claim-level holding area | The claim-level holding area is cleared after output to ensure no residual data is carried over to the next claim. | All fields in the claim-level holding area are reset to their initial or default values, ensuring a clean state for the next claim's processing. This prevents data from a previous claim from affecting subsequent claims.                                                                                                                                                                                   |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1038" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

5000-END-PRICE-RTN moves all claim-level calculated values to the output record, then clears the holding area for the next claim. This wraps up the claim processing.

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
