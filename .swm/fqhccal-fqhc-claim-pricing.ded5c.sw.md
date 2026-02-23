---
title: FQHCCAL - FQHC Claim Pricing
---
# Overview

This document explains the flow of pricing FQHC claims. The system receives claim data, validates eligibility, processes each service line according to CMS business rules, applies adjustments, calculates payments and coinsurance, and produces a structured output for contractors.

```mermaid
flowchart TD
    node1["Validating Claim and Routing Processing"]:::HeadingStyle
    click node1 goToHeading "Validating Claim and Routing Processing"
    node1 --> node2["Processing All Claim Lines"]:::HeadingStyle
    click node2 goToHeading "Processing All Claim Lines"
    node2 --> node3["Validating and Preparing Each Line"]:::HeadingStyle
    click node3 goToHeading "Validating and Preparing Each Line"
    node3 --> node4["Calculating and Outputting Line Payments"]:::HeadingStyle
    click node4 goToHeading "Calculating and Outputting Line Payments"
    node4 --> node5["Handling Coinsurance and Reimbursement by Line Type"]:::HeadingStyle
    click node5 goToHeading "Handling Coinsurance and Reimbursement by Line Type"
    node5 --> node6["Finalizing and Outputting Claim Results"]:::HeadingStyle
    click node6 goToHeading "Finalizing and Outputting Claim Results"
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

# Starting Claim Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Resetting State for New Claim"] --> node2{"Is service start date numeric and >=
20141001?"}
    
    
    node2 -->|"Yes"| node3["Validating Claim and Routing Processing"]
    
    node2 -->|"No"| node3["Validating Claim and Routing Processing"]
    
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node1 goToHeading "Resetting State for New Claim"
node1:::HeadingStyle
click node2 goToHeading "Validating Claim and Routing Processing"
node2:::HeadingStyle
click node3 goToHeading "Validating Claim and Routing Processing"
node3:::HeadingStyle
```

This section ensures that every new claim is processed with a clean slate by resetting all relevant variables and output fields before any claim-specific logic is executed.

| Rule ID | Category       | Rule Name                 | Description                                                                                                                           | Implementation Details                                                                                                                |
| ------- | -------------- | ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Technical Step | Reset state for new claim | At the start of claim processing, all working storage and output records are reset to ensure no data from previous claims is present. | No constants or output formats are relevant for this rule, as it is focused on state reset rather than data transformation or output. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="586" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `0000-MAIN-CONTROL` we're kicking off the claim processing by resetting all working storage and output records. This avoids any contamination from previous claims. We call 1000-INITIALIZE-ALL right away to make sure every variable and output field starts clean before we do any validation or processing.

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

