---
title: FQHCCAL - FQHC Claim Pricing
---
# Overview

This document explains the flow of pricing FQHC claims. The system receives claim data, validates eligibility, processes service lines, applies adjustment factors, calculates payments and coinsurance, and outputs results for each claim and line according to CMS policy.

```mermaid
flowchart TD
    node1["Claim Date Validation and Main Processing"]:::HeadingStyle --> node2{"Line Validation and Preprocessing
(Line Validation and Preprocessing)"}:::HeadingStyle
    click node1 goToHeading "Claim Date Validation and Main Processing"
    click node2 goToHeading "Line Validation and Preprocessing"
    node2 -->|"Valid"|node3["Finding the Effective GAF for the Service Date"]:::HeadingStyle
    click node3 goToHeading "Finding the Effective GAF for the Service Date"
    node3 --> node4["Calculating Line Payment Amounts"]:::HeadingStyle
    click node4 goToHeading "Calculating Line Payment Amounts"
    click node4 goToHeading "Calculating Coinsurance and Reimbursement"
    node4 --> node5["Finalizing and Outputting Claim Results"]:::HeadingStyle
    click node5 goToHeading "Finalizing and Outputting Claim Results"
    node2 -->|"Invalid"|node5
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

# Kickoff and Initialization

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Resetting State for a New Claim"] --> node2{"Is service-from date (I-SRVC-FROM-DATE)
numeric and >= PPS start date
(20141001)?"}
    
    node2 -->|"Yes"| node3["Process claim and set return code to 01"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:665:670"
    node2 -->|"No"| node3["Set return code to 02 and do not process
claim"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:677:678"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Resetting State for a New Claim"
node1:::HeadingStyle
```

This section ensures that each claim is processed independently by resetting state and validating the claim's eligibility based on the service-from date. It governs the initial acceptance or rejection of claims before any further processing.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                         | Implementation Details                                                                                                                                                           |
| ------- | --------------- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Service-From Date Eligibility    | A claim is eligible for processing only if the service-from date is numeric and not earlier than the PPS start date (20141001).                                     | The PPS start date is 20141001. The service-from date must be an 8-digit number. If this condition is not met, the claim is not processed further in this section.               |
| BR-002  | Decision Making | Successful Claim Processing      | If the service-from date is valid, the claim is processed and the return code is set to 01 to indicate successful processing.                                       | Return code 01 indicates successful claim processing. This value is set in the claim output record.                                                                              |
| BR-003  | Decision Making | Claim Rejection for Invalid Date | If the service-from date is not numeric or is before the PPS start date, the claim is not processed and the return code is set to 02 to indicate rejection.         | Return code 02 indicates the claim was rejected due to an invalid service-from date. This value is set in the claim output record.                                               |
| BR-004  | Technical Step  | State Reset for New Claim        | Before processing a new claim, all working storage and output record areas are reset to ensure no data from previous claims affects the current claim's processing. | This rule ensures that all claim calculations and outputs start from a clean state. No specific output format is affected, but all working storage and output areas are cleared. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="652" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `0000-MAIN-CONTROL`, we start by calling 1000-INITIALIZE-ALL to reset all working storage and output record areas. This wipes any leftover state from previous claims, so each claim starts with a clean slate. Without this, you risk cross-claim contamination and unpredictable results.

```cobol
       0000-MAIN-CONTROL.


      *----------------------------------------------------------------*
      * INITIALIZE WORKING STORAGE HOLD AREAS AND OUTPUT RECORD        *
      *----------------------------------------------------------------*
             PERFORM 1000-INITIALIZE-ALL
                THRU 1000-INITIALIZE-ALL-EXIT.
```

---

</SwmSnippet>

## Resetting State for a New Claim

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start claim initialization"] --> node2["Initialize claim-level and output
records"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:694:699"
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:700:702"
    node2 --> node3["Initialize error counters and rate
detail"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:706:709"
    node3 --> node4["Set calculation factors: rural=1.0000,
urban=1.0000, threshold=250.00,
override='N'"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:714:717"
    node4 --> loop1
    subgraph loop1["For each service line (1 to 450)"]
        loop1a["Initialize line-level output and day
summary entry"]
        click loop1a openCode "track-b/FQHCCAL-ENHANCED.cbl:723:727"
    end
    loop1 --> node5["Set calculation version ('C2018.1') in
output and hold records"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:733:734"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that all relevant data structures and calculation factors are reset to their default values before processing a new claim, maintaining data integrity and traceability for each claim processed.

| Rule ID | Category       | Rule Name                        | Description                                                                                                                                                                                        | Implementation Details                                                                                                                                                                                                          |
| ------- | -------------- | -------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | Default calculation factors      | All calculation factors for rural adjustment, urban adjustment, and threshold are set to their default values at the start of each new claim.                                                      | Rural adjustment is set to 1.0000, urban adjustment is set to 1.0000, threshold is set to 250.00, and override flag is set to 'N'. These are numeric and alphanumeric values as specified in the calculation factors structure. |
| BR-002  | Calculation    | Reset all service lines          | All line-level output and day summary entries for up to 450 service lines are reset at the start of each new claim, ensuring no residual data from previous claims affects the current processing. | All line-level output and day summary entries are reset for each possible service line (1 to 450). This ensures data integrity for multi-line claims.                                                                           |
| BR-003  | Writing Output | Calculation version traceability | The calculation version identifier is set in both the output and hold records for each new claim, ensuring traceability of the logic version used for processing.                                  | The calculation version is set to 'C2018.1' in both the output and hold records. The format is a 7-character alphanumeric string.                                                                                               |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="694" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `1000-INITIALIZE-ALL`, we reset all claim-level output, rate detail hold areas, error counters, calculation factors, and line-level tables. Calculation factors are set to their defaults (from the copybook), and the calculation version is copied to output and hold records for traceability.

```cobol
       1000-INITIALIZE-ALL.


      *----------------------------------------------------------------*
      * INITIALIZE VARIABLES FOR THE NEW CLAIM                         *
      *----------------------------------------------------------------*
             INITIALIZE HOLD-VARIABLES
                        O-CLAIM-LEVEL-OUTPUT.

      *----------------------------------------------------------------*
      * INITIALIZE RATE DETAIL HOLD AREA AND ERROR COUNTERS            *
      *----------------------------------------------------------------*
             INITIALIZE W-RATE-DETAIL.
             MOVE ZERO TO WS-ERROR-COUNT.
             MOVE SPACES TO WS-ERROR-TYPE.
             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

      *----------------------------------------------------------------*
      * INITIALIZE CALCULATION FACTOR VARIABLES FROM COPYBOOK          *
      *----------------------------------------------------------------*
             MOVE 1.0000 TO FQHC-CALC-RURAL-ADJ.
             MOVE 1.0000 TO FQHC-CALC-URBAN-ADJ.
             MOVE 00250.00 TO FQHC-CALC-THRESHOLD.
             SET FQHC-CALC-OVERRIDE-OFF TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="723" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, both O-LINE-LEVEL-OUTPUT and W-DAY-SUM-ENTRY tables are reset for all possible service lines (up to 450). The calculation version is also copied to output and hold records, so every claim is tagged with the logic version used.

```cobol
             PERFORM VARYING LN-SUB FROM 1 BY 1
               UNTIL LN-SUB > 450
                     INITIALIZE O-LINE-LEVEL-OUTPUT (LN-SUB)
                     INITIALIZE W-DAY-SUM-ENTRY (LN-SUB)
             END-PERFORM.


      *----------------------------------------------------------------*
      * MOVE CALCULATION (PRICER) VERSION TO OUTPUT & HOLD RECORDS     *
      *----------------------------------------------------------------*
             MOVE CAL-VERSION TO O-CALC-VERS
                                 HC-CALC-VERS.
```

---

</SwmSnippet>

## Claim Date Validation and Main Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is service-from date numeric and >=
2014-10-01?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:665:666"
    node1 -->|"Yes"| node2["Set return code to 01 (claim processed)
and process claim"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:667:670"
    node1 -->|"No"| node3["Set return code to 02 (claim invalid)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:677:678"
    node2 --> node4["Return to caller"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:684:684"
    node3 --> node4
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the main eligibility check for claim processing by validating the service-from date and setting the appropriate return code. It determines whether the claim proceeds to processing or is rejected based on business rules.

| Rule ID | Category        | Rule Name                     | Description                                                                                                              | Implementation Details                                                                                                                           |
| ------- | --------------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Service-from date eligibility | If the service-from date is numeric and greater than or equal to 20141001, the claim is considered valid for processing. | The threshold date is 20141001 (October 1, 2014). The service-from date is an 8-digit number in YYYYMMDD format.                                 |
| BR-002  | Decision Making | Valid claim processing        | If the service-from date is valid, set the return code to '01' and process the claim.                                    | Return code '01' indicates the claim is processed. The code is a 2-digit number included in both the output and hold claim-level output records. |
| BR-003  | Decision Making | Invalid claim rejection       | If the service-from date is not numeric or is before 20141001, set the return code to '02' and do not process the claim. | Return code '02' indicates the claim is invalid. The code is a 2-digit number included in both the output and hold claim-level output records.   |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="665" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 0000-MAIN-CONTROL, after returning from 1000-INITIALIZE-ALL, we check if the claim's service date is valid and recent enough. If so, we set the return codes to '01' and call 2000-PROCESS-CLAIM to handle the actual claim logic. If not, we set the code to '02' and skip processing.

```cobol
              IF I-SRVC-FROM-DATE NUMERIC AND
                 I-SRVC-FROM-DATE >= W-FQHC-PPS-START-DATE
                 MOVE 01 TO O-CLM-RETURN-CODE
                            HC-CLM-RETURN-CODE
                 PERFORM 2000-PROCESS-CLAIM
                    THRU 2000-PROCESS-CLAIM-EXIT


      *----------------------------------------------------------------*
      * CLAIM FROM DATE IS INVALID; DO NOT PROCESS THE CLAIM           *
      *----------------------------------------------------------------*
              ELSE
                 MOVE 02 TO O-CLM-RETURN-CODE
              END-IF.


      *----------------------------------------------------------------*
      * RETURN TO CALLING PROGRAM                                      *
      *----------------------------------------------------------------*
              GOBACK.
```

---

</SwmSnippet>

# Line Validation and Preprocessing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each claim line"]
        node1["Service Line Validation and Rate Lookup"]
        
    end
    loop1 --> node2["Adding or Updating Day Summary Records"]
    
    node2 --> node3["Finding or Adding a Day Summary Entry"]
    
    node3 --> node4["Apply geographic adjustment factor
(HC-GEO-ADJ-FACT)"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:771:772"
    node4 --> node5{"Are there daily summary entries?
(W-DAY-SUM-MAX > 0)"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:785:790"
    node5 -->|"Yes (W-DAY-SUM-MAX > 0)"| loop2
    node5 -->|"No (W-DAY-SUM-MAX = 0)"| node7["Prepare claim-level output"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:2077:2080"
    subgraph loop2["For each claim line (payment processing)"]
        node6["Processing Each Service Line for Payment and Output"]
        
    end
    loop2 --> node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Service Line Validation and Rate Lookup"
node1:::HeadingStyle
click node2 goToHeading "Adding or Updating Day Summary Records"
node2:::HeadingStyle
click node3 goToHeading "Finding or Adding a Day Summary Entry"
node3:::HeadingStyle
click node6 goToHeading "Processing Each Service Line for Payment and Output"
node6:::HeadingStyle
```

This section governs the validation and preprocessing of each claim line, ensuring only valid lines are considered for payment and that day summary records are accurately created or updated. It also determines when geographic adjustment factors are applied and when claim-level output preparation occurs.

| Rule ID | Category        | Rule Name                                | Description                                                                                                              | Implementation Details                                                                                                                                                                                                                            |
| ------- | --------------- | ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Service line validation and rate lookup  | Each claim line is validated and processed for rate lookup before any payment or summary calculation is performed.       | The maximum number of service lines processed per claim is 450. Each line includes fields such as procedure code, modifiers, service date, revenue code, units, and charges.                                                                      |
| BR-002  | Calculation     | Day summary record management            | A day summary entry is created or updated for each validated service line, accumulating relevant daily totals and flags. | Day summary entries include fields for service date, base payment rate, geographic adjustment factor, add-on payment rate, and various charge and flag fields. The maximum number of day summary entries is 450, matching the service line limit. |
| BR-003  | Calculation     | Geographic adjustment factor application | A geographic adjustment factor is applied to each day summary entry, affecting subsequent payment calculations.          | The geographic adjustment factor is a numeric value with up to 1 digit before and 4 digits after the decimal (e.g., 9.9999). It is stored in the claim-level output and day summary entry fields.                                                 |
| BR-004  | Decision Making | Conditional payment processing           | Payment processing for each service line is performed only if there is at least one day summary entry present.           | The presence of day summary entries is determined by W-DAY-SUM-MAX > 0. If no entries exist, the claim-level output is prepared directly.                                                                                                         |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="754" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2000-PROCESS-CLAIM`, we loop through all service lines and call 3000-VALIDATE-LINE for each. This step weeds out invalid lines and populates the day summary table, setting up the rest of the claim processing.

```cobol
       2000-PROCESS-CLAIM.


      *----------------------------------------------------------------*
      *                                                                *
      *   STEP 1 - LOOP THROUGH ALL CLAIM LINES: VALIDATE LINES,       *
      *   ------   GET RATES, AND POPULATE DAY SUMMARY TABLE           *
      *                                                                *
      *----------------------------------------------------------------*
             PERFORM 3000-VALIDATE-LINE
                THRU 3000-VALIDATE-LINE-EXIT
                  VARYING LN-SUB FROM 1 BY 1
                    UNTIL LN-SUB > I-SRVC-LINE-CNT.
```

---

</SwmSnippet>

## Service Line Validation and Rate Lookup

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start service line validation"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:826:832"
    node1 --> node2{"Is this a GFTF claim? (GFTF-CLAIM =
'Y')"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:839:846"
    node2 -->|"Yes"| node3{"Service date < 20160101?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:841:845"
    node2 -->|"No"| node4{"MA-CLAIM-REV = '0519' and I-MA-PLAN-AMT
> 0?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:853:862"
    node3 -->|"Yes"| node9["Final GAF Validation and Early Exit"]
    
    node3 -->|"No"| node5["IOCE Flag Validation"]
    node4 -->|"Yes"| node9
    node4 -->|"No"| node5
    node5 --> node6{"O-LITEM-RETURN-CODE >= 10, NOT-PAID, or
TELEHEALTH?"}
    
    node6 -->|"Yes"| node9
    node6 -->|"No"| node7["Mental Health HCPCS Validation"]
    
    node7 --> node8{"Is HCPCS code valid?"}
    
    node8 -->|"No"| node9
    node8 -->|"Yes"| node10["Find payment rates and GAF"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:895:955"
    node10 --> node11{"Are all rates and GAF valid?"}
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:918:960"
    node11 -->|"No"| node9
    node11 -->|"Yes"| node12["Finish line validation"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:966:982"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "IOCE Flag Validation"
node5:::HeadingStyle
click node6 goToHeading "Post-Flag Validation and Early Exit"
node6:::HeadingStyle
click node7 goToHeading "Mental Health HCPCS Validation"
node7:::HeadingStyle
click node8 goToHeading "Other HCPCS Validation"
node8:::HeadingStyle
click node9 goToHeading "Final GAF Validation and Early Exit"
node9:::HeadingStyle
```

This section governs the validation of individual service lines within a claim, determining eligibility for further processing and ensuring that errors are consistently classified and handled before any payment calculations are performed.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                                                                                              | Implementation Details                                                                                                                                                                          |
| ------- | --------------- | --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | GFTF Early Service Date Rejection | If the claim is identified as a GFTF claim and the service date is before January 1, 2016, the line is rejected, the return code is set to 02, the line is cleared, and no further validation is performed for this line.                | GFTF PPS start date is 20160101. Return code for this rejection is 02. The line is cleared before exiting validation for this line.                                                             |
| BR-002  | Data validation | MA Plan Amount Validation         | If the claim is an MA claim with revenue code '0519' and the plan amount is not greater than zero, the line is rejected, the return code is set to 17, the error type is set to 'V', the line is cleared, and error handling is invoked. | Revenue code for MA claim is '0519'. Plan amount must be greater than zero. Return code for this rejection is 17. Error type is set to 'V'. The line is cleared before invoking error handling. |
| BR-003  | Data validation | System Error Classification       | If an error is detected and the error type has not already been set, the error type is set to 'E' to classify it as a system error before returning from error handling.                                                                 | Error type is set to 'E' if not already classified. This ensures all errors are consistently categorized before returning from error handling.                                                  |
| BR-004  | Data validation | IOCE Flag Validation Enforcement  | After handling any errors or early exits, the line is subjected to IOCE flag validation to enforce additional business rule checks, which may still disqualify the line even if it passed earlier validations.                           | IOCE flag validation is performed after other validation steps. This step can still disqualify a line based on business rule flags.                                                             |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="826" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if the claim is GFTF and the service date is too early, we set the return code, clear the line, and exit validation for this line. This is one of several early exits in the validation flow to avoid further processing on invalid data.

```cobol
       3000-VALIDATE-LINE.

      *----------------------------------------------------------------*
      *  MOVE SERVICE LINE INPUT RECORD TO WORKING STORAGE HOLD AREA   *
      *  (TO PROCESS LINE USING CONDITIONS AND WITHOUT SUBSCRIPTS)     *
      *----------------------------------------------------------------*
             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="839" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if an MA claim line fails the plan amount check, we set the error code and type, clear the line, and call 6000-ERROR-HANDLER. This ensures all errors are classified consistently before exiting.

```cobol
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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="853" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`6000-ERROR-HANDLER` checks if WS-ERROR-TYPE is still blank and, if so, sets it to 'E' for system error. This guarantees every error is classified before returning.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2099" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, we call 3100-CHECK-IOCE-FLAGS to validate business rule flags on the line. This step can still disqualify a line, even if it passed earlier checks.

```cobol
       6000-ERROR-HANDLER.

      *----------------------------------------------------------------*
      * SET ERROR TYPE TO SYSTEM ERROR IF NOT ALREADY CLASSIFIED       *
      *----------------------------------------------------------------*
             IF WS-ERROR-TYPE = SPACES
                MOVE 'E' TO WS-ERROR-TYPE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="868" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, after handling any errors, we call 3100-CHECK-IOCE-FLAGS to enforce additional business rule checks on the line. This step can still disqualify a line, even if it passed earlier validations.

```cobol
             PERFORM 3100-CHECK-IOCE-FLAGS
                THRU 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

### IOCE Flag Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a non-covered service?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1003:1005"
    node1 -->|"Yes (Action flag = '5')"| node2["Mark as non-covered (return code 15)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1004:1005"
    node1 -->|"No"| node3{"Is this a denied or rejected service?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1014:1016"
    node3 -->|"Yes (Deny/reject flag ≠ '0')"| node4["Mark as denied/rejected (return code
14)"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1015:1016"
    node3 -->|"No"| node5{"Is this NOT paid, NOT additional
payment, paid with add-on, paid GFTF,
telehealth, or paid encounter?"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1030:1037"
    node5 -->|"No"| node6["Mark as not paid (return code 11)"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1036:1037"
    node5 -->|"Yes"| node7{"Is this NOT a package, package
encounter, or package preventive?"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1048:1052"
    node7 -->|"No"| node8["Mark as not package (return code 13)"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:1051:1052"
    node7 -->|"Yes"| node9{"Is this an FQHC PPS service?"}
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:1061:1063"
    node9 -->|"No"| node10["Mark as not FQHC PPS (return code 10)"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:1062:1063"
    node9 -->|"Yes"| node11{"Is this an other, medical, mental, or
MOD59 line?"}
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:1075:1079"
    node11 -->|"No"| node12["Mark as not valid line type (return
code 12)"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:1079:1079"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates claim line flags to determine eligibility for further processing. Each line is checked in sequence, and the first failing condition sets a specific return code, halting further checks for that line.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                                                                          | Implementation Details                                                                                                                                                                                                                                                                              |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Invalid payment type exclusion       | If a claim line's payment indicator is not one of the allowed values (telehealth, paid encounter, not paid, no additional payment, paid with add-on, paid GFTF), it is assigned return code 11 and excluded from further processing. | Allowed payment indicator values: ' 2' (telehealth), '10' (paid encounter), '11' (not paid), '12' (no additional payment), '13' (paid with add-on), '14' (paid GFTF). The return code is set to 11. Output format: the return code is a number (2 digits) assigned to the line's return code field. |
| BR-002  | Data validation | Invalid packaging type exclusion     | If a claim line's packaging flag is not one of the allowed values (not package, package encounter, package preventive), it is assigned return code 13 and excluded from further processing.                                          | Allowed packaging flag values: '0' (not package), '5' (package encounter), '6' (package preventive). The return code is set to 13. Output format: the return code is a number (2 digits) assigned to the line's return code field.                                                                  |
| BR-003  | Data validation | Invalid payment method exclusion     | If a claim line's payment method flag is not set to FQHC PPS service, it is assigned return code 10 and excluded from further processing.                                                                                            | Allowed payment method flag value: '5' (FQHC PPS service). The return code is set to 10. Output format: the return code is a number (2 digits) assigned to the line's return code field.                                                                                                            |
| BR-004  | Data validation | Invalid adjustment type exclusion    | If a claim line's composite adjustment flag is not one of the allowed values (other, medical, mental, MOD59), it is assigned return code 12 and excluded from further processing.                                                    | Allowed composite adjustment flag values: '00' (other), '01' (medical), '02' (mental), '03' (MOD59). The return code is set to 12. Output format: the return code is a number (2 digits) assigned to the line's return code field.                                                                  |
| BR-005  | Decision Making | Non-covered service exclusion        | If a claim line is marked as a non-covered service, it is assigned return code 15 and excluded from further processing.                                                                                                              | The action flag value '5' indicates a non-covered service. The return code is set to 15. Output format: the return code is a number (2 digits) assigned to the line's return code field.                                                                                                            |
| BR-006  | Decision Making | Denied or rejected service exclusion | If a claim line is marked as denied or rejected, it is assigned return code 14 and excluded from further processing.                                                                                                                 | The denial/rejection flag value not equal to '0' indicates a denied or rejected service. The return code is set to 14. Output format: the return code is a number (2 digits) assigned to the line's return code field.                                                                              |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="995" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3100-CHECK-IOCE-FLAGS`, we check each line's action, denial/rejection, payment, packaging, payment method, and adjustment flags. If any flag is invalid, we set a specific return code and exit the check for that line.

```cobol
       3100-CHECK-IOCE-FLAGS.

      *----------------------------------------------------------------*
      *   IDENTIFY INVALID LINE ITEM ACTION FLAG VALUES & SET LINE     *
      *   RETURN CODE TO 15 IF INVALID.                                *
      *----------------------------------------------------------------*
      *   "NON-COVERED":  LITEM-ACT-FLAG (LN-SUB) = '5'                *
      *----------------------------------------------------------------*
             IF NON-COVERED
                MOVE 15 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1014" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the denial/rejection flag is invalid, we set return code 14 and exit. The order matters because only the first failure is reported.

```cobol
             IF NOT NOT-DENY-REJECT
                MOVE 14 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1030" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if the payment indicator isn't one of the allowed values, we set return code 11 and exit. This prevents lines with unsupported payment types from being processed.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1048" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the packaging flag isn't valid, we set return code 13 and exit. Only lines with recognized packaging types are processed.

```cobol
             IF NOT ( NOT-PKG        OR
                      PKG-ENCOUNTER  OR
                      PKG-PREVENTIVE    )
                MOVE 13 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1061" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if the payment method flag isn't set to FQHC-PPS-SERVICE, we set return code 10 and exit. This is a final filter before composite adjustment checks.

```cobol
             IF NOT FQHC-PPS-SERVICE
                MOVE 10 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1075" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if the composite adjustment flag isn't valid, we set return code 12. If all checks pass, the line is considered valid for further processing.

```cobol
             IF NOT ( OTHER-LINE   OR
                      MEDICAL-LINE OR
                      MENTAL-LINE  OR
                      MOD59-LINE      )
                MOVE 12 TO O-LITEM-RETURN-CODE (LN-SUB).
```

---

</SwmSnippet>

### Post-Flag Validation and Early Exit

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Should this line be validated? (Return
code >= 10, Not paid, Telehealth)"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:871:875"
    node1 -->|"Yes"| node2["Skip validation and exit"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:874:875"
    node1 -->|"No"| node3["Validate HCPCS code"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"
    node3 --> node4{"Is HCPCS code in FQHC format (starts
with 'G04')?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1432:1433"
    node4 -->|"No"| node2
    node4 -->|"Yes"| node5["Line is eligible for further processing"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs whether a service line is eligible for further FQHC validation and processing, based on business rules for payment status and HCPCS code format.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                                                                                                             | Implementation Details                                                                                                                                                                                                        |
| ------- | --------------- | ---------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | FQHC HCPCS code prefix requirement | A service line is only eligible for FQHC processing if its HCPCS code starts with the prefix 'G04'. Lines without this prefix are excluded from further FQHC validation.                                                | The HCPCS code must be a string starting with 'G04'. Only codes with this prefix are considered for FQHC processing.                                                                                                          |
| BR-002  | Data validation | Mark non-FQHC HCPCS as invalid     | If the HCPCS code does not start with 'G04', the code is marked as invalid for FQHC processing in this context.                                                                                                         | The validation flag is set to 'N' (invalid) before the prefix check. Only codes starting with 'G04' can be marked valid later in the process.                                                                                 |
| BR-003  | Decision Making | Early exit for ineligible lines    | If a service line has a return code of 10 or higher, is not paid, or is marked as telehealth, it is excluded from further validation and processing for FQHC. The line is cleared from working storage in this context. | Return code threshold is 10. 'Not paid' is defined as payment indicator '11'. 'Telehealth' is defined as payment indicator ' 2'. The line is cleared from working storage, meaning it will not be processed further for FQHC. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="871" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the line failed any flag check or is not payable/telehealth, we clear the working storage line and exit validation for this line. This keeps only valid lines in play.

```cobol
             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10 OR
                NOT-PAID OR
                TELEHEALTH
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="882" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, we call 3600-VALIDATE-HCPCS to check if the line's HCPCS code is valid for FQHC. Only lines that pass all previous checks get this far.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1421" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3600-VALIDATE-HCPCS` starts by marking the code as invalid, then checks if the HCPCS code starts with 'G04'. If not, it exits immediately—only 'G04' codes are considered for FQHC.

```cobol
       3600-VALIDATE-HCPCS.

      *----------------------------------------------------------------*
      * INITIALIZE VALIDATION FLAG FOR THIS LINE                       *
      *----------------------------------------------------------------*
             MOVE 'N' TO WS-HCPCS-VALID-FLAG.

      *----------------------------------------------------------------*
      * CHECK IF HCPCS IS A RECOGNIZED FQHC CODE FORMAT                *
      * ALL VALID FQHC CODES START WITH 'G04' PREFIX                   *
      *----------------------------------------------------------------*
             IF HL-HCPCS (1:3) NOT = 'G04'
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="882" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, after passing the 'G04' prefix check, we call 3610-VALIDATE-MEDICAL-HCPCS to handle medical visit-specific validation. This step applies rules unique to medical codes.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Medical Visit HCPCS Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a new patient visit?
(MEDICAL-NEW)"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1446:1450"
    node1 -->|"Yes"| node2{"Are covered units >= 1?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1447:1449"
    node2 -->|"Yes"| node3["Mark HCPCS as valid"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1448:1448"
    node2 -->|"No"| node4["Exit validation"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1450:1450"
    node1 -->|"No"| node5{"Is this an established patient visit?
(MEDICAL-ESTAB)"}
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1456:1460"
    node5 -->|"Yes"| node6{"Are covered charges > 0?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1457:1459"
    node6 -->|"Yes"| node3
    node6 -->|"No"| node4
    node5 -->|"No"| node7{"Is this a preventive visit?
(MEDICAL-IPPE-AWV)"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1466:1472"
    node7 -->|"Yes"| node8{"Modifier 1 or 2 = '33' or Revenue code
= '0770'?"}
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:1467:1470"
    node8 -->|"Yes"| node3
    node8 -->|"No"| node4
    node7 -->|"No"| node4
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates whether a medical visit line meets the criteria for a valid HCPCS code based on visit type and associated fields. The main product role is to ensure only lines meeting business requirements for new, established, or preventive visits are marked as valid.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                       | Implementation Details                                                                                                                              |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | New patient visit validation         | A new patient visit is considered valid if the HCPCS code is 'G0466' and the number of covered units is at least 1.                               | The HCPCS code must be exactly 'G0466'. Covered units must be a number greater than or equal to 1. The output flag is set to 'Y' if valid.          |
| BR-002  | Data validation | Established patient visit validation | An established patient visit is considered valid if the HCPCS code is 'G0467' and the covered charges are greater than 0.                         | The HCPCS code must be exactly 'G0467'. Covered charges must be a number greater than 0. The output flag is set to 'Y' if valid.                    |
| BR-003  | Data validation | Preventive visit validation          | A preventive (IPPE/AWV) visit is considered valid if the HCPCS code is 'G0468' and either modifier 1 or 2 is '33', or the revenue code is '0770'. | The HCPCS code must be exactly 'G0468'. Modifiers must be strings, and revenue code must be exactly '0770'. The output flag is set to 'Y' if valid. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1441" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3610-VALIDATE-MEDICAL-HCPCS`, we check if the line is a new, established, or IPPE/AWV medical visit. Each type has its own validation: new needs covered units, established needs charges, and IPPE/AWV needs a modifier or specific revenue code. If valid, we set the flag and exit.

```cobol
       3610-VALIDATE-MEDICAL-HCPCS.

      *----------------------------------------------------------------*
      * MEDICAL NEW PATIENT VISIT: REQUIRES AT LEAST 1 COVERED UNIT    *
      *----------------------------------------------------------------*
             IF MEDICAL-NEW
                IF HL-COV-UNITS >= 1
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1456" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the line is an established patient visit, we check for covered charges. If valid, we set the flag and exit, skipping further checks.

```cobol
             IF MEDICAL-ESTAB
                IF HL-COV-CHARGES > 0
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1466" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if the line is an IPPE/AWV visit and has the right modifier or revenue code, we set the valid flag and exit. If none of the checks pass, the flag stays unset and the line is invalid.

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

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is HCPCS code valid for service line?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"
    node1 -->|"Yes"| node2["Proceed with pricing and reimbursement"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"
    node1 -->|"No"| node3["Reject service line"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation of HCPCS codes for mental health service lines. It determines whether a service line is eligible for further processing based on the validity of its HCPCS code.

| Rule ID | Category        | Rule Name                    | Description                                                                                              | Implementation Details                                                                                                       |
| ------- | --------------- | ---------------------------- | -------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Valid HCPCS code acceptance  | A service line is eligible for further processing if its HCPCS code is valid for mental health services. | No specific constants or output formats are referenced in this section. The outcome is a binary decision: proceed or reject. |
| BR-002  | Decision Making | Invalid HCPCS code rejection | A service line is rejected if its HCPCS code is not valid for mental health services.                    | No specific constants or output formats are referenced in this section. The outcome is a binary decision: proceed or reject. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="882" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the line didn't pass medical validation, we call 3620-VALIDATE-MENTAL-HCPCS to check for mental health-specific codes and rules.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

### Mental Health Visit Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start validation"] --> node2{"Is HCPCS for new patient (G0469)?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1479:1485"
    node2 -->|"Yes"| node3{"Covered units >= 1 AND Service
indicator not '00'?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1485:1487"
    node3 -->|"Yes"| node4["Mark HCPCS as valid"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1488:1488"
    node4 --> node5["Exit validation"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1490:1490"
    node3 -->|"No"| node5
    node2 -->|"No"| node6{"Is HCPCS for established patient
(G0470)?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1497:1497"
    node6 -->|"Yes"| node7{"Covered charges > 0 AND Service date >=
20141001?"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1498:1499"
    node7 -->|"Yes"| node4
    node7 -->|"No"| node5
    node6 -->|"No"| node5
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1490:1502"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates whether a claim line qualifies as a valid mental health visit for new or established patients, based on business criteria for specific HCPCS codes.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                               | Implementation Details                                                                                                                                                                                                 |
| ------- | --------------- | ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | New patient visit validation         | A mental health visit for a new patient is considered valid if the HCPCS code is G0469, there is at least 1 covered unit, and the service indicator is not '00'.                          | The HCPCS code for new patient is 'G0469'. The minimum covered units required is 1. The service indicator must not be '00'. The output is a flag set to 'Y' for valid.                                                 |
| BR-002  | Data validation | Established patient visit validation | A mental health visit for an established patient is considered valid if the HCPCS code is G0470, covered charges are greater than 0, and the service date is on or after October 1, 2014. | The HCPCS code for established patient is 'G0470'. The minimum covered charges required is greater than 0. The service date must be on or after 20141001 (October 1, 2014). The output is a flag set to 'Y' for valid. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1479" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3620-VALIDATE-MENTAL-HCPCS`, we check for mental health new and established patient codes. New visits need covered units and a valid service indicator; established visits need charges and a valid service date. If valid, we set the flag and exit.

```cobol
       3620-VALIDATE-MENTAL-HCPCS.

      *----------------------------------------------------------------*
      * MENTAL HEALTH NEW PATIENT: REQUIRES AT LEAST 1 COVERED UNIT   *
      * AND SERVICE INDICATOR MUST NOT BE '00' (INFORMATIONAL)        *
      *----------------------------------------------------------------*
             IF MENTAL-HEALTH-NEW
                IF HL-COV-UNITS >= 1 AND
                   HL-SRVC-IND NOT = '00'
                   SET WS-HCPCS-IS-VALID TO TRUE
                END-IF
                GO TO 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1497" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line is an established mental health visit with charges and a valid date, we set the valid flag and exit. If neither check passes, the line stays invalid.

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
    node1["Validate HCPCS code"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:882:883"
    node1 --> node2{"Is HCPCS code invalid?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:885:885"
    node2 -->|"Yes"| node3["Mark line as invalid and exit"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:886:888"
    node2 -->|"No"| node4{"Is claim GFTF?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:895:895"
    node4 -->|"Yes"| loop1
    node4 -->|"No"| loop2
    subgraph loop1["For each GFTF payment rate entry"]
        loop1a["Find GFTF payment rate"]
        click loop1a openCode "track-b/FQHCCAL-ENHANCED.cbl:896:901"
        loop1a --> node5{"Is base payment rate zero?"}
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:918:918"
    end
    subgraph loop2["For each base payment rate entry"]
        loop2a["Find base payment rate"]
        click loop2a openCode "track-b/FQHCCAL-ENHANCED.cbl:909:914"
        loop2a --> node5
    end
    node5 -->|"Yes"| node6["Mark line as invalid and exit"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:919:921"
    node5 -->|"No"| node7{"Is claim GFTF?"}
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:928:928"
    node7 -->|"Yes"| node8["Set add-on payment rate to 1"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:929:930"
    node7 -->|"No"| loop3
    subgraph loop3["For each add-on payment rate entry"]
        loop3a["Find add-on payment rate"]
        click loop3a openCode "track-b/FQHCCAL-ENHANCED.cbl:931:936"
        loop3a --> node9{"Is add-on payment rate zero?"}
        click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:939:939"
    end
    node8 --> node10["Find GAF"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:949:950"
    node9 -->|"Yes"| node11["Mark line as invalid and exit"]
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:940:942"
    node9 -->|"No"| node10
    node10 --> node12["Line validated"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:952:955"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and payment rate assignment for service lines with HCPCS codes not previously matched by medical or mental health logic. It ensures only valid codes and rates are processed, and applies specific business rules for GFTF and non-GFTF claims.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                                                              | Implementation Details                                                                                                                                                                                           |
| ------- | --------------- | ------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Invalid HCPCS code rejection   | If the HCPCS code is not valid, the service line is marked invalid, an error code of 25 is set, and the line is not processed further.                                                                   | Error code 25 indicates an invalid HCPCS code. The service line is cleared and not processed further.                                                                                                            |
| BR-002  | Data validation | GFTF payment rate validation   | For GFTF claims, the payment rate is selected from the GFTF payment rate table based on the service line date. If the selected rate is zero, the line is marked invalid with error code 18.              | Error code 18 indicates a missing or zero payment rate. The GFTF payment rate table contains up to 3 entries, each with an effective date and a payment rate (number, 5 digits before and 2 after the decimal).  |
| BR-003  | Data validation | Base payment rate validation   | For non-GFTF claims, the payment rate is selected from the base payment rate table based on the service line date. If the selected rate is zero, the line is marked invalid with error code 18.          | Error code 18 indicates a missing or zero payment rate. The base payment rate table contains up to 4 entries, each with an effective date and a payment rate (number, 5 digits before and 2 after the decimal).  |
| BR-004  | Data validation | Add-on payment rate validation | For non-GFTF claims, the add-on payment rate is selected from the add-on payment rate table based on the service line date. If the selected rate is zero, the line is marked invalid with error code 20. | Error code 20 indicates a missing or zero add-on payment rate. The add-on payment rate table contains 1 entry, each with an effective date and a payment rate (number, 2 digits before and 4 after the decimal). |
| BR-005  | Calculation     | GFTF add-on rate assignment    | For GFTF claims, the add-on payment rate is always set to 1.                                                                                                                                             | The add-on payment rate is set to the constant value 1 for all GFTF claims.                                                                                                                                      |
| BR-006  | Calculation     | GAF assignment                 | For GFTF claims, the GAF is always set to 1. For non-GFTF claims, the GAF is looked up based on carrier-locality and service date.                                                                       | For GFTF claims, the GAF is set to the constant value 1. For non-GFTF claims, the GAF is looked up using the carrier-locality and service date.                                                                  |
| BR-007  | Decision Making | Line validation success        | If all validations pass, the service line is considered validated and processing continues.                                                                                                              | No error code is set. The service line is ready for further processing.                                                                                                                                          |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="882" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the line didn't pass medical or mental health validation, we call 3630-VALIDATE-OTHER-HCPCS. This is the last check for any remaining 'G04XX' codes.

```cobol
             PERFORM 3600-VALIDATE-HCPCS
                THRU 3699-VALIDATE-HCPCS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1508" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3630-VALIDATE-OTHER-HCPCS` just continues—any 'G04XX' code not matched by earlier logic is left as invalid. The comment block makes it clear this is intentional.

```cobol
       3630-VALIDATE-OTHER-HCPCS.

      *----------------------------------------------------------------*
      * ANY G04XX CODE NOT MATCHED ABOVE IS NOT A VALID FQHC CODE     *
      * FLAG REMAINS 'N' (INVALID)                                    *
      *----------------------------------------------------------------*
             CONTINUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="885" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the HCPCS code is still invalid after all checks, we set return code 25, clear the line, and exit validation. The line is not processed further.

```cobol
             IF WS-HCPCS-IS-INVALID
                MOVE 25 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="895" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we're branching based on whether the claim is GFTF or not. For GFTF claims, we loop through the GFTF rate table to find the right payment rate for the service line date by calling 3220-GET-GFTF-PMT-RATE. For non-GFTF, we do a similar loop with the base rate table. This setup ensures we always grab the correct rate for the date, and the logic is split because GFTF and non-GFTF claims have different rate sources and rules.

```cobol
             IF GFTF-CLAIM
                SET GFTF-INDX TO 1
                PERFORM 3220-GET-GFTF-PMT-RATE
                   THRU 3220-GET-GFTF-PMT-RATE-EXIT
                   VARYING GFTF-INDX FROM 1 BY 1
                   UNTIL (GFTF-INDX > GFTF-MAX) OR
                         (GFTF-EFFDATE (GFTF-INDX) > HL-LINE-SRVC-DATE)
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1110" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3220-GET-GFTF-PMT-RATE just copies the payment rate from the current GFTF-ENTRY (using GFTF-INDX) into HL-DS-BASE-PMT-RATE. This is how the selected rate for the service date gets staged for calculations.

```cobol
       3220-GET-GFTF-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S GFTF RATE                               *
      *----------------------------------------------------------------*
             MOVE GFTF-PMT-RATE (GFTF-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="908" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the claim isn't GFTF, we loop through the base rate table to find the right payment rate for the service date by calling 3200-GET-BASE-PMT-RATE. This is how non-GFTF claims get their rates set up for further processing.

```cobol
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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1092" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3200-GET-BASE-PMT-RATE just copies the payment rate from the current BASE-ENTRY (using BASE-INDX) into HL-DS-BASE-PMT-RATE. This is how the selected base rate for the service date gets staged for calculations.

```cobol
       3200-GET-BASE-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S BASE RATE                               *
      *----------------------------------------------------------------*
             MOVE BASE-PMT-RATE (BASE-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="918" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the payment rate is zero after the lookup, we set an error code, clear the line, and exit. This is another early exit to avoid processing lines with missing or invalid rates.

```cobol
             IF HL-DS-BASE-PMT-RATE = 0
                MOVE 18 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="928" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After setting the base rate, we handle the add-on rate. For GFTF claims, it's always 1. For non-GFTF, we loop through the add-on rate table to find the right rate for the service date by calling 3300-GET-ADD-ON-PMT-RATE. This keeps the add-on logic consistent with the rest of the rate lookups.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1128" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3300-GET-ADD-ON-PMT-RATE just copies the add-on payment rate from the current ADD-ENTRY (using ADD-INDX) into HL-DS-ADD-ON-PMT-RATE. This is how the selected add-on rate for the service date gets staged for calculations.

```cobol
       3300-GET-ADD-ON-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S ADD-ON RATE                             *
      *----------------------------------------------------------------*
             MOVE ADD-ON-PMT-RATE (ADD-INDX) TO HL-DS-ADD-ON-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="939" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the add-on rate is zero after the lookup, we set an error code, clear the line, and exit. This is another early exit to avoid processing lines with missing or invalid add-on rates.

```cobol
             IF HL-DS-ADD-ON-PMT-RATE = 0
                MOVE 20 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="949" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After handling the add-on rate, we set the GAF. For GFTF claims, it's always 1. For non-GFTF, we need to look up the GAF using the carrier-locality and service date by calling 3400-GET-GAF. This keeps the adjustment logic consistent with the rest of the rate lookups.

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

### Finding the Effective GAF for the Service Date

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Search GAF table for claim's
carrier-locality"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1146:1152"
    
    subgraph loop1["For each GAF entry (1 to 404)"]
        node1 --> node2{"Does entry's carrier-locality = claim's
carrier-locality?"}
        click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1152:1163"
        node2 -->|"No"| node1
        node2 -->|"Yes"| node3["Search for effective GAF rate"]
        click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1163:1164"
    end
    node2 -->|"No match found"| node6["End: No GAF rate applied"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1157:1158"
    
    subgraph loop2["For each matching carrier-locality entry
(until carrier-locality changes or 404)"]
        node3 --> node4{"Is entry's effective date <= service
date?"}
        click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1169:1192"
        node4 -->|"Yes"| node5["Apply GAF rate"]
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1192:1192"
        node4 -->|"No (or next entry)"| node3
    end
    node5 --> node7["End: GAF rate applied"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1192:1192"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which GAF rate, if any, should be applied to a claim line based on the claim's carrier-locality and service date. It ensures that the most recent applicable rate is selected for accurate pricing.

| Rule ID | Category        | Rule Name                | Description                                                                                                                                                                                | Implementation Details                                                                                                                                       |
| ------- | --------------- | ------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | GAF rate format          | The GAF rate applied to the claim line is the value from the selected GAF entry, formatted as a number with 2 integer digits and 3 decimal digits.                                         | GAF rate is a number, 2 integer digits and 3 decimal digits (e.g., 96.123).                                                                                  |
| BR-002  | Decision Making | No GAF match handling    | If no GAF entry matches the claim's carrier-locality, no GAF rate is applied to the claim line.                                                                                            | The GAF table contains up to 404 entries. Carrier-locality is a string of 7 characters.                                                                      |
| BR-003  | Decision Making | Effective date selection | When multiple GAF entries exist for a carrier-locality, the GAF rate effective for the service date is the one with the most recent effective date less than or equal to the service date. | Effective date is a number, 8 digits (YYYYMMDD). Service date is a number, 8 digits (YYYYMMDD). GAF rate is a number, 2 integer digits and 3 decimal digits. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1146" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 3400-GET-GAF, we search the GAF-ENTRY table for the first entry matching the carrier-locality. If found, we save the index and then loop through all matching entries to find the most recent one effective for the service date. If nothing matches, we just exit.

```cobol
       3400-GET-GAF.

      *----------------------------------------------------------------*
      * START GAF TABLE SEARCH AT FIRST RECORD                         *
      *----------------------------------------------------------------*
           SET GAF-INDX TO 1.
           SEARCH GAF-ENTRY VARYING GAF-INDX

      *----------------------------------------------------------------*
      * NO RECORD WITH THE CLAIM'S CARRIER-LOCALITY IS FOUND           *
      *----------------------------------------------------------------*
              AT END
                 GO TO 3400-GET-GAF-EXIT

      *----------------------------------------------------------------*
      * FIRST RECORD WITH THE CLAIM'S CARRIER-LOCALITY IS FOUND        *
      *----------------------------------------------------------------*
              WHEN GAF-CARRIER-LOC (GAF-INDX) = I-CARRIER-LOCALITY
                 SET GAF-INDX2 TO GAF-INDX
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1169" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finding the first matching carrier-locality, we loop through all entries for that locality and call 3410-GET-EFFECTIVE-GAF. This way, we pick the most recent GAF that's valid for the service date.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1186" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3410-GET-EFFECTIVE-GAF checks if the current GAF entry is effective for the service date. If so, it copies the GAF rate into HL-DS-GAF. This way, we always use the latest valid rate for calculations.

```cobol
       3410-GET-EFFECTIVE-GAF.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S GAF IF EFFECTIVE FOR LINE               *
      *----------------------------------------------------------------*
             IF GAF-EFFDATE (GAF-INDX2) <= HL-LINE-SRVC-DATE
                MOVE GAF-RATE (GAF-INDX2) TO HL-DS-GAF.
```

---

</SwmSnippet>

### Final GAF Validation and Early Exit

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is adjustment factor (GAF) zero?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:957:960"
    node1 -->|"Yes"| node2["Mark line as invalid and prepare for
next line"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:958:960"
    node1 -->|"No"| node3["Set line date, payment rate, and
adjustment factor"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:966:968"
    node3 --> node4["Summarize line and initialize for next"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:974:982"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the final validation of the adjustment factor (GAF) for a service line and determines whether the line is processed further or marked invalid. It ensures that only lines with a valid, non-zero GAF are included in subsequent calculations and summaries.

| Rule ID | Category        | Rule Name                                 | Description                                                                                                                                                                | Implementation Details                                                                                                                                                                                                     |
| ------- | --------------- | ----------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Zero adjustment factor invalidation       | If the adjustment factor (GAF) for a service line is zero, the line is marked as invalid, cleared, and no further processing is performed for that line in this context.   | The error code set for invalid lines is 19. The line is cleared by initializing the service line structure. No further output is generated for this line in this context.                                                  |
| BR-002  | Calculation     | Summarize and initialize after valid line | After a valid service line is processed, its information is summarized and the line is initialized to prepare for the next input line.                                     | The day summary table is updated with the current line's information. The service line structure is then cleared to prepare for the next line. No specific output format is defined for the summary table in this section. |
| BR-003  | Writing Output  | Populate rate detail for valid line       | If the adjustment factor (GAF) is non-zero, the service line's date, payment rate, and adjustment factor are copied into the rate detail structure for further processing. | The rate detail structure includes: effective date (8-digit number), payment rate (7-digit number with 2 decimal places), and adjustment factor (5-digit number with 4 decimal places).                                    |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="957" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3000-VALIDATE-LINE, if the GAF is zero after the lookup, we set an error code, clear the line, and exit. This is the last early exit before we move on to populating the rate detail structure.

```cobol
             IF HL-DS-GAF = 0
                MOVE 19 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="966" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we copy the service date, base rate, and GAF into the rate detail structure. This sets up the data for later steps like audit logging or payment calculation.

```cobol
             MOVE HL-LINE-SRVC-DATE TO W-RATE-EFF-DATE.
             MOVE HL-DS-BASE-PMT-RATE TO W-RATE-AMOUNT.
             MOVE HL-DS-GAF TO W-RATE-ADJ-FACTOR.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="974" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the validation and rate lookups, we update the day summary table with the line's info. This keeps the summary data current for each service date, which is needed for later claim-level logic.

```cobol
             PERFORM 3500-LOAD-DAY-SUMMARY-TBL
                THRU 3500-LOAD-DAY-SUMMARY-TBL-EXIT.


      *----------------------------------------------------------------*
      *  INITIALIZE LINE RECORD IN WORKING STORAGE HOLD AREA           *
      *  TO PREPARE FOR THE NEXT LINE                                  *
      *----------------------------------------------------------------*
             INITIALIZE HL-SERVICE-LINE.
```

---

</SwmSnippet>

## Adding or Updating Day Summary Records

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Search for existing day summary record"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1218:1219"
    node1 --> node2["Initialize day summary record
(HL-DAY-SUMMARY)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1224:1224"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the presence of day summary records for each service date, ensuring that the summary table is kept current by either updating existing records or initializing new ones as needed.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                                                              | Implementation Details                                                                                                                               |
| ------- | --------------- | --------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Day summary record search         | A search for an existing day summary record is triggered for the current line's service date. If a matching record is found, it is prepared for update; if not, the process continues to initialization. | The search is based on the service date. No specific output format or constants are referenced in this section.                                      |
| BR-002  | Decision Making | Initialize new day summary record | If no existing day summary record is found for the service date, a new day summary record is initialized to hold summary data for that date.                                                             | The initialized record is prepared to hold summary data for the service date. No specific output format or constants are referenced in this section. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1213" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3500-LOAD-DAY-SUMMARY-TBL starts by searching for an existing day summary record for the line's service date. If found, we update it; if not, we initialize a new one. This keeps the summary table clean and up to date.

```cobol
       3500-LOAD-DAY-SUMMARY-TBL.

      *----------------------------------------------------------------*
      * ADD OR UPDATE DAY SUMMARY RECORD FOR LINE'S DATE OF SERVICE    *
      *----------------------------------------------------------------*
             PERFORM 3510-SEARCH-DAY-SUM-TBL
                THRU 3510-SEARCH-DAY-SUM-TBL-EXIT.

      *----------------------------------------------------------------*
      * INITIALIZE DAY SUMMARY HOLD RECORD                             *
      *----------------------------------------------------------------*
             INITIALIZE HL-DAY-SUMMARY.
```

---

</SwmSnippet>

## Finding or Adding a Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each entry in day summary table"]
        node1["Start searching day summary table"]
        click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1236:1248"
        node1 --> node4{"Does entry date match service line
date?"}
        click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1256:1258"
        node4 -->|"No match"| node2["Inserting and Sorting a New Day Summary Entry"]
        
        node4 -->|"Match"| node3["Accumulating Charges and Setting Day Flags"]
        
    end
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node2 goToHeading "Inserting and Sorting a New Day Summary Entry"
node2:::HeadingStyle
click node3 goToHeading "Accumulating Charges and Setting Day Flags"
node3:::HeadingStyle
```

This section ensures that each service date is represented in the day summary table, either by finding an existing entry or by adding a new one if necessary. It is a foundational step for accurate daily charge and flag accumulation.

| Rule ID | Category        | Rule Name                                    | Description                                                                                              | Implementation Details                                                                              |
| ------- | --------------- | -------------------------------------------- | -------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Add new day summary entry for unmatched date | A new day summary entry is added for a service date if no existing entry in the table matches that date. | The day summary table can hold up to 450 entries. The date is an 8-digit number (format: YYYYMMDD). |
| BR-002  | Decision Making | Day summary entry match by date              | A day summary entry is considered a match if its date is equal to the service line date.                 | The date is an 8-digit number (format: YYYYMMDD).                                                   |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1236" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 3510-SEARCH-DAY-SUM-TBL, we loop through the day summary table to find an entry matching the service date. If we hit the end without a match, we add a new entry for that date.

```cobol
       3510-SEARCH-DAY-SUM-TBL.

      *----------------------------------------------------------------*
      * SEARCH DAY SUMMARY TABLE STARTING AT ENTRY #1                  *
      *----------------------------------------------------------------*
             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

      *----------------------------------------------------------------*
      * IF THE SERVICE LINE'S DATE IS NOT ALREADY IN THE TABLE,        *
      * ADD A NEW RECORD FOR THAT DAY                                  *
      *----------------------------------------------------------------*
                AT END
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1249" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If we don't find a matching date in the summary table, we call 3520-ADD-ENTRY to add a new record for the service date. This way, every date gets tracked.

```cobol
                   PERFORM 3520-ADD-ENTRY
                      THRU 3520-ADD-ENTRY-EXIT
```

---

</SwmSnippet>

### Inserting and Sorting a New Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Increase table size for new entry"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1275:1275"
    node1 --> node2["Initialize new entry"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1280:1281"
    node2 --> node3["Move service date to new entry"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1297:1297"
    node3 --> node4["Stage entry in correct position"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1288:1292"
    
    subgraph loop1["Stage entry until correct position found"]
        node4 --> node5{"Is entry at start OR service date >=
previous entry's date?"}
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1290:1292"
        node5 -->|"No"| node6["Move entry up"]
        click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1341:1343"
        node6 --> node4
        node5 -->|"Yes"| node7["Update flags and charges for new entry"]
        click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1302:1303"
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the insertion of a new day summary entry, ensuring the table remains sorted by service date and that the new entry is properly initialized for downstream claim-level processing.

| Rule ID | Category                        | Rule Name                                         | Description                                                                                                                              | Implementation Details                                                                                                                            |
| ------- | ------------------------------- | ------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation                     | Increase summary table size                       | When a new day summary entry is added, the total number of entries in the summary table is increased by one.                             | The table can hold up to 450 entries. The entry count is incremented by 1 for each new entry.                                                     |
| BR-002  | Calculation                     | Maintain sorted order by service date             | Each new day summary entry is inserted into the table in order by service date, so that the table remains sorted by date.                | Entries are sorted in ascending order by service date (8-digit number).                                                                           |
| BR-003  | Calculation                     | Initialize new summary entry                      | The new day summary entry is initialized so that all its fields are cleared before being populated with data.                            | All fields in the new entry are set to their default (blank or zero) values before use.                                                           |
| BR-004  | Calculation                     | Set service date for new entry                    | The service date for the new day summary entry is set to the service date of the current line being processed.                           | The service date is an 8-digit number copied from the current line's service date.                                                                |
| BR-005  | Invoking a Service or a Process | Update flags and accumulate charges for new entry | After inserting and sorting the new entry, the system updates all flags and accumulates charges for that day using the line information. | Flags and charge totals are updated based on the line-level information for the day. The details of the update are handled in a separate process. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1270" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 3520-ADD-ENTRY, we bump up the entry count, set the index to the new slot, and clear it out. This preps the table for a fresh summary record.

```cobol
       3520-ADD-ENTRY.

      *----------------------------------------------------------------*
      * INCREASE THE TOTAL NUMBER OF TABLE RECORDS FOR NEW ENTRY       *
      *----------------------------------------------------------------*
             ADD 1 TO W-DAY-SUM-MAX.

      *----------------------------------------------------------------*
      * MOVE TO THE NEW ENTRY POSITION (EMPTY RECORD)                  *
      *----------------------------------------------------------------*
             SET W-DS-INDX TO W-DAY-SUM-MAX.
             INITIALIZE W-DAY-SUM-ENTRY (W-DS-INDX).
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1288" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After adding a new entry, we call 3540-STAGE-ENTRY to shift it up the table until it's in the right spot by date. This keeps the summary table sorted.

```cobol
             PERFORM 3540-STAGE-ENTRY
                THRU 3540-STAGE-ENTRY-EXIT
                  UNTIL W-DS-INDX = 1 OR
                     HL-LINE-SRVC-DATE NOT <
                       W-DS-DATE (W-DS-INDX - 1).
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1339" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

3540-STAGE-ENTRY shifts the previous entry up one slot and moves the index down. This is how we keep the table sorted when inserting a new date.

```cobol
       3540-STAGE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX - 1) TO
                  W-DAY-SUM-ENTRY (W-DS-INDX).
             SET  W-DS-INDX DOWN BY 1.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1297" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After sorting the new entry in 3520-ADD-ENTRY, we set the service date and then update all the flags and charge totals for that day by calling 3550-UPDATE-FLAGS-CHARGES. This preps the entry for later claim-level logic.

```cobol
             MOVE HL-LINE-SRVC-DATE TO HL-DS-DATE.

      *----------------------------------------------------------------*
      * SET DAY'S FLAGS AND ACCUMULATE CHARGES USING LINE INFO.        *
      *----------------------------------------------------------------*
             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

### Accumulating Charges and Setting Day Flags

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Update flags and charges for
visit line"] --> node2{"Is medical visit line?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1357:1362"
    node2 -->|"Yes"| node3["Add to medical charges"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1362:1366"
    node3 --> node4{"Is paid line?"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1363:1365"
    node4 -->|"Yes"| node5["Mark medical paid line present"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1366:1367"
    node4 -->|"No"| node7{"Is mental health visit line?"}
    node2 -->|"No"| node7
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:1372:1376"
    node7 -->|"Yes"| node8["Add to mental charges"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:1373:1375"
    node8 --> node9{"Is paid line?"}
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:1376:1377"
    node9 -->|"Yes"| node10["Mark mental paid line present"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:1377:1377"
    node9 -->|"No"| node11{"Is MOD59 visit line?"}
    node7 -->|"No"| node11
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:1382:1386"
    node11 -->|"Yes"| node12["Add to MOD59 charges"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:1383:1385"
    node12 --> node13{"Is paid line?"}
    click node13 openCode "track-b/FQHCCAL-ENHANCED.cbl:1386:1387"
    node13 -->|"Yes"| node14["Mark MOD59 paid line present"]
    click node14 openCode "track-b/FQHCCAL-ENHANCED.cbl:1387:1387"
    node13 -->|"No"| node15{"Is package encounter with no additional
payment?"}
    node11 -->|"No"| node15
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:1392:1393"
    node15 -->|"Yes"| node16["Mark other package line present"]
    click node16 openCode "track-b/FQHCCAL-ENHANCED.cbl:1393:1393"
    node15 -->|"No"| node17{"Is preventive package with no additional
payment?"}
    click node17 openCode "track-b/FQHCCAL-ENHANCED.cbl:1398:1402"
    node17 -->|"Yes"| node18["Mark preventive line present and add to
preventive charges"]
    click node18 openCode "track-b/FQHCCAL-ENHANCED.cbl:1399:1402"
    node17 -->|"No"| node19["Move summary record to day summary table"]
    click node19 openCode "track-b/FQHCCAL-ENHANCED.cbl:1407:1407"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section updates daily summary accumulators and flags based on the type and payment status of each visit line. It ensures that charges and presence indicators are correctly tracked for each visit type and payment scenario.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                             | Implementation Details                                                                                                                                                                                                                                                                              |
| ------- | --------------- | -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Medical visit accumulation       | Add the covered charges for a medical visit line to the medical charges total for the day. If the line is paid, mark the medical paid line flag as present.                             | A medical line is defined by line type code '01'. The medical charges total is a numeric field with two decimal places. The paid flag is set if the payment indicator is '10', '13', or '14'. The medical paid line flag is a single-character field set to 'Y' when present.                       |
| BR-002  | Calculation     | Mental health visit accumulation | Add the covered charges for a mental health visit line to the mental charges total for the day. If the line is paid, mark the mental paid line flag as present.                         | A mental health line is defined by line type code '02'. The mental charges total is a numeric field with two decimal places. The paid flag is set if the payment indicator is '10', '13', or '14'. The mental paid line flag is a single-character field set to 'Y' when present.                   |
| BR-003  | Calculation     | MOD59 visit accumulation         | Add the covered charges for a MOD59 visit line to the MOD59 charges total for the day. If the line is paid, mark the MOD59 paid line flag as present.                                   | A MOD59 line is defined by line type code '03'. The MOD59 charges total is a numeric field with two decimal places. The paid flag is set if the payment indicator is '10', '13', or '14'. The MOD59 paid line flag is a single-character field set to 'Y' when present.                             |
| BR-004  | Calculation     | Preventive package accumulation  | If the visit line is a preventive package with no additional payment, mark the preventive line flag as present and add the covered charges to the preventive charges total for the day. | A preventive package is defined by package flag '6'. No additional payment is defined by payment indicator '12'. The preventive charges total is a numeric field with two decimal places. The preventive line flag is a single-character field set to 'Y' when present.                             |
| BR-005  | Decision Making | Other package encounter flag     | If the visit line is a package encounter with no additional payment, mark the other package line flag as present for the day.                                                           | A package encounter is defined by package flag '5'. No additional payment is defined by payment indicator '12'. The other package line flag is a single-character field set to 'Y' when present.                                                                                                    |
| BR-006  | Writing Output  | Update day summary record        | After processing each visit line, update the day summary table with the current day's accumulated charges and flags.                                                                    | The day summary record includes fields for date (8-digit number), base payment rate (7-digit number with 2 decimals), geographic adjustment factor (5-digit number with 3 decimals), add-on payment rate (6-digit number with 4 decimals), and totals/flags for each visit type as described above. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1357" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 3550-UPDATE-FLAGS-CHARGES, we add the covered charges for medical lines to the medical total and set the paid flag if needed. Same logic applies for other line types in the next blocks.

```cobol
       3550-UPDATE-FLAGS-CHARGES.

      *----------------------------------------------------------------*
      * MEDICAL VISIT LINE                                             *
      *----------------------------------------------------------------*
             IF MEDICAL-LINE
                COMPUTE HL-DS-TOT-MEDICAL-CHRGS =
                        HL-DS-TOT-MEDICAL-CHRGS +
                        HL-COV-CHARGES
                IF PAID-LINE
                   SET MEDICAL-PAID-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1372" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we do the same thing for mental health lines—add charges to the mental total and set the paid flag if needed. Each line type gets its own accumulator and flag.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1382" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Same pattern for mod59 lines—add charges to the mod59 total and set the paid flag if needed. Keeps everything tracked by type.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1392" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line is a package encounter with no extra payment, we set the other package line flag. This helps later when deciding how to pay the claim.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-ENCOUNTER
                SET OTHER-PKG-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1398" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After handling preventive lines, we write the updated day summary record from the hold area back to the table. This finalizes all the charge and flag updates for the day.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-PREVENTIVE
                SET PREVENTIVE-LINE-PRESENT TO TRUE
                COMPUTE HL-DS-TOT-PREVENTIVE-CHRGS =
                        HL-DS-TOT-PREVENTIVE-CHRGS +
                        HL-COV-CHARGES.

      *----------------------------------------------------------------*
      * MOVE DAY SUMMARY RECORD IN HOLD AREA TO DAY SUMMARY TABLE      *
      *----------------------------------------------------------------*
             MOVE HL-DAY-SUMMARY TO W-DAY-SUM-ENTRY (W-DS-INDX).
```

---

</SwmSnippet>

### Updating an Existing Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Does day summary entry date match
current service date?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1256:1258"
    node1 -->|"Yes"| node2["Move existing day summary record to hold
area"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1320:1320"
    node2 --> node3["Update day summary flags and charges
using line information"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1325:1326"
    node1 -->|"No"| node1
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section updates an existing day summary entry when a line's service date matches an entry in the summary table. It ensures that daily summaries reflect the latest processed information for each date.

| Rule ID | Category        | Rule Name                               | Description                                                                                                                              | Implementation Details                                                                                                                                                    |
| ------- | --------------- | --------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Update flags and charges with line info | The day's flags and accumulated charges are updated using the latest line information after the summary entry is moved to the hold area. | Flags and charges are recalculated based on current line information. The update covers all relevant fields in the summary entry, such as charge totals and status flags. |
| BR-002  | Decision Making | Update on date match                    | When a day summary entry's date matches the current service date, the system updates the existing summary entry for that date.           | The date is an 8-digit number. The update applies only to the entry with the matching date in this context.                                                               |
| BR-003  | Technical Step  | Preserve existing summary before update | Before updating, the existing day summary entry is moved to a hold area to preserve its current state during modification.               | The entire summary entry is copied to a hold area. The format includes all fields defined in the summary entry structure.                                                 |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1256" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3510-SEARCH-DAY-SUM-TBL, if we find a matching date, we call 3530-UPDATE-ENTRY to update the existing summary record for that day. This keeps the table clean and accurate.

```cobol
                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   PERFORM 3530-UPDATE-ENTRY
                      THRU 3530-UPDATE-ENTRY-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1315" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 3530-UPDATE-ENTRY, we copy the existing summary entry to a hold area, update all the flags and charge totals for the day, and then write it back. This keeps the summary accurate for each date.

```cobol
       3530-UPDATE-ENTRY.

      *----------------------------------------------------------------*
      * MOVE EXISTING DAY SUMMARY RECORD TO HOLD AREA                  *
      *----------------------------------------------------------------*
             MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO HL-DAY-SUMMARY.

      *----------------------------------------------------------------*
      * SET DAY'S FLAGS AND ACCUMULATE CHARGES USING LINE INFO.        *
      *----------------------------------------------------------------*
             PERFORM 3550-UPDATE-FLAGS-CHARGES
                THRU 3550-UPDATE-FLAGS-CHARGES-EXIT.
```

---

</SwmSnippet>

## Assigning the Claim-Level GAF

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Set geographic adjustment factor for
claim"] --> node2{"Are there day summaries to process?
(W-DAY-SUM-MAX > 0)"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:771:772"
    node2 -->|"Yes"| node3["Process service lines"]
    node2 -->|"No"| node4["Finalize claim output"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:785:785"
    subgraph loop1["For each service line in claim (LN-SUB =
1 to I-SRVC-LINE-CNT)"]
        node3 --> node5["Process line pricing"]
        click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:786:789"
        node5 --> node3
    end
    node3 --> node4["Finalize claim output"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:798:799"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section assigns the claim-level Geographic Adjustment Factor (GAF) based on the last day summary entry and processes each service line for payment, finalizing the claim output.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                 | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                                |
| ------- | --------------- | --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Claim-level GAF assignment        | The claim-level Geographic Adjustment Factor is set to the value from the last day summary entry. This value is used for all subsequent claim calculations. | The GAF value is a number with up to 5 digits, formatted as 9(01)V9(04) in the output record. The value is sourced from the last entry in the day summary table.                                                                                                                                                                                                                                                      |
| BR-002  | Decision Making | Service line processing condition | Service lines are processed for payment only if there is at least one day summary entry.                                                                    | Service lines are processed in sequence from 1 to the total number of service lines. No processing occurs if there are no day summary entries.                                                                                                                                                                                                                                                                        |
| BR-003  | Writing Output  | Finalize claim output             | After processing service lines, the claim-level output is finalized by moving claim-level data to the output record.                                        | Claim-level output includes the GAF and payment data. The output record format includes fields for calculation version (string, 7 characters), total claim payment (number, 11 digits with 2 decimals), total claim coinsurance (number, 11 digits with 2 decimals), GAF (number, 5 digits with 4 decimals), claim return code (number, 2 digits), and total claim reimbursement (number, 11 digits with 2 decimals). |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="771" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Just returned from 3000-VALIDATE-LINE in 2000-PROCESS-CLAIM. Now we grab the GAF from the last day summary entry and set it as the claim-level GAF. This value is used for the rest of the claim calculations.

```cobol
             SET W-DS-INDX TO W-DAY-SUM-MAX.
             MOVE W-DS-GAF (W-DS-INDX) TO HC-GEO-ADJ-FACT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="785" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finishing validation and summary building in 2000-PROCESS-CLAIM, we move on to processing each line for payment and output by calling 4000-PROCESS-LINE. This is where the actual payment logic happens.

```cobol
             IF W-DAY-SUM-MAX > 0
                PERFORM 4000-PROCESS-LINE
                   THRU 4000-PROCESS-LINE-EXIT
                     VARYING LN-SUB FROM 1 BY 1
                       UNTIL LN-SUB > I-SRVC-LINE-CNT.


      *---------------------------------------------------------------*
      *                                                               *
      *   STEP 3 - MOVE CLAIM LEVEL DATA TO OUTPUT RECORD             *
      *   ------                                                      *
      *                                                               *
      *---------------------------------------------------------------*
             PERFORM 5000-END-PRICE-RTN
                THRU 5000-END-PRICE-RTN-EXIT.
```

---

</SwmSnippet>

## Processing Each Service Line for Payment and Output

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line eligible for processing?
(O-LITEM-RETURN-CODE < 10)"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1533:1534"
    node1 -->|"No"| node6["Line not processed (denied or invalid)"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1534:1534"
    node1 -->|"Yes"| node2{"Line not paid or Telehealth?
(HL-PYMT-IND = '11' or ' 2')"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1546:1547"
    node2 -->|"Yes"| node6
    node2 -->|"No"| node3{"No additional payment and
package/preventive? (HL-PYMT-IND = '12'
and HL-PKG-FLAG = '5' or '6')"}
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1553:1554"
    node3 -->|"Yes"| node6
    node3 -->|"No"| node4{"Paid line? (HL-PYMT-IND in '10', '13',
'14')"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1561:1562"
    node4 -->|"Yes"| node5["Adjusting Coinsurance for Preventive Charges"]
    
    node4 -->|"No"| node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "Calculating Line Payment Amounts"
node5:::HeadingStyle
click node5 goToHeading "Calculating Coinsurance and Reimbursement"
node5:::HeadingStyle
click node5 goToHeading "Adjusting Coinsurance for Mixed Preventive Days"
node5:::HeadingStyle
click node5 goToHeading "Adjusting Coinsurance for Preventive Charges"
node5:::HeadingStyle
```

This section determines whether each service line in a claim is eligible for payment, flags lines for reporting or denial, and performs payment calculations for eligible lines. It ensures only valid, payable lines are processed for output, and applies business rules for special cases such as telehealth and packaged services.

| Rule ID | Category        | Rule Name                                   | Description                                                                                                                                                                                                                                           | Implementation Details                                                                                                             |
| ------- | --------------- | ------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Payment and output for eligible lines       | For eligible paid lines with a matching day summary, payment, coinsurance, and claim total calculations are performed. The results are then moved to the output record for the service line.                                                          | Payment, coinsurance, and claim total calculations are performed in sequence. Output is updated with the processed line's results. |
| BR-002  | Decision Making | Line eligibility by return code             | A service line is excluded from payment and output processing if its return code is 10 or higher. Such lines are not considered for further payment logic or output.                                                                                  | Return code threshold is 10. Lines with return code >= 10 are not processed further for payment or output.                         |
| BR-003  | Decision Making | Informational line flagging                 | A service line is flagged as informational (not paid) if its payment indicator is '11' (not paid) or ' 2' (telehealth). The return code is set to 08 for reporting purposes.                                                                          | Payment indicators: '11' (not paid), ' 2' (telehealth). Return code set to 08 for informational lines.                             |
| BR-004  | Decision Making | Packaged encounter/preventive flagging      | A service line is flagged as a non-paid packaged encounter or preventive service if its payment indicator is '12' and its package flag is '5' or '6'. The return code is set to 09 for output.                                                        | Payment indicator: '12'. Package flags: '5' (encounter), '6' (preventive). Return code set to 09 for these lines.                  |
| BR-005  | Decision Making | Paid line eligibility and day summary match | A service line is eligible for payment calculation only if its payment indicator is '10', '13', or '14', and a matching day summary record exists for the service date. If no matching day summary is found, payment is not calculated for this line. | Payment indicators: '10', '13', '14'. Payment is only calculated if a day summary record for the service date is found.            |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1527" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4000-PROCESS-LINE`, we check the line return code for the current service line. If it's 10 or higher, we bail out immediately—no payment logic, no output, nothing. This filters out lines that are already known to be invalid or not payable.

```cobol
       4000-PROCESS-LINE.

      *----------------------------------------------------------------*
      * LINE RETURN CODE INDICATES LINE SHOULD NOT BE PROCESSED: STOP  *
      *   (NON-COVERED/MA PLAN AMT ZERO/IOCE FLAG VALUE INVALID)       *
      *----------------------------------------------------------------*
             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10
                GO TO 4000-PROCESS-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1540" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After passing the return code check, we move the input service line to HL-SERVICE-LINE. This lets us work on the line without subscripts and keeps the input untouched.

```cobol
             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1546" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we set the return code to 08 if the line is informational (not paid or telehealth). This flags the line as not payable but still present for reporting.

```cobol
             IF NOT-PAID OR TELEHEALTH
                MOVE 08 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1553" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line is a packaged encounter or preventive service with no extra payment, we set the return code to 09. This flags it as a non-paid packaged line for output.

```cobol
             IF NO-ADDTNL-PYMT AND (PKG-ENCOUNTER OR PKG-PREVENTIVE)
                MOVE 09 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1561" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For paid lines, we first call 4100-GET-DAY-SUM-REC to grab the day summary for the service date. If we find it, we go on to payment, coinsurance, and claim total calculations. If not, we skip the rest.

```cobol
             IF PAID-LINE
                PERFORM 4100-GET-DAY-SUM-REC
                   THRU 4100-GET-DAY-SUM-REC-EXIT
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1600" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4100-GET-DAY-SUM-REC` loops through the day summary table to find a record matching the service line date. If it finds one, it copies it to HL-DAY-SUMMARY for use in payment logic. If not, it exits—no payment for this line.

```cobol
       4100-GET-DAY-SUM-REC.

      *----------------------------------------------------------------*
      * SEARCH DAY SUMMARY TABLE STARTING AT ENTRY #1                  *
      *----------------------------------------------------------------*
             SET W-DS-INDX TO 1.
             SEARCH W-DAY-SUM-ENTRY VARYING W-DS-INDX

      *----------------------------------------------------------------*
      * IF THE SERVICE LINE'S DATE IS NOT FOUND IN THE TABLE, LINE     *
      * PAYMENT CANNOT BE CALCULATED                                   *
      *----------------------------------------------------------------*
                AT END
                   GO TO 4100-GET-DAY-SUM-REC-EXIT

      *----------------------------------------------------------------*
      * IF THE SERVICE LINE'S DATE IS FOUND IN THE TABLE, MOVE THE     *
      * DAY RECORD TO THE HOLD AREA                                    *
      *----------------------------------------------------------------*
                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   MOVE W-DAY-SUM-ENTRY (W-DS-INDX) TO
                   HL-DAY-SUMMARY.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1565" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4000-PROCESS-LINE, after getting the day summary, we only run payment, coinsurance, and claim total logic if HL-DS-DATE isn't zero. Then we move the processed line to output and clear the hold area for the next line.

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

      *----------------------------------------------------------------*
      *  MOVE LINE HOLD VARIABLE VALUES TO LINE OUTPUT RECORD          *
      *----------------------------------------------------------------*
             MOVE HL-LINE-O TO O-LINE-LEVEL-OUTPUT (LN-SUB).

      *----------------------------------------------------------------*
      *  INITIALIZE ALL LINE VARIABLES IN WORKING STORAGE HOLD AREA    *
      *  TO PREPARE FOR THE NEXT LINE                                  *
      *----------------------------------------------------------------*
             INITIALIZE HOLD-LINE-LEVEL-ITEMS.
```

---

</SwmSnippet>

### Calculating Line Payment Amounts

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"What is the payment type?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1639:1647"
    node1 -->|"Encounter"| node2["Calculate payment rate: base rate ×
adjustment factor"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1640:1641"
    node1 -->|"GFTF"| node3["Calculate payment rate: base rate ×
adjustment factor"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1640:1641"
    node1 -->|"With Add-on"| node4["Calculate pre add-on rate and apply
add-on"]
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1648:1653"
    node2 --> node5{"Is override flag on and rate above
threshold?"}
    node3 --> node5
    node4 --> node5
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1661:1665"
    node5 -->|"Yes"| node6["Cap payment rate at threshold"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1663:1663"
    node5 -->|"No"| node7["Continue with calculated rate"]
    node6 --> node8{"Is Medicare Advantage claim and revenue
code?"}
    node7 --> node8
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:1715:1733"
    node8 -->|"Yes, rate > plan amount"| node9["Supplemental payment: rate minus plan
amount"]
    click node9 openCode "track-b/FQHCCAL-ENHANCED.cbl:1721:1722"
    node8 -->|"Yes, rate <= plan amount"| node10["No supplemental payment"]
    click node10 openCode "track-b/FQHCCAL-ENHANCED.cbl:1729:1730"
    node8 -->|"No"| node11{"Is line type medical, mental, or MOD59?"}
    click node11 openCode "track-b/FQHCCAL-ENHANCED.cbl:1740:1772"
    node11 -->|"Medical, charges < rate"| node12["Set payment to medical charges"]
    click node12 openCode "track-b/FQHCCAL-ENHANCED.cbl:1742:1742"
    node11 -->|"Mental, charges < rate"| node13["Set payment to mental charges"]
    click node13 openCode "track-b/FQHCCAL-ENHANCED.cbl:1755:1755"
    node11 -->|"MOD59, charges < rate"| node14["Set payment to MOD59 charges"]
    click node14 openCode "track-b/FQHCCAL-ENHANCED.cbl:1768:1768"
    node11 -->|"Otherwise"| node15["Set payment to calculated rate"]
    click node15 openCode "track-b/FQHCCAL-ENHANCED.cbl:1744:1744"
    node9 --> node16["Assign return code"]
    node10 --> node16
    node12 --> node16
    node13 --> node16
    node14 --> node16
    node15 --> node16
    node16["Assign return code based on payment type
and result"]
    click node16 openCode "track-b/FQHCCAL-ENHANCED.cbl:1786:1811"
    node3 --> node17{"Is GFTF uplift needed?"}
    click node17 openCode "track-b/FQHCCAL-ENHANCED.cbl:1676:1683"
    node17 -->|"Yes"| node18["Increase rate by 15% and set return code"]
    click node18 openCode "track-b/FQHCCAL-ENHANCED.cbl:1679:1682"
    node17 -->|"No"| node16
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment amount for a claim service line, applying business rules for rate calculation, add-ons, caps, supplemental payments, and result coding based on line and claim characteristics.

| Rule ID | Category        | Rule Name                  | Description                                                                                                                                                                                                                   | Implementation Details                                                                                                                                |
| ------- | --------------- | -------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Base rate calculation      | For regular paid or GFTF lines, the payment rate is calculated as the base rate multiplied by the geographic adjustment factor.                                                                                               | The base rate and adjustment factor are numeric values; the result is rounded as per business requirements.                                           |
| BR-002  | Calculation     | Add-on payment calculation | For lines with an add-on, the payment rate is first calculated as base rate times adjustment factor, then multiplied by the add-on rate. The add-on payment is the difference between the pre add-on rate and the final rate. | The add-on rate is a numeric multiplier. The add-on payment is the difference between the pre add-on and final rates.                                 |
| BR-003  | Decision Making | Payment rate cap           | If the override flag is enabled and the payment rate exceeds the threshold, the payment rate is capped at the threshold value of 250.00.                                                                                      | Threshold value is 250.00. The capped rate is a numeric value.                                                                                        |
| BR-004  | Decision Making | MA supplemental payment    | For Medicare Advantage (MA) claims with the specified revenue code, if the payment rate exceeds the MA plan amount, a supplemental payment equal to the difference is made. Otherwise, no supplemental payment is made.       | Supplemental payment is numeric and equals payment rate minus MA plan amount. If not, payment is zero.                                                |
| BR-005  | Decision Making | Lesser of charges or rate  | For medical, mental, or MOD59 lines, the payment is the lesser of the calculated payment rate or the total charges for that line type.                                                                                        | Payment is numeric and equals the lower of the calculated rate or the total charges for the line type.                                                |
| BR-006  | Writing Output  | Return code assignment     | After payment is determined, a return code is assigned to indicate whether payment was made at the calculated rate, with add-on, or based on charges. If charges are used, the add-on payment is set to zero.                 | Return codes: 01 (PPS rate), 02 (charges used), 05 (PPS with add-on), 21 (GFTF PPS), 22 (GFTF charges). Add-on payment is zeroed if charges are used. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1634" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4200-CALC-LINE-PYMT`, we start by calculating the PPS rate. If it's a regular paid or GFTF line, it's just base rate times GAF. If it's an add-on, we do the base\*GAF first, then apply the add-on rate and track the add-on payment.

```cobol
       4200-CALC-LINE-PYMT.

      *----------------------------------------------------------------*
      * CALCULATE PPS RATE FOR LINE WITH NO ADD-ON PAYMENT             *
      *----------------------------------------------------------------*
             IF PAID-ENCOUNTER OR PAID-GFTF
                COMPUTE HL-PPS-RATE ROUNDED =
                        HL-DS-BASE-PMT-RATE * HL-DS-GAF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1647" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on lines, we first get the base PPS rate, then multiply by the add-on rate, and the difference is the add-on payment. This is how we handle lines that qualify for extra payment.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1661" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the override flag is on and the PPS rate is above the threshold, we cap it at the threshold. This keeps the payment from going over the allowed max.

```cobol
             IF FQHC-CALC-OVERRIDE-ON
                IF HL-PPS-RATE > FQHC-CALC-THRESHOLD
                   MOVE FQHC-CALC-THRESHOLD TO HL-PPS-RATE
                END-IF
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1676" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

There's a branch here for a 15% GFTF bump, but it's dead code—the condition can't happen, so this never runs.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1715" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For MA plan lines, if the PPS rate is more than the MA plan amount, we pay the difference. Otherwise, payment is zero and we set the return code accordingly.

```cobol
             IF MA-CLAIM AND MA-CLAIM-REV

      *----------------------------------------------------------------*
      *   SUPPLEMENTAL/WRAP AROUND PAYMENT MADE                        *
      *----------------------------------------------------------------*
                IF HL-PPS-RATE > I-MA-PLAN-AMT
                   COMPUTE HL-LITEM-PYMT =
                           HL-PPS-RATE - I-MA-PLAN-AMT
                   MOVE 06 TO HL-LITEM-RETURN-CODE

      *----------------------------------------------------------------*
      *   NO SUPPLEMENTAL/WRAP AROUND PAYMENT MADE                     *
      *----------------------------------------------------------------*
                ELSE
                   MOVE 0  TO HL-LITEM-PYMT
                   MOVE 07 TO HL-LITEM-RETURN-CODE
                END-IF
                GO TO 4200-CALC-LINE-PYMT-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1740" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For medical lines, we pay the lower of the PPS rate or the day's medical charges. No overpayment.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1753" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Same deal for mental lines—pay the lesser of PPS rate or mental charges.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1766" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For MOD59 lines, same logic—pay the lesser of PPS rate or MOD59 charges.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1786" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After payment is set, we assign a return code to show if it was PPS, add-on, or charges. If charges are used, add-on payment is zeroed out.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1795" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on lines, code 05 means we paid PPS with add-on, code 02 means we used charges instead and zeroed the add-on payment.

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

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1804" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GFTF lines, code 21 means we paid PPS, code 22 means we used charges and zeroed the add-on payment.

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
    node1{"Is this an MA claim with MA revenue
code?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1874:1878"
    node1 -->|"Yes"| node2["Coinsurance waived, reimbursement equals
payment"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1875:1876"
    node1 -->|"No"| node3["Handling Mixed Preventive and Other Package Lines"]
    

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Handling Mixed Preventive and Other Package Lines"
node3:::HeadingStyle
```

This section determines how coinsurance and reimbursement are calculated for each claim line, based on plan type and service mix. It ensures that MA plan lines are handled according to policy, and that preventive services are treated distinctly from standard package lines.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                                                     | Implementation Details                                                                                                                      |
| ------- | --------------- | ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Standard coinsurance calculation    | If there are no preventive service lines present for the day, standard coinsurance is calculated as 20% of the payment amount, rounded to the nearest cent.                     | Coinsurance rate is 20%. Coinsurance is calculated as 20% of the payment amount, rounded to the nearest cent.                               |
| BR-002  | Decision Making | MA plan coinsurance waiver          | For claim lines that are part of an MA plan and have the MA revenue code, coinsurance is set to zero and reimbursement is set equal to the payment amount.                      | MA revenue code is '0519'. Coinsurance is set to 0. Reimbursement is set to the payment amount for the line.                                |
| BR-003  | Decision Making | All-preventive coinsurance handling | If all lines for the day are preventive services and there are no other package lines, the all-preventive routine is used to set coinsurance and adjust return codes as needed. | Coinsurance and return code handling are delegated to the all-preventive routine. The specific output format is determined by that routine. |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1869" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4300-CALC-COIN-REIM`, if it's an MA plan line, we just set coinsurance to zero and reimbursement to the payment, then exit. Otherwise, we branch based on preventive service flags to pick the right coinsurance logic.

```cobol
       4300-CALC-COIN-REIM.

      *----------------------------------------------------------------*
      * MA PLAN CLAIM LINE                                             *
      *----------------------------------------------------------------*
             IF MA-CLAIM AND MA-CLAIM-REV
                MOVE 0 TO HL-LITEM-COIN
                MOVE HL-LITEM-PYMT TO HL-LITEM-REIM
                GO TO 4300-CALC-COIN-REIM-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1884" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If there are no preventive lines for the day, we call the standard coinsurance calculation. That's the default path.

```cobol
             IF NOT PREVENTIVE-LINE-PRESENT
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1930" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4320-STANDARD-COIN` just multiplies the payment by 20% and rounds it. That's the coinsurance for the line.

```cobol
       4320-STANDARD-COIN.

             COMPUTE HL-LITEM-COIN ROUNDED =
                     HL-LITEM-PYMT * W-COIN-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1893" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the day is all preventive lines (no other package lines), we call the all-preventive routine to set coinsurance and adjust return codes.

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
    node1["Set coins for claim line to zero"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1949:1950"
    node1 --> node2{"Is claim line return code 01 or 05?"}
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1951:1953"
    node2 -->|"Yes"| node3["Mark claim line as preventive (code 03)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1952:1953"
    node2 -->|"No"| node4{"Is claim line return code 02?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:1955:1957"
    node4 -->|"Yes"| node5["Mark claim line as preventive (code 04)"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:1956:1957"
    node4 -->|"No"| node6["Claim line status unchanged"]
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:1957:1957"
    node3 --> node6
    node5 --> node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a claim line should be flagged as preventive and ensures coinsurance is set to zero for such lines. It updates the return code to specific values to indicate preventive status for downstream processing.

| Rule ID | Category        | Rule Name                                | Description                                                                                                                      | Implementation Details                                                                                              |
| ------- | --------------- | ---------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Zero coinsurance for preventive lines    | Coinsurance for the claim line is set to zero whenever this section is executed, regardless of the initial value or return code. | Coinsurance is set to 0. The output format for coinsurance is a numeric value with two decimal places (e.g., 0.00). |
| BR-002  | Decision Making | Flag preventive for return code 01 or 05 | If the claim line return code is 01 or 05, the return code is updated to 03 to indicate the line is preventive.                  | The return code is set to 03. The output format for the return code is a two-digit number (e.g., 03).               |
| BR-003  | Decision Making | Flag preventive for return code 02       | If the claim line return code is 02, the return code is updated to 04 to indicate the line is preventive.                        | The return code is set to 04. The output format for the return code is a two-digit number (e.g., 04).               |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1947" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4330-ALL-PREVENTIVE`, we set coinsurance to zero and update the return code to flag the line as preventive. This makes it clear in the output.

```cobol
       4330-ALL-PREVENTIVE.

             MOVE 0 TO HL-LITEM-COIN.

             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1955" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the return code was 02, we change it to 04. This flags the line as preventive for downstream logic.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

#### Handling Mixed Preventive and Other Package Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are both preventive and other package
lines present?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1904:1905"
    node1 -->|"Yes"| node2["Handle special preventive logic"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1907:1908"
    node2 --> node3["Determine Medicare reimbursement:
payment minus coinsurance"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1915:1916"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the calculation of Medicare reimbursement for claim lines, with special handling when both preventive and other package lines are present.

| Rule ID | Category        | Rule Name                 | Description                                                                                                                                                                         | Implementation Details                                                                                                                   |
| ------- | --------------- | ------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Reimbursement calculation | Medicare reimbursement for the line is calculated as payment minus coinsurance.                                                                                                     | Reimbursement is calculated as a number: payment amount minus coinsurance amount. The output is a numeric value with two decimal places. |
| BR-002  | Decision Making | Mixed line adjustment     | When both preventive and other package lines are present for a day, coinsurance and return code adjustments are handled using a special routine before reimbursement is calculated. | The adjustment routine is triggered only when both line types are present. No explicit constants are used for this rule.                 |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1904" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the day has both preventive and other package lines, we call the some-preventive routine to handle coinsurance and return code adjustments. After that, we always set reimbursement as payment minus coinsurance.

```cobol
             IF PREVENTIVE-LINE-PRESENT AND
                OTHER-PKG-LINE-PRESENT

                PERFORM 4340-SOME-PREVENTIVE
                   THRU 4340-SOME-PREVENTIVE-EXIT
             END-IF.


      *----------------------------------------------------------------*
      * CALCULATE LINE MEDICARE REIMBURSEMENT                          *
      *----------------------------------------------------------------*
             COMPUTE HL-LITEM-REIM =
                     HL-LITEM-PYMT - HL-LITEM-COIN.
```

---

</SwmSnippet>

### Adjusting Coinsurance for Mixed Preventive Days

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a mental health line
(HL-COMP-ADJ-FLAG = '02') with a paid
medical line
(HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y') on
the same day, or a MOD 59 line
(HL-COMP-ADJ-FLAG = '03') with a paid
medical or mental line
(HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y' or
HL-DS-MENTAL-PAID-LINE-FLAG = 'Y') on
the same day?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:1978:1980"
    node1 -->|"Yes"| node2["Process as standard line
(4320-STANDARD-COIN)"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:1981:1982"
    node1 -->|"No"| node3["Adjust for preventive charges
(4341-ADJ-FOR-PREVENTIVE)"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:1991:1992"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a claim line should be processed using standard coinsurance or adjusted for preventive charges, based on the type of line and the presence of paid medical or mental lines on the same day.

| Rule ID | Category        | Rule Name                                              | Description                                                                                                                                                                                        | Implementation Details                                                                                                                                                                               |
| ------- | --------------- | ------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Mental with paid medical standard coinsurance          | If the claim line is a mental health line and there is a paid medical line on the same day, process the line using standard coinsurance.                                                           | A mental health line is identified by HL-COMP-ADJ-FLAG = '02'. A paid medical line is indicated by HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y'.                                                               |
| BR-002  | Decision Making | MOD59 with paid medical or mental standard coinsurance | If the claim line is a MOD59 line and there is a paid medical or paid mental line on the same day, process the line using standard coinsurance.                                                    | A MOD59 line is identified by HL-COMP-ADJ-FLAG = '03'. A paid medical line is indicated by HL-DS-MEDICAL-PAID-LINE-FLAG = 'Y'. A paid mental line is indicated by HL-DS-MENTAL-PAID-LINE-FLAG = 'Y'. |
| BR-003  | Decision Making | Adjust for preventive charges                          | If the claim line does not meet the criteria for standard coinsurance (not a mental line with paid medical, nor a MOD59 line with paid medical or mental), adjust the line for preventive charges. | This applies to medical lines, mental lines without a paid medical line, and MOD59 lines without a paid medical or mental line. No specific output format is defined in this section.                |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="1971" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4340-SOME-PREVENTIVE`, if there's a mental line with a paid medical line, or a MOD59 line with a paid medical or mental line, we just use standard coinsurance. Otherwise, we adjust for preventive charges.

```cobol
       4340-SOME-PREVENTIVE.

      *----------------------------------------------------------------*
      * LINE SHOULD NOT BE ADJUSTED FOR PREVENTIVE CHARGES:            *
      * - MENTAL LINE WITH MEDICAL PAID LINE ON SAME DAY               *
      * - MOD 59 LINE WITH MEDICAL OR MENTAL PAID LINE ON SAME DAY     *
      *----------------------------------------------------------------*
             IF (MENTAL-LINE AND MEDICAL-PAID-LINE-PRESENT) OR
                (MOD59-LINE AND (MEDICAL-PAID-LINE-PRESENT OR
                 MENTAL-PAID-LINE-PRESENT))
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT

      *----------------------------------------------------------------*
      * LINE SHOULD BE ADJUSTED FOR PREVENTIVE CHARGES:                *
      * - MEDICAL LINE                                                 *
      * - MENTAL LINE WITH NO PAID MEDICAL LINE ON SAME DAY            *
      * - MOD 59 LINE WITH NO PAID MEDICAL OR MENTAL LINE ON SAME DAY  *
      *----------------------------------------------------------------*
             ELSE
                PERFORM 4341-ADJ-FOR-PREVENTIVE
                   THRU 4341-ADJ-FOR-PREVENTIVE-EXIT
             END-IF.
```

---

</SwmSnippet>

### Adjusting Coinsurance for Preventive Charges

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line payment greater than preventive
charges?"}
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:2013:2027"
    node1 -->|"Exceeds"| node2["Apply coinsurance: (Excess payment) x
20%"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:2015:2019"
    node1 -->|"Does not exceed"| node3["Apply 0% coinsurance"]
    click node3 openCode "track-b/FQHCCAL-ENHANCED.cbl:2026:2026"
    node2 --> node4{"Is return code 01 or 05?"}
    click node4 openCode "track-b/FQHCCAL-ENHANCED.cbl:2033:2035"
    node3 --> node4
    node4 -->|"Yes"| node5["Set return code to 03 (coinsurance
applied)"]
    click node5 openCode "track-b/FQHCCAL-ENHANCED.cbl:2034:2034"
    node4 -->|"No"| node6{"Is return code 02?"}
    click node6 openCode "track-b/FQHCCAL-ENHANCED.cbl:2037:2039"
    node5 --> node6
    node6 -->|"Yes"| node7["Set return code to 04 (coinsurance not
applied)"]
    click node7 openCode "track-b/FQHCCAL-ENHANCED.cbl:2038:2038"
    node6 -->|"No"| node8["No change to return code"]
    click node8 openCode "track-b/FQHCCAL-ENHANCED.cbl:2039:2039"
    node7 --> node8
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how coinsurance is applied to preventive charges and updates the return code to reflect the adjustment.

| Rule ID | Category        | Rule Name                                      | Description                                                                                                                                                        | Implementation Details                                                                                                                                                                  |
| ------- | --------------- | ---------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Excess payment coinsurance                     | Coinsurance is applied only to the portion of the line payment that exceeds preventive charges. The coinsurance amount is calculated as 20% of the excess payment. | The coinsurance rate is 0.20. The excess payment is calculated as the difference between line payment and preventive charges. The coinsurance amount is rounded and stored as a number. |
| BR-002  | Calculation     | Zero coinsurance for non-excess                | If the line payment does not exceed preventive charges, coinsurance is set to zero.                                                                                | Coinsurance amount is set to zero and stored as a number.                                                                                                                               |
| BR-003  | Decision Making | Return code update for coinsurance applied     | After coinsurance adjustment, if the return code was 01 or 05, it is updated to 03 to indicate coinsurance was applied to preventive charges.                      | Return code is updated to 03. The return code is stored as a two-digit number.                                                                                                          |
| BR-004  | Decision Making | Return code update for coinsurance not applied | After coinsurance adjustment, if the return code was 02, it is updated to 04 to indicate coinsurance was not applied to preventive charges.                        | Return code is updated to 04. The return code is stored as a two-digit number.                                                                                                          |
| BR-005  | Decision Making | Return code unchanged for other values         | If the return code is not 01, 02, or 05 after coinsurance adjustment, the return code remains unchanged.                                                           | Return code is not updated and retains its previous value.                                                                                                                              |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2007" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4341-ADJ-FOR-PREVENTIVE`, if the payment is more than preventive charges, we only apply coinsurance to the amount above preventive. If not, coinsurance is zero.

```cobol
       4341-ADJ-FOR-PREVENTIVE.

      *----------------------------------------------------------------*
      * LINE PAYMENT EXCEEDS PREVENTIVE CHARGES:                       *
      *   ADJUST COINSURANCE FOR PREVENTIVE CHARGES                    *
      *----------------------------------------------------------------*
             IF HL-LITEM-PYMT > HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-BASE-COIN-AMT ROUNDED =
                        HL-LITEM-PYMT - HL-DS-TOT-PREVENTIVE-CHRGS

                COMPUTE HL-LITEM-COIN ROUNDED =
                        HL-BASE-COIN-AMT * W-COIN-RATE

      *----------------------------------------------------------------*
      * LINE PAYMENT LESS THAN OR EQUAL TO PREVENTIVE CHARGES:         *
      *   0% COINSURANCE                                               *
      *----------------------------------------------------------------*
             ELSE
                MOVE 0 TO HL-LITEM-COIN
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2033" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After adjusting coinsurance, if the return code was 01 or 05, we set it to 03 to flag the line as preventive.

```cobol
             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2037" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the return code was 02, we set it to 04. This flags the line as preventive after coinsurance adjustment.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

### Updating Claim Totals with Line Results

This section accumulates line-level results into claim-level totals for payment, coinsurance, and reimbursement.

| Rule ID | Category    | Rule Name                        | Description                                                                         | Implementation Details                                                                                                                    |
| ------- | ----------- | -------------------------------- | ----------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Claim payment accumulation       | Add the current line's payment amount to the claim-level total payment.             | The claim-level total payment is a number with up to 9 digits before the decimal and 2 digits after the decimal (format: 9(09).99).       |
| BR-002  | Calculation | Claim coinsurance accumulation   | Add the current line's coinsurance amount to the claim-level total coinsurance.     | The claim-level total coinsurance is a number with up to 9 digits before the decimal and 2 digits after the decimal (format: 9(09).99).   |
| BR-003  | Calculation | Claim reimbursement accumulation | Add the current line's reimbursement amount to the claim-level total reimbursement. | The claim-level total reimbursement is a number with up to 9 digits before the decimal and 2 digits after the decimal (format: 9(09).99). |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2052" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4400-UPDATE-CLAIM-TOTALS` just adds the current line's payment, coinsurance, and reimbursement to the claim totals. Simple accumulation.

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

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Output claim calculation results for
contractor"]
    click node1 openCode "track-b/FQHCCAL-ENHANCED.cbl:2079:2079"
    node1 --> node2["Reset temporary claim-level data for
next claim"]
    click node2 openCode "track-b/FQHCCAL-ENHANCED.cbl:2080:2080"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes the claim calculation by outputting the results for the contractor and resetting temporary data in preparation for the next claim.

| Rule ID | Category       | Rule Name              | Description                                                                                                  | Implementation Details                                                                                                                                                                                                                                                                                                                                                      |
| ------- | -------------- | ---------------------- | ------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Writing Output | Output claim results   | The finalized claim-level calculation results are output for the contractor at the end of claim processing.  | The output includes all fields present in the claim-level hold area, such as calculation version (7 characters), total claim payment (11 digits, 2 decimals), total coinsurance (11 digits, 2 decimals), geographic adjustment factor (6 digits, 1 decimal, 4 decimals), and claim return code (2 digits). The output record format matches the structure of the hold area. |
| BR-002  | Technical Step | Reset claim-level data | Temporary claim-level data is reset after outputting results to prepare for the next claim processing cycle. | All temporary claim-level data fields are cleared or set to their initial values, ensuring no residual data from the previous claim affects the next claim's processing. This includes all fields within the claim-level hold area.                                                                                                                                         |

<SwmSnippet path="/track-b/FQHCCAL-ENHANCED.cbl" line="2077" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `5000-END-PRICE-RTN`, we move the claim-level results to the output record and clear the hold area for the next claim.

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