## Resetting State for New Claim

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start claim initialization"]
    click node1 openCode "track-a/FQHCCAL.cbl:628:633"
    node1 --> node2["Reset all claim-level and output fields"]
    click node2 openCode "track-a/FQHCCAL.cbl:634:635"
    node2 --> loop1
    subgraph loop1["For each service line (1 to 450)"]
      node3["Reset line-level output"]
      click node3 openCode "track-a/FQHCCAL.cbl:643:643"
      node4["Reset day summary"]
      click node4 openCode "track-a/FQHCCAL.cbl:644:644"
      node3 --> node4
    end
    loop1 --> node5["Set calculation version to 'C2018.0' in
output and hold records"]
    click node5 openCode "track-a/FQHCCAL.cbl:651:652"
    node5 --> node6["Ready for new claim calculation"]
    click node6 openCode "track-a/FQHCCAL.cbl:652:652"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that all internal and output data structures are reset and initialized to a clean state before processing a new claim. It guarantees that each claim is processed independently, with no residual data from previous claims, and that the calculation version is consistently tracked.

| Rule ID | Category       | Rule Name                        | Description                                                                                                                     | Implementation Details                                                                                                                                                                              |
| ------- | -------------- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Writing Output | Claim-level state reset          | All claim-level and output fields are cleared before processing a new claim, ensuring no data from previous claims is retained. | All fields related to claim-level output and internal hold areas are cleared. No specific output format is enforced by this rule, only that all previous values are removed.                        |
| BR-002  | Writing Output | Line-level and day summary reset | All line-level outputs and day summary entries for up to 450 service lines are cleared before processing a new claim.           | Up to 450 line-level output entries and day summary entries are cleared. No specific output format is enforced by this rule, only that all previous values are removed.                             |
| BR-003  | Writing Output | Calculation version tracking     | The calculation version is set to 'C2018.0' in both the output and internal hold records for each new claim.                    | The calculation version is set to the string 'C2018.0', which is 7 characters long, in both the output record and the internal hold record. This ensures version tracking for each claim processed. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="628" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `1000-INITIALIZE-ALL` we're clearing out all the hold variables and the claim-level output area. This ensures that both our internal calculations and the output we send back are based only on the current claim, not leftovers from before.

```cobol
       1000-INITIALIZE-ALL.


      *----------------------------------------------------------------*
      * INITIALIZE VARIABLES FOR THE NEW CLAIM                         *
      *----------------------------------------------------------------*
             INITIALIZE HOLD-VARIABLES
                        O-CLAIM-LEVEL-OUTPUT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="641" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After `1000-INITIALIZE-ALL` runs, all 450 possible line-level outputs and day summary entries are reset, and the pricer version is copied to both the output and internal hold records. This guarantees a clean slate and clear version tracking for every claim.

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

## Validating Claim and Routing Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is service-from date numeric and >=
20141001?"}
    click node1 openCode "track-a/FQHCCAL.cbl:599:600"
    node1 -->|"Yes"| node2["Set O-CLM-RETURN-CODE and
HC-CLM-RETURN-CODE to 01"]
    click node2 openCode "track-a/FQHCCAL.cbl:601:602"
    node2 --> node3["Process claim"]
    click node3 openCode "track-a/FQHCCAL.cbl:603:604"
    node1 -->|"No"| node4["Set O-CLM-RETURN-CODE to 02"]
    click node4 openCode "track-a/FQHCCAL.cbl:611:612"
    node3 --> node5["Return to caller"]
    node4 --> node5
    node5["Return to caller"]
    click node5 openCode "track-a/FQHCCAL.cbl:618:618"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a claim should be processed based on the validity and recency of the service-from date. It sets return codes and routes processing accordingly.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                                         | Implementation Details                                                                                                                              |
| ------- | --------------- | ---------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Service-from date eligibility      | If the service-from date is numeric and greater than or equal to 20141001, the claim is eligible for processing and the return codes are set to 01. | The threshold date is 20141001. The return code is a 2-digit number, formatted as a string of two numeric characters (e.g., '01').                  |
| BR-002  | Decision Making | Invalid service-from date handling | If the service-from date is not numeric or is less than 20141001, the claim is not processed and the return code is set to 02.                      | The threshold date is 20141001. The return code is a 2-digit number, formatted as a string of two numeric characters (e.g., '02').                  |
| BR-003  | Writing Output  | Return to caller after decision    | After determining claim eligibility, the program returns control to the calling program regardless of the outcome.                                  | No additional output is produced beyond the return code and any claim processing performed. The return code is a 2-digit number as described above. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="599" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `0000-MAIN-CONTROL`, after resetting everything, we check if the claim's service from date is valid and recent enough. If it passes, we set the return codes to 01 and call 2000-PROCESS-CLAIM to actually process the claim. If not, we set the return code to 02 and skip processing.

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

# Processing All Claim Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start claim processing"]
    click node1 openCode "track-a/FQHCCAL.cbl:672:684"
    subgraph loop1["For each claim line (1 to
I-SRVC-LINE-CNT)"]
        node1 --> node2["Validating and Preparing Each Line"]
        
        node2 --> node3["Finding or Creating Day Summary Entry"]
        
    end
    node3 --> node4["Apply geographic adjustment factor
(HC-GEO-ADJ-FACT)"]
    click node4 openCode "track-a/FQHCCAL.cbl:689:690"
    node4 --> node5{"Is day summary populated? (W-DAY-SUM-MAX
> 0)"}
    click node5 openCode "track-a/FQHCCAL.cbl:703:707"
    node5 -->|"Yes"| node6["Calculating and Outputting Line Payments"]
    
    node6 --> node7["Prepare claim output"]
    click node7 openCode "track-a/FQHCCAL.cbl:1766:1770"
    node5 -->|"No"| node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node2 goToHeading "Validating and Preparing Each Line"
node2:::HeadingStyle
click node3 goToHeading "Adding or Updating Day Summary for Service Date"
node3:::HeadingStyle
click node3 goToHeading "Finding or Creating Day Summary Entry"
node3:::HeadingStyle
click node6 goToHeading "Calculating and Outputting Line Payments"
node6:::HeadingStyle
```

This section coordinates the end-to-end processing of all service lines in a claim, ensuring each line is validated, summarized, adjusted for geography, and included in the final claim output as appropriate.

| Rule ID | Category        | Rule Name                                            | Description                                                                                                              | Implementation Details                                                                                                                                                                     |
| ------- | --------------- | ---------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Claim line validation and preparation                | Each claim line is validated and prepared before any further processing is performed on it.                              | The number of iterations is determined by the service line count field in the input claim. Validation and preparation are prerequisites for all subsequent processing steps for each line. |
| BR-002  | Calculation     | Geographic adjustment factor application             | A geographic adjustment factor is applied to the claim after all lines have been validated and summarized.               | The adjustment factor is sourced from the day summary entry for the current index. The adjustment factor is a number with one digit before and four digits after the decimal point.        |
| BR-003  | Decision Making | Day summary population check for payment calculation | Line payment calculation and output preparation are performed only if the day summary table contains at least one entry. | The threshold for triggering payment calculation is that the day summary entry count is greater than zero. No payment calculation or output occurs if the table is empty.                  |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="672" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2000-PROCESS-CLAIM`, we loop through every service line and call 3000-VALIDATE-LINE for each one. This step filters out invalid lines and collects all the rate and summary info we need for later payment calculations.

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

## Validating and Preparing Each Line

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Validate service line eligibility"]
    click node1 openCode "track-a/FQHCCAL.cbl:743:749"
    node1 --> node2{"Is PAID-GFTF or MA-CLAIM-REV with MA
plan amount > 0?"}
    click node2 openCode "track-a/FQHCCAL.cbl:756:777"
    node2 -->|"No"| node5["Reject line"]
    click node5 openCode "track-a/FQHCCAL.cbl:773:775"
    node2 -->|"Yes"| node3["Checking Line Flags for Validity"]
    
    node3 --> node4["Looking Up Geographic Adjustment Factor"]
    
    subgraph loop1["Rate lookup loop"]
      node4
    end
    node4 --> node5{"Accept or reject line based on rates"}
    click node5 openCode "track-a/FQHCCAL.cbl:859:862"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Checking Line Flags for Validity"
node3:::HeadingStyle
click node4 goToHeading "Looking Up Geographic Adjustment Factor"
node4:::HeadingStyle
```

This section validates each service line for eligibility based on business rules and prepares it for further processing or flags it as rejected with a specific reason.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                                                   | Implementation Details                                                                                                                                                                   |
| ------- | --------------- | ----------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | GFTF Early Service Date Rejection   | If a service line is marked as GFTF paid and the service date is before January 1, 2016, the line is rejected and assigned return code 02.                                    | Return code 02 is used to indicate this rejection. The service line is cleared before further processing stops.                                                                          |
| BR-002  | Data validation | MA Claim Zero Plan Amount Rejection | If a service line is an MA claim with revenue code '0519' and the MA plan amount is not greater than zero, the line is rejected and assigned return code 17.                  | Return code 17 is used to indicate this rejection. The service line is cleared before further processing stops.                                                                          |
| BR-003  | Data validation | IOCE Flag Validation                | Each service line is checked for required IOCE flags, and if any required flag is invalid, the line is marked as not payable and further processing is stopped for that line. | The specific flags and their valid values are not detailed in the provided code, but the business rule is that all required flags must be valid for the line to be eligible for payment. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="743" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3000-VALIDATE-LINE`, we start by copying the current service line to working storage so we can process it without messing with the input array. Then we check for special cases like GFTF and MA claims, and bail out early if the line doesn't qualify.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="756" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we check if the claim is a GFTF and the service date is too early. If so, we set a specific return code, clear the line, and exit validation for this line. This way, the contractor knows exactly why the line was skipped.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="769" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we handle MA claims. If the MA plan amount isn't positive, we set return code 17, clear the line, and skip further processing for this line. This flags the issue for the contractor.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="783" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we call 3100-CHECK-IOCE-FLAGS to make sure all the required flags on the line are valid. If any flag is off, we bail out early and mark the line as not payable.

```cobol
             PERFORM 3100-CHECK-IOCE-FLAGS
                THRU 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

### Checking Line Flags for Validity

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"NON-COVERED? (Action flag = '5')"}
    click node1 openCode "track-a/FQHCCAL.cbl:897:899"
    node1 -->|"Yes"| node2["Set return code to 15 and exit"]
    click node2 openCode "track-a/FQHCCAL.cbl:898:899"
    node1 -->|"No"| node3{"NOT-DENY-REJECT? (Deny/reject flag =
'0')"}
    click node3 openCode "track-a/FQHCCAL.cbl:908:910"
    node3 -->|"No"| node4["Set return code to 14 and exit"]
    click node4 openCode "track-a/FQHCCAL.cbl:909:910"
    node3 -->|"Yes"| node5{"TELEHEALTH, PAID-ENCOUNTER, NOT-PAID,
NO-ADDTNL-PYMT, PAID-WITH-ADD-ON,
PAID-GFTF?"}
    click node5 openCode "track-a/FQHCCAL.cbl:924:931"
    node5 -->|"No"| node6["Set return code to 11 and exit"]
    click node6 openCode "track-a/FQHCCAL.cbl:930:931"
    node5 -->|"Yes"| node7{"NOT-PKG, PKG-ENCOUNTER,
PKG-PREVENTIVE?"}
    click node7 openCode "track-a/FQHCCAL.cbl:942:946"
    node7 -->|"No"| node8["Set return code to 13 and exit"]
    click node8 openCode "track-a/FQHCCAL.cbl:945:946"
    node7 -->|"Yes"| node9{"FQHC-PPS-SERVICE? (Payment method flag
= '5')"}
    click node9 openCode "track-a/FQHCCAL.cbl:955:957"
    node9 -->|"No"| node10["Set return code to 10 and exit"]
    click node10 openCode "track-a/FQHCCAL.cbl:956:957"
    node9 -->|"Yes"| node11{"OTHER-LINE, MEDICAL-LINE, MENTAL-LINE,
MOD59-LINE?"}
    click node11 openCode "track-a/FQHCCAL.cbl:969:973"
    node11 -->|"No"| node12["Set return code to 12 and exit"]
    click node12 openCode "track-a/FQHCCAL.cbl:973:973"
    node11 -->|"Yes"| node13["Line item passes all checks (no return
code set)"]
    click node13 openCode "track-a/FQHCCAL.cbl:889:889"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates line-level flags for claim items and assigns a return code to indicate the first validation failure encountered. The return code helps contractors identify and correct issues with claim line items.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                              |
| ------- | --------------- | --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Non-covered line rejection        | If the action flag indicates the line is non-covered, set the line item return code to 15 and stop further processing for this line item.                                                                                                 | Return code 15 is used to indicate a non-covered line. The action flag value '5' represents a non-covered line. The return code is a two-digit number.                                                                                                              |
| BR-002  | Data validation | Denied or rejected line           | If the deny/reject flag does not indicate 'not denied/rejected', set the line item return code to 14 and stop further processing for this line item.                                                                                      | Return code 14 is used to indicate a denied or rejected line. The deny/reject flag value '0' means not denied/rejected. The return code is a two-digit number.                                                                                                      |
| BR-003  | Data validation | Invalid payment indicator         | If the payment indicator is not one of the allowed values (Telehealth, Paid-Encounter, Not-Paid, No-Additional-Payment, Paid-With-Add-On, Paid-GFTF), set the line item return code to 11 and stop further processing for this line item. | Allowed payment indicator values: ' 2' (Telehealth), '10' (Paid-Encounter), '11' (Not-Paid), '12' (No-Additional-Payment), '13' (Paid-With-Add-On), '14' (Paid-GFTF). Return code 11 indicates an invalid payment indicator. The return code is a two-digit number. |
| BR-004  | Data validation | Invalid packaging flag            | If the packaging flag is not one of the allowed values (Not-PKG, PKG-Encounter, PKG-Preventive), set the line item return code to 13 and stop further processing for this line item.                                                      | Allowed packaging flag values: '0' (Not-PKG), '5' (PKG-Encounter), '6' (PKG-Preventive). Return code 13 indicates an invalid packaging flag. The return code is a two-digit number.                                                                                 |
| BR-005  | Data validation | Invalid payment method            | If the payment method flag does not indicate FQHC-PPS-SERVICE, set the line item return code to 10 and stop further processing for this line item.                                                                                        | Allowed payment method flag value: '5' (FQHC-PPS-SERVICE). Return code 10 indicates an invalid payment method. The return code is a two-digit number.                                                                                                               |
| BR-006  | Data validation | Invalid composite adjustment flag | If the composite adjustment flag is not one of the allowed values (Other-Line, Medical-Line, Mental-Line, MOD59-Line), set the line item return code to 12.                                                                               | Allowed composite adjustment flag values: '00' (Other-Line), '01' (Medical-Line), '02' (Mental-Line), '03' (MOD59-Line). Return code 12 indicates an invalid composite adjustment flag. The return code is a two-digit number.                                      |
| BR-007  | Data validation | Line item passes validation       | If all flag checks pass, the line item passes validation and no return code is set.                                                                                                                                                       | No return code is set if all validations pass. The line item is eligible for further processing.                                                                                                                                                                    |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="889" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3100-CHECK-IOCE-FLAGS`, we start by checking if the line is non-covered. If so, we set return code 15 and exit. Each flag check here is mapped to a specific return code so the contractor can see exactly what's wrong.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="908" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After checking for non-covered lines, we check if the line was denied or rejected. If so, we set return code 14 and exit, so the contractor knows this line isn't payable.

```cobol
             IF NOT NOT-DENY-REJECT
                MOVE 14 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="924" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next we check if the payment indicator is one of the allowed values. If not, we set return code 11 and exit, flagging the line as having an invalid payment indicator.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="942" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After payment indicators, we check if the packaging flag is valid. If not, we set return code 13 and exit, so the contractor knows the packaging flag is the problem.

```cobol
             IF NOT ( NOT-PKG        OR
                      PKG-ENCOUNTER  OR
                      PKG-PREVENTIVE    )
                MOVE 13 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="955" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here we check if the payment method is FQHC-PPS-SERVICE. If not, we set return code 10 and exit, making it clear this line doesn't qualify for this payment method.

```cobol
             IF NOT FQHC-PPS-SERVICE
                MOVE 10 TO O-LITEM-RETURN-CODE (LN-SUB)
                GO TO 3100-CHECK-IOCE-FLAGS-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="969" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally we check the composite adjustment flag. If it's not one of the allowed values, we set return code 12. If all checks pass, the line is good to go for further processing.

```cobol
             IF NOT ( OTHER-LINE   OR
                      MEDICAL-LINE OR
                      MENTAL-LINE  OR
                      MOD59-LINE      )
                MOVE 12 TO O-LITEM-RETURN-CODE (LN-SUB).
```

---

</SwmSnippet>

### Final Line Validation and Early Exit

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line not payable or telehealth?"}
    click node1 openCode "track-a/FQHCCAL.cbl:786:790"
    node1 -->|"Yes"| node2["Mark as not payable and exit"]
    click node2 openCode "track-a/FQHCCAL.cbl:789:790"
    node1 -->|"No"| node3{"GFTF claim?"}
    click node3 openCode "track-a/FQHCCAL.cbl:797:797"
    
    node3 -->|"Yes"| loop1
    node3 -->|"No"| loop2
    
    subgraph loop1["Find GFTF payment rate (up to 3
entries)"]
      node4["Search GFTF table for rate by service
date"]
      click node4 openCode "track-a/FQHCCAL.cbl:798:803"
    end
    
    subgraph loop2["Find BASE payment rate (up to 4
entries)"]
      node5["Search BASE table for rate by service
date"]
      click node5 openCode "track-a/FQHCCAL.cbl:811:816"
    end
    loop1 --> node6{"Is base rate zero?"}
    loop2 --> node6
    click node6 openCode "track-a/FQHCCAL.cbl:820:820"
    node6 -->|"Yes"| node7["Mark as not payable (code 18) and exit"]
    click node7 openCode "track-a/FQHCCAL.cbl:821:823"
    node6 -->|"No"| node8{"GFTF claim?"}
    click node8 openCode "track-a/FQHCCAL.cbl:830:830"
    node8 -->|"Yes"| node9["Set add-on rate to 1"]
    click node9 openCode "track-a/FQHCCAL.cbl:831:831"
    node8 -->|"No"| loop3
    
    subgraph loop3["Find ADD-ON payment rate (up to 1
entry)"]
      node10["Search ADD table for rate by service
date"]
      click node10 openCode "track-a/FQHCCAL.cbl:833:838"
    end
    node9 --> node13
    loop3 --> node11{"Is add-on rate zero?"}
    click node11 openCode "track-a/FQHCCAL.cbl:841:841"
    node11 -->|"Yes"| node12["Mark as not payable (code 20) and exit"]
    click node12 openCode "track-a/FQHCCAL.cbl:842:844"
    node11 -->|"No"| node13{"GFTF claim?"}
    click node13 openCode "track-a/FQHCCAL.cbl:851:851"
    node13 -->|"Yes"| node14["Set GAF to 1"]
    click node14 openCode "track-a/FQHCCAL.cbl:852:852"
    node13 -->|"No"| node15["Find GAF value"]
    click node15 openCode "track-a/FQHCCAL.cbl:854:856"
    node14 --> node16["Line validated"]
    node15 --> node16["Line validated"]
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a service line is payable and assigns the correct payment rates and adjustment factors, or marks the line as not payable with a reason code. It ensures that only lines with valid rates are processed for payment.

| Rule ID | Category        | Rule Name                                | Description                                                                                                                                                                     | Implementation Details                                                                                                                                |
| ------- | --------------- | ---------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Early exit for not payable or telehealth | If the line is marked as not payable or is a telehealth line, the line is cleared and marked as not payable, and processing for this line stops.                                | The line is cleared and marked as not payable. No payment rates are assigned. The output line is reset to its initial state.                          |
| BR-002  | Decision Making | GFTF payment rate selection              | If the claim is a GFTF claim, the payment rate is selected from the GFTF table based on the service date, considering up to 3 entries.                                          | The GFTF table contains up to 3 entries. The payment rate is selected based on the service date. The selected rate is used for further calculations.  |
| BR-003  | Decision Making | Base payment rate selection              | If the claim is not a GFTF claim, the payment rate is selected from the base table based on the service date, considering up to 4 entries.                                      | The base table contains up to 4 entries. The payment rate is selected based on the service date. The selected rate is used for further calculations.  |
| BR-004  | Decision Making | Zero base rate not payable               | If the base payment rate is zero, the line is cleared, marked as not payable with return code 18, and processing for this line stops.                                           | Return code 18 is used to indicate missing base rate. The line is cleared and marked as not payable. The output line is reset to its initial state.   |
| BR-005  | Decision Making | Add-on payment rate selection            | For GFTF claims, the add-on payment rate is set to 1. For other claims, the add-on rate is selected from the add-on table based on the service date, considering up to 1 entry. | For GFTF claims, the add-on rate is set to 1. For others, the add-on table contains up to 1 entry. The rate is selected based on the service date.    |
| BR-006  | Decision Making | Zero add-on rate not payable             | If the add-on payment rate is zero, the line is cleared, marked as not payable with return code 20, and processing for this line stops.                                         | Return code 20 is used to indicate missing add-on rate. The line is cleared and marked as not payable. The output line is reset to its initial state. |
| BR-007  | Decision Making | GAF assignment                           | For GFTF claims, the GAF is set to 1. For other claims, the GAF is selected from the GAF table based on carrier-locality and service date.                                      | For GFTF claims, the GAF is set to 1. For others, the GAF is selected from the GAF table based on carrier-locality and service date.                  |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="786" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we decide which payment rate table to use. If it's a GFTF claim, we loop through the GFTF table to find the right rate for the service date. Otherwise, we do the same with the base table.

```cobol
             IF O-LITEM-RETURN-CODE (LN-SUB) >= 10 OR
                NOT-PAID OR
                TELEHEALTH
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="797" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3220-GET-GFTF-PMT-RATE` just grabs the payment rate from the GFTF table at the current index and puts it in HL-DS-BASE-PMT-RATE for this line's calculations.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1004" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, if it's not a GFTF claim, we loop through the base rate table to find the right rate for the service date and move it to HL-DS-BASE-PMT-RATE.

```cobol
       3220-GET-GFTF-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S GFTF RATE                               *
      *----------------------------------------------------------------*
             MOVE GFTF-PMT-RATE (GFTF-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="810" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3200-GET-BASE-PMT-RATE` just grabs the payment rate from the base table at the current index and puts it in HL-DS-BASE-PMT-RATE for this line's calculations.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="986" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the base payment rate ends up zero, we set return code 18, clear the line, and skip the rest of the validation for this line. This flags the missing rate for the contractor.

```cobol
       3200-GET-BASE-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S BASE RATE                               *
      *----------------------------------------------------------------*
             MOVE BASE-PMT-RATE (BASE-INDX) TO HL-DS-BASE-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="820" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we set the add-on payment rate. For GFTF claims, it's always 1. For others, we loop through the add-on table to find the right rate for the service date.

```cobol
             IF HL-DS-BASE-PMT-RATE = 0
                MOVE 18 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="830" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3300-GET-ADD-ON-PMT-RATE` just grabs the add-on payment rate from the add-on table at the current index and puts it in HL-DS-ADD-ON-PMT-RATE for this line's calculations.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1022" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the add-on payment rate ends up zero, we set return code 20, clear the line, and skip the rest of the validation for this line. This flags the missing add-on rate for the contractor.

```cobol
       3300-GET-ADD-ON-PMT-RATE.

      *----------------------------------------------------------------*
      * ACCEPT CURRENT ENTRY'S ADD-ON RATE                             *
      *----------------------------------------------------------------*
             MOVE ADD-ON-PMT-RATE (ADD-INDX) TO HL-DS-ADD-ON-PMT-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="841" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we set the GAF. For GFTF claims, it's always 1. For others, we look up the GAF table to find the right factor for the carrier-locality and service date.

```cobol
             IF HL-DS-ADD-ON-PMT-RATE = 0
                MOVE 20 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="851" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now we set the GAF. For GFTF claims, it's always 1. For others, we look up the GAF table to find the right factor for the carrier-locality and service date.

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

### Looking Up Geographic Adjustment Factor

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Search GAF table for claim's
carrier-locality"] --> node2{"Is there a GAF entry matching the
claim's carrier-locality?"}
    click node1 openCode "track-a/FQHCCAL.cbl:1040:1046"
    node2 -->|"No"| node5["No GAF rate applied"]
    click node2 openCode "track-a/FQHCCAL.cbl:1046:1052"
    node2 -->|"Yes"| node3["Process matching entries"]
    click node5 openCode "track-a/FQHCCAL.cbl:1051:1052"
    click node3 openCode "track-a/FQHCCAL.cbl:1057:1063"

    subgraph loop1["For each GAF entry with matching
carrier-locality (up to 404)"]
        node3 --> node4{"Is GAF effective for service line
date?"}
        click node4 openCode "track-a/FQHCCAL.cbl:1085:1086"
        node4 -->|"Yes"| node6["Apply GAF rate"]
        click node6 openCode "track-a/FQHCCAL.cbl:1086:1086"
        node4 -->|"No, and more entries"| node7["Check next entry"]
        click node7 openCode "track-a/FQHCCAL.cbl:1065:1068"
        node7 --> node4
        node4 -->|"No, end of entries"| node8["No more GAF rates to apply"]
        click node8 openCode "track-a/FQHCCAL.cbl:1068:1068"
    end
    node6 --> node9["End"]
    node5 --> node9
    node8 --> node9
    click node9 openCode "track-a/FQHCCAL.cbl:1052:1068"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and applies the correct Geographic Adjustment Factor (GAF) for a claim's service line, ensuring the adjustment is based on the most recent effective entry for the given carrier-locality and service date.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                           | Implementation Details                                                                                        |
| ------- | --------------- | ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | GAF effective date validation | For each GAF entry matching the claim's carrier-locality, only entries with an effective date on or before the service line date are considered for rate application. | Effective date and service line date are 8-digit numbers in YYYYMMDD format.                                  |
| BR-002  | Data validation | Zero GAF rate error handling  | If the selected GAF rate is zero, an error is flagged, the service line is cleared, and further validation for this line is skipped.                                  | Return code 19 is used to indicate this error. The service line is cleared (all fields set to blank or zero). |
| BR-003  | Decision Making | No GAF for carrier-locality   | If no GAF entry matches the claim's carrier-locality, no GAF rate is applied to the service line.                                                                     | The GAF table contains up to 404 entries. Carrier-locality is a 7-character alphanumeric string.              |
| BR-004  | Decision Making | Most recent GAF selection     | If multiple GAF entries are effective for the service line date, the most recent effective GAF rate is applied.                                                       | The most recent effective date is the highest date value less than or equal to the service line date.         |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1040" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After finding the first matching carrier-locality, we loop through all its entries to pick the most recent GAF effective for the service date. This way, we always use the right adjustment factor.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1063" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3410-GET-EFFECTIVE-GAF` checks if the GAF entry's effective date is before or on the service date. If so, we use its rate for this line. Only the latest applicable entry is used.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1080" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the GAF ends up zero, we set return code 19, clear the line, and skip the rest of the validation for this line. This flags the missing GAF for the contractor.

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

### Updating Summary Table and Preparing Next Line

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is the service line valid? (HL-DS-GAF ≠
0)"}
    click node1 openCode "track-a/FQHCCAL.cbl:859:862"
    node1 -->|"No (HL-DS-GAF = 0)"| node2["Mark line as invalid (set return code),
reset line, exit"]
    click node2 openCode "track-a/FQHCCAL.cbl:860:862"
    node1 -->|"Yes"| node3["Load day summary for valid line, reset
line for next"]
    click node3 openCode "track-a/FQHCCAL.cbl:868:876"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that only valid service lines are processed for payment calculations by marking invalid lines and updating summary data for valid lines. It also prepares the system for the next line's processing by resetting relevant storage areas.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                                                                                         | Implementation Details                                                                                                                                                                 |
| ------- | --------------- | --------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Invalid service line handling     | If the service line's Geographic Adjustment Factor (GAF) is zero, the line is marked as invalid by setting its return code to 19, the line's data is cleared, and no further processing is performed for this line in this context. | The return code for an invalid line is set to 19. The line's data is cleared (all fields reset). No further summary or payment processing occurs for this line in this context.        |
| BR-002  | Writing Output  | Update day summary for valid line | For each valid service line (GAF not zero), the day summary table is updated with the line's information to ensure accurate aggregation for later payment calculations.                                                             | The day summary table is updated with the processed line's information. The exact format of the summary table is not specified in this section, but it is updated for each valid line. |
| BR-003  | Technical Step  | Prepare for next line             | After processing each valid service line, the working storage area for the line is cleared to prepare for the next line's processing.                                                                                               | The working storage area for the service line is cleared (all fields reset) to ensure no residual data affects the next line's processing.                                             |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="859" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `3000-VALIDATE-LINE`, if the GAF is zero after the lookup, we set return code 19, clear the line, and exit validation for this line. This keeps only valid lines moving forward.

```cobol
             IF HL-DS-GAF = 0
                MOVE 19 TO O-LITEM-RETURN-CODE (LN-SUB)
                INITIALIZE HL-SERVICE-LINE
                GO TO 3000-VALIDATE-LINE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="868" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the validation checks, we update the day summary table with the processed line's info and clear the working storage for the next line. This keeps the summary data accurate for later payment calculations.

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

## Adding or Updating Day Summary for Service Date

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Search for day summary record for date
of service"]
    click node1 openCode "track-a/FQHCCAL.cbl:1112:1113"
    node1 --> node2["Initialize HL-DAY-SUMMARY"]
    click node2 openCode "track-a/FQHCCAL.cbl:1118:1118"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that for each date of service, a day summary record is prepared for update or addition. It supports the business requirement to aggregate and report data by service date.

| Rule ID | Category        | Rule Name                   | Description                                                                                                                                                                                                    | Implementation Details                                                                                         |
| ------- | --------------- | --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Day summary existence check | For each line's date of service, the system checks if a day summary record already exists for that date. If a record exists, it is prepared for update; if not, a new summary record is prepared for addition. | The summary record is identified by the date of service. No specific output format is defined in this section. |
| BR-002  | Technical Step  | Day summary initialization  | After searching for an existing day summary record, the system initializes the summary record for the current date of service, ensuring it is in a known state before further processing.                      | The summary record is reset to a default state. No specific output format is defined in this section.          |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1107" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3500-LOAD-DAY-SUMMARY-TBL` handles grouping line data by service date. It calls 3510-SEARCH-DAY-SUM-TBL to check if there's already a summary entry for the current line's date. This is how we decide if we update an existing record or add a new one. After the search, HL-DAY-SUMMARY is initialized so it's ready for either update or insert.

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

## Finding or Creating Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    subgraph loop1["For each entry in day summary table"]
        node1["Check if service line date matches entry
date"]
        click node1 openCode "track-a/FQHCCAL.cbl:1135:1138"
        node1 --> node2{"Is service line date already in table?"}
        click node2 openCode "track-a/FQHCCAL.cbl:1139:1142"
        node2 -->|"No"| node3["Inserting New Day Summary in Order"]
        
        node2 -->|"Yes"| node4["Updating Day Summary Flags and Charges"]
        
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Inserting New Day Summary in Order"
node3:::HeadingStyle
click node4 goToHeading "Updating Day Summary Flags and Charges"
node4:::HeadingStyle
```

This section manages the day summary table, ensuring each service line date is tracked and updated as needed.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                      | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| ------- | --------------- | --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Create new day summary entry      | When a service line date is not present in the day summary table, a new entry is created for that date, ensuring each unique service date is tracked separately. | The new entry includes the service date (number, 8 digits), base payment rate (number, 7 digits with 2 decimals), GAF (number, 5 digits with 3 decimals), add-on payment rate (number, 6 digits with 4 decimals), total medical charges (number, 11 digits with 2 decimals), total mental charges (number, 11 digits with 2 decimals), total MOD59 charges (number, 11 digits with 2 decimals), total preventive charges (number, 11 digits with 2 decimals), and various flags (single character, alphanumeric). |
| BR-002  | Decision Making | Update existing day summary entry | When a service line date is already present in the day summary table, the corresponding entry is updated with new flags and charges.                             | The entry is updated with new or revised values for flags (single character, alphanumeric) and charges (numbers with specified digits and decimals as per struct definition).                                                                                                                                                                                                                                                                                                                                     |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1130" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3510-SEARCH-DAY-SUM-TBL`, we loop through the day summary table to find a matching service date. If we hit the end without a match, we call 3520-ADD-ENTRY to create a new summary for that date. This keeps each service date tracked separately.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1143" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the search doesn't find the service date, we call 3520-ADD-ENTRY to insert a new summary record for that day. This way, every unique service date gets its own slot in the summary table.

```cobol
                   PERFORM 3520-ADD-ENTRY
                      THRU 3520-ADD-ENTRY-EXIT
```

---

</SwmSnippet>

### Inserting New Day Summary in Order

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Add new daily summary entry"] --> node2["Position and initialize new entry"]
    click node1 openCode "track-a/FQHCCAL.cbl:1169:1175"
    click node2 openCode "track-a/FQHCCAL.cbl:1174:1175"
    
    subgraph loop1["Stage entry to correct position"]
        node2 --> node3{"Is new entry at index 1 or service date
>= previous entry date?"}
        click node3 openCode "track-a/FQHCCAL.cbl:1184:1186"
        node3 -->|"No"| node4["Move entry up table"]
        click node4 openCode "track-a/FQHCCAL.cbl:1235:1237"
        node4 --> node3
        node3 -->|"Yes"| node5["Update flags and charges"]
        click node5 openCode "track-a/FQHCCAL.cbl:1196:1197"
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section manages the insertion of a new daily summary entry, ensuring it is placed in the correct chronological order and initialized with the necessary information for further processing.

| Rule ID | Category        | Rule Name                                          | Description                                                                                                                                   | Implementation Details                                                                                                                              |
| ------- | --------------- | -------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Increment entry count                              | When a new daily summary entry is added, the total count of entries is increased by one.                                                      | The count is incremented by 1. The maximum number of entries is 450, as defined by the table structure.                                             |
| BR-002  | Calculation     | Initialize new summary entry                       | Each new daily summary entry is initialized before being populated with data.                                                                 | The entry is cleared of any previous data before being used. All fields are set to their default or empty values as defined by the table structure. |
| BR-003  | Calculation     | Update summary entry with service date and charges | After insertion, the new daily summary entry is updated with the service date and relevant flags and charges based on line-level information. | The service date is an 8-digit number. Flags and charges are updated according to the business logic in the flag and charge update routine.         |
| BR-004  | Decision Making | Chronological insertion of summary entry           | A new daily summary entry is inserted in chronological order based on the service date, ensuring the table remains sorted by date.            | Entries are ordered by an 8-digit date field. The new entry is positioned so that all earlier entries have a date less than or equal to its date.   |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1164" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3520-ADD-ENTRY`, we bump up the entry count, set the index to the new slot, and initialize it. Then we call 3540-STAGE-ENTRY to shift entries down if needed so the new one lands in the right date order. After that, we set the date and prep the entry for flag and charge updates.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1182" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After initializing the new entry, we call 3540-STAGE-ENTRY to shift existing entries down until the new one is in the right spot by date. This keeps the table sorted and avoids clobbering data.

```cobol
             PERFORM 3540-STAGE-ENTRY
                THRU 3540-STAGE-ENTRY-EXIT
                  UNTIL W-DS-INDX = 1 OR
                     HL-LINE-SRVC-DATE NOT <
                       W-DS-DATE (W-DS-INDX - 1).
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1233" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3540-STAGE-ENTRY` just shifts entries down one slot at a time, copying each entry to the next index and moving the pointer back. This way, we open up the right spot for the new entry without losing anything.

```cobol
       3540-STAGE-ENTRY.

             MOVE W-DAY-SUM-ENTRY (W-DS-INDX - 1) TO
                  W-DAY-SUM-ENTRY (W-DS-INDX).
             SET  W-DS-INDX DOWN BY 1.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1191" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After shifting entries in 3540-STAGE-ENTRY, we're back in 3520-ADD-ENTRY. Now we set HL-DS-DATE to the service line date and call 3550-UPDATE-FLAGS-CHARGES to fill in the flags and charges for this new day summary entry.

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

### Updating Day Summary Flags and Charges

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Update flags and charges for
visit line"]
    click node1 openCode "track-a/FQHCCAL.cbl:1251:1252"
    node1 --> node2{"Type of visit line?"}
    click node2 openCode "track-a/FQHCCAL.cbl:1256:1256"
    node2 -->|"Medical"| node3["Add to medical charges and mark paid if
applicable"]
    click node3 openCode "track-a/FQHCCAL.cbl:1257:1261"
    node2 -->|"Mental health"| node4["Add to mental health charges and mark
paid if applicable"]
    click node4 openCode "track-a/FQHCCAL.cbl:1267:1271"
    node2 -->|"MOD59"| node5["Add to MOD59 charges and mark paid if
applicable"]
    click node5 openCode "track-a/FQHCCAL.cbl:1277:1281"
    node2 -->|"Package encounter (no additional
payment)"| node6["Mark other package line present"]
    click node6 openCode "track-a/FQHCCAL.cbl:1286:1287"
    node2 -->|"Preventive package (no additional
payment)"| node7["Mark preventive line present and add to
preventive charges"]
    click node7 openCode "track-a/FQHCCAL.cbl:1292:1296"
    node3 --> node8["Record day summary"]
    node4 --> node8
    node5 --> node8
    node6 --> node8
    node7 --> node8
    click node8 openCode "track-a/FQHCCAL.cbl:1301:1301"
    node8 --> node9["End"]
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section updates the daily summary for a visit by adjusting charge totals and setting presence flags based on the type and payment status of the visit line. The updated summary is then stored for later use in payment and reporting processes.

| Rule ID | Category        | Rule Name                                              | Description                                                                                                                                                                                          | Implementation Details                                                                                                                                                                                                                                                                                 |
| ------- | --------------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Medical line accumulation and paid flag                | When a medical visit line is processed, add the line's covered charges to the medical charges total for the day. If the line is marked as paid, set the medical paid line flag to 'Y'.               | Medical line type is identified by value '01'. Paid line indicators are '10', '13', or '14'. The medical charges total is a numeric field (11 digits, 2 decimals). The paid flag is a single character ('Y' for present).                                                                              |
| BR-002  | Calculation     | Mental health line accumulation and paid flag          | When a mental health visit line is processed, add the line's covered charges to the mental health charges total for the day. If the line is marked as paid, set the mental paid line flag to 'Y'.    | Mental health line type is identified by value '02'. Paid line indicators are '10', '13', or '14'. The mental charges total is a numeric field (11 digits, 2 decimals). The paid flag is a single character ('Y' for present).                                                                         |
| BR-003  | Calculation     | MOD59 line accumulation and paid flag                  | When a MOD59 visit line is processed, add the line's covered charges to the MOD59 charges total for the day. If the line is marked as paid, set the MOD59 paid line flag to 'Y'.                     | MOD59 line type is identified by value '03'. Paid line indicators are '10', '13', or '14'. The MOD59 charges total is a numeric field (11 digits, 2 decimals). The paid flag is a single character ('Y' for present).                                                                                  |
| BR-004  | Calculation     | Preventive package line accumulation and presence flag | When a preventive package line with no additional payment is processed, set the preventive line presence flag to 'Y' and add the line's covered charges to the preventive charges total for the day. | No additional payment is indicated by value '12'. Preventive package is indicated by value '6'. The preventive charges total is a numeric field (11 digits, 2 decimals). The presence flag is a single character ('Y' for present).                                                                    |
| BR-005  | Decision Making | Other package line presence flag                       | When a package encounter line with no additional payment is processed, set the other package line presence flag to 'Y'. No charges are added for this line type.                                     | No additional payment is indicated by value '12'. Package encounter is indicated by value '5'. The presence flag is a single character ('Y' for present). No charge total is affected.                                                                                                                 |
| BR-006  | Writing Output  | Write updated day summary to table                     | After all updates for the current visit line, the day's summary entry is written back to the summary table at the current index, ensuring all changes are saved for later processing.                | The summary table entry includes fields for date (8-digit number), base payment rate (7 digits, 2 decimals), GAF (5 digits, 3 decimals), add-on payment rate (6 digits, 4 decimals), medical/mental/MOD59/preventive charges (11 digits, 2 decimals each), and presence flags (single character each). |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1251" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `3550-UPDATE-FLAGS-CHARGES`, we update the right charge totals and set flags based on the line type and payment indicator. Medical, mental, and mod59 lines each get their own accumulator and flag if paid. For certain package lines, we set presence flags. At the end, the updated summary is written back to the table.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1266" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After handling medical lines, we do the same for mental lines—add charges to the mental total and set the paid flag if needed. This keeps mental visits tracked apart from medical.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1276" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after mental lines, we handle MOD59 lines—same pattern: add charges to the MOD59 total and set the paid flag if the line qualifies. Keeps everything separated for payment logic.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1286" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For lines with no extra payment and a package encounter, we just set a flag to mark their presence. This helps downstream logic know these lines exist, even if they don't affect payment.

```cobol
             IF NO-ADDTNL-PYMT AND PKG-ENCOUNTER
                SET OTHER-PKG-LINE-PRESENT TO TRUE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1292" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the flag and charge updates, we write HL-DAY-SUMMARY back to the summary table at the current index. This makes sure all the latest info for the day is stored for later use.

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

### Updating Existing Day Summary Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is the day summary entry date equal to
the service date?"}
    click node1 openCode "track-a/FQHCCAL.cbl:1150:1152"
    node1 -->|"Yes"| node2["Update day summary entry to reflect
latest claim line information"]
    click node2 openCode "track-a/FQHCCAL.cbl:1209:1220"
    node1 -->|"No"| node3["No update; summary remains unchanged"]
    click node3 openCode "track-a/FQHCCAL.cbl:1150:1152"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that all claim lines for the same service date are aggregated into a single day summary entry, updating totals and flags as new lines are processed.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                                                                 | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| ------- | --------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Aggregate same-day claim lines | When a claim line's service date matches the date of an existing day summary entry, the summary entry is updated to reflect the latest claim line information, ensuring all lines for the day are combined. | The day summary entry includes fields for date (8-digit number), base payment rate (7-digit number with 2 decimals), geographic adjustment factor (5-digit number with 3 decimals), add-on payment rate (6-digit number with 4 decimals), total medical charges (11-digit number with 2 decimals), total mental charges (11-digit number with 2 decimals), total MOD59 charges (11-digit number with 2 decimals), total preventive charges (11-digit number with 2 decimals), and several single-character flags for paid line types. |
| BR-002  | Decision Making | No update for unmatched dates  | If a claim line's service date does not match any existing day summary entry, no update is performed and the summary remains unchanged for that date.                                                       | No changes are made to the summary entry fields if there is no matching date.                                                                                                                                                                                                                                                                                                                                                                                                                                                         |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1150" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 3510-SEARCH-DAY-SUM-TBL, if we find a matching date, we call 3530-UPDATE-ENTRY to update the existing summary entry with the current line's data. This way, all lines for the same day are combined.

```cobol
                WHEN W-DS-DATE (W-DS-INDX) = HL-LINE-SRVC-DATE
                   PERFORM 3530-UPDATE-ENTRY
                      THRU 3530-UPDATE-ENTRY-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1209" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`3530-UPDATE-ENTRY` grabs the existing summary entry into HL-DAY-SUMMARY, then calls 3550-UPDATE-FLAGS-CHARGES to add the new line's data. This way, all updates for the day are handled in one place before saving.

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

## Finalizing Claim-Level Adjustments

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Apply geographic adjustment factor to
claim"]
    click node1 openCode "track-a/FQHCCAL.cbl:689:690"
    node1 --> node2{"Are there any service lines?
(W-DAY-SUM-MAX > 0)"}
    click node2 openCode "track-a/FQHCCAL.cbl:703:703"
    node2 -->|"Yes"| node3["Process each service line"]
    node2 -->|"No"| node5["Finalize and output claim data"]
    click node5 openCode "track-a/FQHCCAL.cbl:716:717"
    subgraph loop1["For each service line (1 to
I-SRVC-LINE-CNT)"]
      node3 --> node4["Process line for pricing and adjustments"]
      click node4 openCode "track-a/FQHCCAL.cbl:704:705"
      node4 --> node3
    end
    node3 --> node5
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes claim-level adjustments by applying the latest geographic adjustment factor and processing each service line for pricing and adjustments, before outputting the completed claim data.

| Rule ID | Category        | Rule Name                         | Description                                                                                                   | Implementation Details                                                                                          |
| ------- | --------------- | --------------------------------- | ------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Set claim-level GAF               | Set the claim-level geographic adjustment factor to the value from the latest entry in the day summary table. | The adjustment factor is a number with 1 digit before and 4 digits after the decimal (e.g., 9.9999).            |
| BR-002  | Calculation     | Iterate and process service lines | For each service line, perform pricing and adjustment calculations before finalizing the claim.               | Service lines are processed in sequence from 1 to the total number of service lines indicated in the input.     |
| BR-003  | Decision Making | Process service lines if present  | If there are any day summary entries, process each service line for pricing and adjustments.                  | The number of service lines is determined by the input field, with a maximum of 450 lines.                      |
| BR-004  | Writing Output  | Finalize and output claim data    | After processing service lines or if there are no service lines, finalize and output the claim data.          | The finalized claim data includes all calculated adjustments and is prepared for output in the required format. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="689" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Just back from 3000-VALIDATE-LINE in 2000-PROCESS-CLAIM, we grab the latest GAF from the day summary table and set it at the claim level. This sets up the adjustment factor for final payment calculations.

```cobol
             SET W-DS-INDX TO W-DAY-SUM-MAX.
             MOVE W-DS-GAF (W-DS-INDX) TO HC-GEO-ADJ-FACT.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="703" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After setting the claim-level GAF, 2000-PROCESS-CLAIM checks if we have any day summary entries. If so, we loop through all lines again, calling 4000-PROCESS-LINE to handle payment, coinsurance, and output for each line. This is where the actual payment logic happens.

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

## Calculating and Outputting Line Payments

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is line return code >= 10?"}
    click node1 openCode "track-a/FQHCCAL.cbl:1320:1321"
    node1 -->|"Yes"| node6["Stop processing line"]
    click node6 openCode "track-a/FQHCCAL.cbl:1321:1321"
    node1 -->|"No"| node2{"Is line not paid or telehealth?"}
    click node2 openCode "track-a/FQHCCAL.cbl:1333:1334"
    node2 -->|"Yes"| node7["Mark line as not paid"]
    click node7 openCode "track-a/FQHCCAL.cbl:1334:1334"
    node2 -->|"No"| node3{"No additional payment and package
encounter/preventive?"}
    click node3 openCode "track-a/FQHCCAL.cbl:1340:1341"
    node3 -->|"Yes"| node8["Mark line as no additional payment"]
    click node8 openCode "track-a/FQHCCAL.cbl:1341:1341"
    node3 -->|"No"| node4{"Is line paid?"}
    click node4 openCode "track-a/FQHCCAL.cbl:1348:1352"
    node4 -->|"Yes"| node5["Accumulating Claim Totals"]
    
    node4 -->|"No"| node9["Continue"]
    click node9 openCode "track-a/FQHCCAL.cbl:1362:1364"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "Calculating Line Payment Amounts"
node5:::HeadingStyle
click node5 goToHeading "Handling Coinsurance and Reimbursement by Line Type"
node5:::HeadingStyle
click node5 goToHeading "Adjusting Coinsurance for Mixed Line Types"
node5:::HeadingStyle
click node5 goToHeading "Adjusting Coinsurance for Preventive Charges"
node5:::HeadingStyle
click node5 goToHeading "Accumulating Claim Totals"
node5:::HeadingStyle
```

This section governs the business logic for processing individual service lines within a claim, determining their payment status, calculating payment and coinsurance amounts, and producing the corresponding output records. It ensures that only eligible lines are paid, while others are flagged or excluded according to business rules.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                                                                 | Implementation Details                                                                                                                                                                                                                                  |
| ------- | --------------- | ------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Process paid lines with summary data | If a service line is paid, the program retrieves the day summary record for the line's service date. If found, payment, coinsurance, and claim total calculations are performed and the results are included in the output. | Paid lines are processed using the corresponding day summary data. Calculations for payment, coinsurance, and claim totals are performed and included in the output record. If the summary record is not found, payment is not calculated for the line. |
| BR-002  | Decision Making | Skip non-payable lines               | If a service line's return code is 10 or higher, the line is not processed for payment or output and is skipped.                                                                                                            | A return code of 10 or higher indicates a non-covered line, zero MA plan amount, or invalid IOCE flag. Such lines are excluded from further processing and output.                                                                                      |
| BR-003  | Decision Making | Flag informational lines             | If a service line is not paid or is telehealth, it is flagged as informational with a return code of 08 and included in the output as not paid.                                                                             | Return code 08 is used to indicate informational lines that are not paid but are still included in the output. The output record includes this code for tracking purposes.                                                                              |
| BR-004  | Decision Making | Flag non-paid packaged lines         | If a service line receives no additional payment and is a package encounter or preventive line, it is flagged as a non-paid packaged line with a return code of 09.                                                         | Return code 09 is used to indicate non-paid packaged lines. The output record includes this code for tracking and reporting.                                                                                                                            |
| BR-005  | Writing Output  | Output line results and reset state  | After processing each line, the calculated results are moved to the output record, and the hold variables are cleared to prepare for the next line.                                                                         | The output record includes payment, add-on payment, coinsurance, and return code fields. Hold variables are reset to ensure clean state for the next line.                                                                                              |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1314" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4000-PROCESS-LINE`, we bail out early for any line with a return code 10 or higher. These are lines that shouldn't be paid or processed further, so we just skip them.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1327" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After skipping non-payable lines, we copy the current service line to HL-SERVICE-LINE. This makes the rest of the processing easier since we don't have to keep using array indexes.

```cobol
             MOVE I-SERVICE-LINE (LN-SUB) TO HL-SERVICE-LINE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1333" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the line is not paid or is telehealth, we set the return code to 08. This flags it as informational—no payment, but still tracked in the output.

```cobol
             IF NOT-PAID OR TELEHEALTH
                MOVE 08 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1340" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For lines that are packaged and get no extra payment, we set the return code to 09. This keeps them in the output as non-paid packaged lines.

```cobol
             IF NO-ADDTNL-PYMT AND (PKG-ENCOUNTER OR PKG-PREVENTIVE)
                MOVE 09 TO HL-LITEM-RETURN-CODE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1348" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For paid lines, we grab the day summary record for the line's date, then run through payment, coinsurance, and claim total calculations. This makes sure each paid line is processed with the right rates and data.

```cobol
             IF PAID-LINE
                PERFORM 4100-GET-DAY-SUM-REC
                   THRU 4100-GET-DAY-SUM-REC-EXIT
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1387" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4100-GET-DAY-SUM-REC` searches for the line's service date in the summary table. If it finds a match, it copies the entry to HL-DAY-SUMMARY for calculations. If not, we just skip payment for that line.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1352" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Just back from 4100-GET-DAY-SUM-REC in 4000-PROCESS-LINE, if the summary date is valid, we run payment, coinsurance, and total updates. Then we move the results to the output and clear the hold variables for the next line.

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
    node1["Start line payment calculation"]
    click node1 openCode "track-a/FQHCCAL.cbl:1421:1426"
    node1 --> node2{"Line payment type?"}
    click node2 openCode "track-a/FQHCCAL.cbl:1426:1434"
    node2 -->|"Encounter or GFTF"| node3["Calculate PPS rate: base payment rate *
geographic adjustment factor"]
    click node3 openCode "track-a/FQHCCAL.cbl:1427:1428"
    node2 -->|"With Add-on"| node4["Calculate PPS rate with add-on and
add-on payment"]
    click node4 openCode "track-a/FQHCCAL.cbl:1435:1440"
    node2 -->|"Other"| node5{"Is MA claim with specific revenue code?"}
    click node5 openCode "track-a/FQHCCAL.cbl:1447:1465"
    node5 -->|"Yes"| node6{"Is PPS rate greater than plan amount?"}
    click node6 openCode "track-a/FQHCCAL.cbl:1452:1463"
    node6 -->|"Yes"| node7["Supplemental payment: PPS rate - plan
amount, return code 06"]
    click node7 openCode "track-a/FQHCCAL.cbl:1453:1455"
    node6 -->|"No"| node8["No supplemental payment, return code 07"]
    click node8 openCode "track-a/FQHCCAL.cbl:1461:1462"
    node5 -->|"No"| node9{"Line type?"}
    click node9 openCode "track-a/FQHCCAL.cbl:1472:1504"
    node9 -->|"Medical"| node10{"Are total medical charges less than PPS
rate?"}
    click node10 openCode "track-a/FQHCCAL.cbl:1473:1477"
    node10 -->|"Yes"| node11["Payment = total medical charges"]
    click node11 openCode "track-a/FQHCCAL.cbl:1474:1474"
    node10 -->|"No"| node12["Payment = PPS rate"]
    click node12 openCode "track-a/FQHCCAL.cbl:1476:1476"
    node9 -->|"Mental"| node13{"Are total mental charges less than PPS
rate?"}
    click node13 openCode "track-a/FQHCCAL.cbl:1486:1490"
    node13 -->|"Yes"| node14["Payment = total mental charges"]
    click node14 openCode "track-a/FQHCCAL.cbl:1487:1487"
    node13 -->|"No"| node15["Payment = PPS rate"]
    click node15 openCode "track-a/FQHCCAL.cbl:1489:1489"
    node9 -->|"MOD59"| node16{"Are total MOD59 charges less than PPS
rate?"}
    click node16 openCode "track-a/FQHCCAL.cbl:1499:1503"
    node16 -->|"Yes"| node17["Payment = total MOD59 charges"]
    click node17 openCode "track-a/FQHCCAL.cbl:1500:1500"
    node16 -->|"No"| node18["Payment = PPS rate"]
    click node18 openCode "track-a/FQHCCAL.cbl:1502:1502"
    node3 --> node19{"Assign return code for Encounter or GFTF"}
    click node19 openCode "track-a/FQHCCAL.cbl:1518:1543"
    node4 --> node20{"Assign return code for Add-on"}
    click node20 openCode "track-a/FQHCCAL.cbl:1527:1534"
    node11 --> node19
    node12 --> node19
    node14 --> node19
    node15 --> node19
    node17 --> node19
    node18 --> node19
    node7 --> node21["End"]
    click node21 openCode "track-a/FQHCCAL.cbl:1464:1465"
    node8 --> node21
    node19 --> node21
    node20 --> node21
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the payment amount for each claim line, determines any supplemental or add-on payments, and assigns a return code to indicate the payment logic used.

| Rule ID | Category        | Rule Name                               | Description                                                                                                                                                                                                                                 | Implementation Details                                                                                                                           |
| ------- | --------------- | --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | PPS rate calculation for Encounter/GFTF | For Encounter or GFTF lines, the PPS rate is calculated as the base payment rate multiplied by the geographic adjustment factor. The payment amount is set to the PPS rate unless capped by actual charges.                                 | Return codes: 01 (payment equals PPS rate), 02 (payment capped at charges), 21/22 for GFTF. PPS rate is a numeric value rounded to two decimals. |
| BR-002  | Calculation     | Add-on payment calculation              | For lines with add-on payment, the PPS rate is calculated as base rate times geographic adjustment factor, then multiplied by the add-on rate. The add-on payment is the difference between the pre-add-on PPS rate and the final PPS rate. | Add-on payment is a numeric value rounded to two decimals. Return codes: 05 (payment equals PPS rate), 02 (payment capped at charges).           |
| BR-003  | Decision Making | MA plan supplemental payment            | For MA plan lines with revenue code '0519', if the PPS rate exceeds the plan amount, the supplemental payment is the difference and return code 06 is assigned. If not, payment is zero and return code 07 is assigned.                     | Supplemental payment is a numeric value rounded to two decimals. Return codes: 06 (supplemental payment made), 07 (no supplemental payment).     |
| BR-004  | Decision Making | Medical line payment cap                | For medical lines, payment is the lesser of the PPS rate or the total medical charges for the day.                                                                                                                                          | Payment is a numeric value rounded to two decimals. Total medical charges include covered charges.                                               |
| BR-005  | Decision Making | Mental line payment cap                 | For mental lines, payment is the lesser of the PPS rate or the total mental charges for the day.                                                                                                                                            | Payment is a numeric value rounded to two decimals. Total mental charges include covered charges.                                                |
| BR-006  | Decision Making | MOD59 line payment cap                  | For MOD59 lines, payment is the lesser of the PPS rate or the total MOD59 charges for the day.                                                                                                                                              | Payment is a numeric value rounded to two decimals. Total MOD59 charges include covered charges.                                                 |
| BR-007  | Writing Output  | Return code assignment                  | Return codes are assigned based on payment logic: 01 if payment equals PPS rate for Encounter, 02 if capped at charges, 05 for add-on lines matching PPS rate, 21/22 for GFTF lines, and 06/07 for MA plan supplemental payments.           | Return codes: 01, 02, 05, 06, 07, 21, 22. Codes are two-digit numbers indicating payment logic.                                                  |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1421" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4200-CALC-LINE-PYMT`, we calculate the PPS rate. For regular lines, it's just base rate times GAF. For add-on lines, we multiply again by the add-on rate and track the add-on payment separately.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1434" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on lines, we first get the base PPS rate, then apply the add-on multiplier, and the difference is the add-on payment. This keeps the calculations clear and traceable.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1447" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For MA plan lines, if the PPS rate beats the plan amount, we pay the difference and set code 06. If not, payment is zero and code 07 is set. This handles the wrap-around logic for MA claims.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1472" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For medical lines, we pay whichever is less: the PPS rate or the day's total charges. This keeps payments capped at the actual charge amount.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1485" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Same deal for mental lines—pay the lower of the PPS rate or the day's mental charges. Keeps things consistent across line types.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1498" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For MOD59 lines, again, we pay the lesser of the PPS rate or the MOD59 charge total. Keeps each line type's payment in check.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1518" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After calculating payment, we set the return code based on how the payment was determined. If it matches the PPS rate, it's code 01 or 05; if it's capped at charges, it's code 02 and add-on is zeroed.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1527" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For add-on lines, if payment matches the PPS rate, we set code 05. If not, it's code 02 and the add-on payment is set to zero.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1536" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GFTF lines, if payment matches the PPS rate, we set code 21. If not, it's code 22 and the add-on payment is zeroed out. This flags exactly how the payment was figured.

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

### Handling Coinsurance and Reimbursement by Line Type

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this an MA plan claim line with
special revenue code?"}
    click node1 openCode "track-a/FQHCCAL.cbl:1563:1567"
    node1 -->|"Yes"| node2["Set coinsurance to 0 and reimbursement
to payment amount"]
    click node2 openCode "track-a/FQHCCAL.cbl:1564:1566"
    node1 -->|"No"| node3["Handling Mixed Preventive and Other Package Lines"]
    
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Handling Mixed Preventive and Other Package Lines"
node3:::HeadingStyle
```

This section determines how coinsurance and reimbursement are calculated for each claim line, applying special rules for MA plan lines with a specific revenue code and for preventive service lines. It ensures compliance with Medicare rules and organizational policy for these scenarios.

| Rule ID | Category        | Rule Name                                     | Description                                                                                                                                                                                                | Implementation Details                                                                                                                           |
| ------- | --------------- | --------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Standard coinsurance for non-preventive lines | If a claim line does not involve preventive services, coinsurance is calculated as 20% of the payment amount, rounded to the nearest cent.                                                                 | Coinsurance is calculated as 20% (0.20) of the payment amount, rounded. Output is a number with two decimal places (cents).                      |
| BR-002  | Decision Making | MA plan special revenue code handling         | When a claim line is part of a Medicare Advantage (MA) plan and has the revenue code '0519', the coinsurance is set to zero and the reimbursement amount is set equal to the payment amount for that line. | The revenue code value is '0519'. Coinsurance is set to 0 (number). Reimbursement is set to the payment amount (number, same format as payment). |
| BR-003  | Decision Making | All preventive lines handling                 | If all lines are preventive and there are no other package lines, coinsurance is set to zero and a return code is updated to reflect this scenario.                                                        | Coinsurance is set to 0 (number). The return code is updated (format: number, two digits).                                                       |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1558" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4300-CALC-COIN-REIM`, we first check if the line is an MA plan with the right revenue code. If so, coinsurance is zero and reimbursement matches the payment, then we exit. Otherwise, we branch based on whether preventive services are present, setting up the right calculation path for coinsurance and reimbursement.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1573" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if there are no preventive lines, we call 4320-STANDARD-COIN to apply the usual 20% coinsurance calculation. This keeps the logic clean—only regular lines get the standard treatment.

```cobol
             IF NOT PREVENTIVE-LINE-PRESENT
                PERFORM 4320-STANDARD-COIN
                   THRU 4320-STANDARD-COIN-EXIT
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1619" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4320-STANDARD-COIN` just multiplies the payment by 0.20 and rounds it to get the coinsurance. No surprises—this is the default Medicare rule.

```cobol
       4320-STANDARD-COIN.

             COMPUTE HL-LITEM-COIN ROUNDED =
                     HL-LITEM-PYMT * W-COIN-RATE.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1582" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4300-CALC-COIN-REIM, if only preventive lines are present (and no other package lines), we call 4330-ALL-PREVENTIVE to set coinsurance to zero and update the return code for these cases.

```cobol
             IF PREVENTIVE-LINE-PRESENT AND
                NOT OTHER-PKG-LINE-PRESENT

                PERFORM 4330-ALL-PREVENTIVE
                   THRU 4330-ALL-PREVENTIVE-EXIT
             END-IF.
```

---

</SwmSnippet>

#### Zeroing Coinsurance for All-Preventive Lines

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Reset coinsurance amount to 0 for
preventive claim line item"]
    click node1 openCode "track-a/FQHCCAL.cbl:1638:1639"
    node1 --> node2{"Is the claim line status 01 or 05?"}
    click node2 openCode "track-a/FQHCCAL.cbl:1640:1642"
    node2 -->|"Yes"| node3["Mark claim line as preventive (status
03)"]
    click node3 openCode "track-a/FQHCCAL.cbl:1641:1642"
    node2 -->|"No"| node4{"Is the claim line status 02?"}
    click node4 openCode "track-a/FQHCCAL.cbl:1644:1646"
    node4 -->|"Yes"| node5["Mark claim line as alternate preventive
(status 04)"]
    click node5 openCode "track-a/FQHCCAL.cbl:1645:1646"
    node4 -->|"No"| node6["End"]
    click node6 openCode "track-a/FQHCCAL.cbl:1636:1646"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that all claim line items classified as preventive have their coinsurance reset to zero and are flagged with the appropriate preventive status code. This supports business requirements for zero cost-sharing on preventive services.

| Rule ID | Category        | Rule Name                             | Description                                                                                                               | Implementation Details                                                                                                               |
| ------- | --------------- | ------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Zero coinsurance for preventive lines | Set the coinsurance amount to zero for any claim line processed in this section, regardless of its original value.        | The coinsurance amount is set to 0. This applies to all claim lines in this context, regardless of their previous coinsurance value. |
| BR-002  | Decision Making | Mark as preventive status             | If the claim line status code is 01 or 05, update the status code to 03 to indicate it is a preventive service line.      | Status code 01 or 05 is remapped to 03. The status code is a two-digit number.                                                       |
| BR-003  | Decision Making | Mark as alternate preventive status   | If the claim line status code is 02, update the status code to 04 to indicate it is an alternate preventive service line. | Status code 02 is remapped to 04. The status code is a two-digit number.                                                             |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1636" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4330-ALL-PREVENTIVE`, we set coinsurance to zero and remap the return code for all-preventive lines. This flags the line as handled under the preventive rule.

```cobol
       4330-ALL-PREVENTIVE.

             MOVE 0 TO HL-LITEM-COIN.

             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1644" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After zeroing coinsurance, we update the return code again if needed, so the output clearly marks this as a preventive service line.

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
    node1 -->|"Yes"| node2["Apply special preventive package logic"]
    node2 --> node3["Calculate reimbursement: payment -
coinsurance"]
    node1 -->|"No"| node3
    click node1 openCode "track-a/FQHCCAL.cbl:1593:1594"
    click node2 openCode "track-a/FQHCCAL.cbl:1596:1598"
    click node3 openCode "track-a/FQHCCAL.cbl:1604:1605"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how to process claim lines when both preventive and other package lines are present, and calculates the reimbursement amount for each line.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                     | Implementation Details                                                                                                                                                                                                                                           |
| ------- | --------------- | ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Reimbursement calculation     | The reimbursement amount for each claim line is calculated as the payment amount minus the coinsurance amount.                                                  | The reimbursement is calculated as a number (payment minus coinsurance). No additional adjustments are made in this step, and the result is stored for each claim line. The calculation applies regardless of the presence of preventive or other package lines. |
| BR-002  | Decision Making | Mixed package line adjustment | When both preventive and other package lines are present in the claim, special preventive package logic is applied before calculating the reimbursement amount. | The presence of preventive and other package lines is determined by their respective indicators. The special logic is applied prior to reimbursement calculation. No specific output format is altered by this rule.                                             |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1593" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 4300-CALC-COIN-REIM, if both preventive and other package lines are present, we call 4340-SOME-PREVENTIVE to decide if the line gets standard coinsurance or an adjustment for preventive charges. After that, we always set reimbursement as payment minus coinsurance.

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

### Adjusting Coinsurance for Mixed Line Types

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is this a mental line with a paid
medical line present, or a MOD 59 line
with a paid medical or mental line
present on the same day?"}
    node1 -->|"Yes"| node2["Call 4320-STANDARD-COIN (Apply standard
coinsurance adjustment)"]
    node1 -->|"No"| node3["Call 4341-ADJ-FOR-PREVENTIVE (Apply
preventive adjustment)"]
    click node1 openCode "track-a/FQHCCAL.cbl:1667:1672"
    click node2 openCode "track-a/FQHCCAL.cbl:1670:1671"
    click node3 openCode "track-a/FQHCCAL.cbl:1680:1681"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a claim line should receive a standard coinsurance adjustment or a preventive adjustment, based on the type of line and the presence of paid lines of certain types on the same day.

| Rule ID | Category        | Rule Name                                   | Description                                                                                                                                                                                                        | Implementation Details                                                                                                                                                                                            |
| ------- | --------------- | ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Mental line with paid medical line          | If the current line is a mental line and a paid medical line is present on the same day, apply the standard coinsurance adjustment.                                                                                | Mental line is indicated by the value '02'. Paid medical line is indicated by the value 'Y'. The standard coinsurance adjustment is applied by invoking the standard adjustment process.                          |
| BR-002  | Decision Making | MOD59 line with paid medical or mental line | If the current line is a MOD59 line and a paid medical or paid mental line is present on the same day, apply the standard coinsurance adjustment.                                                                  | MOD59 line is indicated by the value '03'. Paid medical or mental line is indicated by the value 'Y'. The standard coinsurance adjustment is applied by invoking the standard adjustment process.                 |
| BR-003  | Decision Making | Preventive adjustment for other lines       | If the current line does not meet the criteria for standard coinsurance adjustment (not a mental line with paid medical line, nor a MOD59 line with paid medical or mental line), apply the preventive adjustment. | This includes medical lines, mental lines without a paid medical line, and MOD59 lines without a paid medical or mental line. The preventive adjustment is applied by invoking the preventive adjustment process. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1660" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4340-SOME-PREVENTIVE` checks if the line should get standard coinsurance (mental with medical paid, or MOD59 with medical/mental paid). If not, we call 4341-ADJ-FOR-PREVENTIVE to adjust coinsurance based on preventive charges.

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
    click node1 openCode "track-a/FQHCCAL.cbl:1702:1716"
    node1 -->|"Yes"| node2["Adjust coinsurance: (Line payment -
Preventive charges) * 20%"]
    click node2 openCode "track-a/FQHCCAL.cbl:1704:1708"
    node1 -->|"No"| node3["Set coinsurance to 0%"]
    click node3 openCode "track-a/FQHCCAL.cbl:1715:1715"
    node2 --> node4{"Is return code 01 or 05?"}
    click node4 openCode "track-a/FQHCCAL.cbl:1722:1724"
    node3 --> node4
    node4 -->|"Yes"| node5["Update return code to 03"]
    click node5 openCode "track-a/FQHCCAL.cbl:1723:1723"
    node4 -->|"No"| node6{"Is return code 02?"}
    click node6 openCode "track-a/FQHCCAL.cbl:1726:1728"
    node5 --> node6
    node6 -->|"Yes"| node7["Update return code to 04"]
    click node7 openCode "track-a/FQHCCAL.cbl:1727:1727"
    node6 -->|"No"| node8["Business logic complete"]
    click node8 openCode "track-a/FQHCCAL.cbl:1728:1728"
    node7 --> node8
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the coinsurance amount for claim lines with preventive charges and updates the return code to indicate preventive processing where applicable.

| Rule ID | Category        | Rule Name                                                  | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                                   |
| ------- | --------------- | ---------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Coinsurance after preventive deduction                     | If the payment for a claim line is greater than the total preventive charges, subtract the preventive charges from the payment and apply a 20% coinsurance rate to the remainder. | The coinsurance rate is 20%. The total preventive charges are the sum of preventive charges and covered charges. The output coinsurance amount is a number, rounded to the nearest cent. |
| BR-002  | Calculation     | Zero coinsurance for preventive coverage                   | If the payment for a claim line is less than or equal to the total preventive charges, set the coinsurance amount to zero.                                                        | The output coinsurance amount is set to zero. The total preventive charges are the sum of preventive charges and covered charges.                                                        |
| BR-003  | Decision Making | Return code update for preventive adjustment (01/05 to 03) | After coinsurance adjustment, if the return code for the claim line is 01 or 05, update it to 03 to indicate preventive processing.                                               | Return code values: 01 and 05 indicate standard paid codes; 03 indicates preventive adjustment.                                                                                          |
| BR-004  | Decision Making | Return code update for preventive adjustment (02 to 04)    | After coinsurance adjustment, if the return code for the claim line is 02, update it to 04 to indicate a preventive adjustment for output.                                        | Return code value 02 is updated to 04 to flag the preventive adjustment for output.                                                                                                      |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1696" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `4341-ADJ-FOR-PREVENTIVE`, if the payment is more than preventive charges, we subtract those charges first, then apply the 20% coinsurance. If not, coinsurance is zero.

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

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1722" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After adjusting coinsurance, we update the return code to mark the line as preventive if it was previously a standard paid code.

```cobol
             IF HL-LITEM-RETURN-CODE = 01 OR 05
                MOVE 03 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1726" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if the return code was 02, we set it to 04 to flag the preventive adjustment for output.

```cobol
             IF HL-LITEM-RETURN-CODE = 02
                MOVE 04 TO HL-LITEM-RETURN-CODE
             END-IF.
```

---

</SwmSnippet>

### Accumulating Claim Totals

This section ensures that the claim-level totals for payment, coinsurance, and reimbursement are kept up to date by accumulating the values from each processed line. This supports accurate claim-level reporting and payment calculations.

| Rule ID | Category    | Rule Name                      | Description                                                                                     | Implementation Details                                                                                                                                        |
| ------- | ----------- | ------------------------------ | ----------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Accumulate claim payment       | Add the current line's payment amount to the running total for the claim's payment.             | The payment amount is a number with up to 9 digits and 2 decimal places. The running total is updated by adding the current line's payment value.             |
| BR-002  | Calculation | Accumulate claim coinsurance   | Add the current line's coinsurance amount to the running total for the claim's coinsurance.     | The coinsurance amount is a number with up to 9 digits and 2 decimal places. The running total is updated by adding the current line's coinsurance value.     |
| BR-003  | Calculation | Accumulate claim reimbursement | Add the current line's reimbursement amount to the running total for the claim's reimbursement. | The reimbursement amount is a number with up to 9 digits and 2 decimal places. The running total is updated by adding the current line's reimbursement value. |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1741" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`4400-UPDATE-CLAIM-TOTALS` adds the current line's payment, coinsurance, and reimbursement to the running claim totals. This keeps the claim-level output up to date for reporting and payment.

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
    node1["Transfer calculated claim results
(payment, coinsurance, adjustment
factor, return code) to output record"] --> node2["Reset claim-level calculation variables
for next claim"]
    click node1 openCode "track-a/FQHCCAL.cbl:1768:1768"
    click node2 openCode "track-a/FQHCCAL.cbl:1769:1769"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes the claim-level results and prepares the output record for the contractor, ensuring that each claim's results are output and that calculation variables are reset for the next claim.

| Rule ID | Category       | Rule Name                     | Description                                                                                                                                                                            | Implementation Details                                                                                                                                                                                                                                                                                                                                                        |
| ------- | -------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Writing Output | Output claim results          | The output record for the contractor includes the finalized claim-level results: calculation version, total payment, total coinsurance, geographic adjustment factor, and return code. | The output record contains: calculation version (string, 7 bytes), total payment (number, 11 bytes with 2 decimal places), total coinsurance (number, 11 bytes with 2 decimal places), geographic adjustment factor (number, 6 bytes with 4 decimal places), and return code (number, 2 bytes). The output record is structured as described in the output record definition. |
| BR-002  | Technical Step | Reset claim calculation state | After outputting the claim results, all claim-level calculation variables are reset to prepare for the next claim.                                                                     | All claim-level calculation variables are cleared to ensure no data is carried over to the next claim. This includes all fields in the claim-level hold area.                                                                                                                                                                                                                 |

<SwmSnippet path="/track-a/FQHCCAL.cbl" line="1766" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`5000-END-PRICE-RTN` copies the claim-level results to the output record for the contractor, then clears the hold variables to prep for the next claim.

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
