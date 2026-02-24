---
title: HOSPR210 - Hospice Billing Payment Calculation
---
# Overview

This document describes the flow for processing hospice billing records by applying the correct yearly payment rules. The process validates billing data, determines the applicable year's logic, calculates payment amounts for each service line (including service intensity add-ons when eligible), and aggregates the results for output.

## Dependencies

### Program

- HOSPR210 (hospr210/HOSPR210-stripped.cbl)

### Copybook

- HOSPRATE (hospr210/copybooks/HOSPRATE.cpy)

# Where is this program used?

This program is used once, as represented in the following diagram:

```mermaid
graph TD
  gqamu("HOSDR210") --> vcv49("HOSPR210 Service intensity add-on payments processing"):::currentEntity
click gqamu openCode "hospr210/copybooks/HOSDR210.cpy:1"
  
  
click vcv49 openCode "hospr210/HOSPR210-stripped.cbl:1"
    classDef currentEntity color:#000000,fill:#7CB9F4
```

# Workflow

# Dispatching Billing Logic by Date

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Initialize billing data"] --> node2{"Is billing date > 20200930?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:175:181"
    node2 -->|"Yes"| node2a["2021 Billing Routine Entry"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:184:187"
    
    node2a --> nodeEnd["End processing"]
    node2 -->|"No"| node3{"Is billing date > 20190930?"}
    
    node3 -->|"Yes"| node4a["Process bill for 2020"]
    click node4a openCode "hospr210/HOSPR210-stripped.cbl:3659:3659"
    node4a --> nodeEnd
    node3 -->|"No"| node5{"Is billing date > 20180930?"}
    
    node5 -->|"Yes"| node6a["Process bill for 2019"]
    click node6a openCode "hospr210/HOSPR210-stripped.cbl:3142:3142"
    node6a --> nodeEnd
    node5 -->|"No"| node7{"Is billing date > 20170930?"}
    
    node7 -->|"Yes"| node8a["Process bill for 2018"]
    click node8a openCode "hospr210/HOSPR210-stripped.cbl:2634:2634"
    node8a --> nodeEnd
    node7 -->|"No"| node9{"Is billing date > 20160930?"}
    
    node9 -->|"Yes"| node10a["Process bill for 2017"]
    click node10a openCode "hospr210/HOSPR210-stripped.cbl:2127:2127"
    node10a --> nodeEnd
    node9 -->|"No"| node11{"Is billing date > 20151231?"}
    
    node11 -->|"Yes"| node12a["Process bill for 2016-V161"]
    click node12a openCode "hospr210/HOSPR210-stripped.cbl:1622:1622"
    node12a --> nodeEnd
    node11 -->|"No"| node13{"Is billing date > 20150930?"}
    
    node13 -->|"Yes"| node14a["Process bill for 2016"]
    click node14a openCode "hospr210/HOSPR210-stripped.cbl:1496:1496"
    node14a --> nodeEnd
    node13 -->|"No"| node15{"Is billing date > 20140930?"}
    
    node15 -->|"Yes"| node16a["Process bill for 2015"]
    click node16a openCode "hospr210/HOSPR210-stripped.cbl:1393:1393"
    node16a --> nodeEnd
    node15 -->|"No"| node17{"Is billing date > 20130930?"}
    
    node17 -->|"Yes"| node18a["Process bill for 2014"]
    click node18a openCode "hospr210/HOSPR210-stripped.cbl:1290:1290"
    node18a --> nodeEnd
    node17 -->|"No"| node19{"Is billing date > 20120930?"}
    
    node19 -->|"Yes"| node20a["Process bill for 2013"]
    click node20a openCode "hospr210/HOSPR210-stripped.cbl:1239:1239"
    node20a --> nodeEnd
    node19 -->|"No"| node21{"Is billing date > 20110930?"}
    
    node21 -->|"Yes"| node22a["Process bill for 2012"]
    click node22a openCode "hospr210/HOSPR210-stripped.cbl:1188:1188"
    node22a --> nodeEnd
    node21 -->|"No"| node23{"Is billing date > 20100930?"}
    
    node23 -->|"Yes"| node24a["Process bill for 2011"]
    click node24a openCode "hospr210/HOSPR210-stripped.cbl:1137:1137"
    node24a --> nodeEnd
    node23 -->|"No"| node25{"Is billing date > 20090930?"}
    
    node25 -->|"Yes"| node26a["Process bill for 2010"]
    click node26a openCode "hospr210/HOSPR210-stripped.cbl:1087:1087"
    node26a --> nodeEnd
    node25 -->|"No"| node27{"Is billing date > 20080930?"}
    
    node27 -->|"Yes"| node28a["Process bill for 2009"]
    click node28a openCode "hospr210/HOSPR210-stripped.cbl:1037:1037"
    node28a --> nodeEnd
    node27 -->|"No"| node29{"Is billing date > 20070930?"}
    
    node29 -->|"Yes"| node30a["Process bill for 2008"]
    click node30a openCode "hospr210/HOSPR210-stripped.cbl:987:987"
    node30a --> nodeEnd
    node29 -->|"No"| node31{"Is billing date > 20061231?"}
    
    node31 -->|"Yes"| node32a["Process bill for 2007-1"]
    click node32a openCode "hospr210/HOSPR210-stripped.cbl:937:937"
    node32a --> nodeEnd
    node31 -->|"No"| node33{"Is billing date > 20060930?"}
    
    node33 -->|"Yes"| node34a["Process bill for 2007"]
    click node34a openCode "hospr210/HOSPR210-stripped.cbl:886:886"
    node34a --> nodeEnd
    node33 -->|"No"| node35{"Is billing date > 20050930?"}
    
    node35 -->|"Yes"| node36a["Process bill for 2006"]
    click node36a openCode "hospr210/HOSPR210-stripped.cbl:835:835"
    node36a --> nodeEnd
    node35 -->|"No"| node37{"Is billing date > 20040930?"}
    
    node37 -->|"Yes"| node38a["Process bill for 2005"]
    click node38a openCode "hospr210/HOSPR210-stripped.cbl:784:784"
    node38a --> nodeEnd
    node37 -->|"No"| node39{"Is billing date > 20030930?"}
    
    node39 -->|"Yes"| node40a["Process bill for 2004"]
    click node40a openCode "hospr210/HOSPR210-stripped.cbl:733:733"
    node40a --> nodeEnd
    node39 -->|"No"| node41{"Is billing date > 20020930?"}
    
    node41 -->|"Yes"| node42a["Process bill for 2003"]
    click node42a openCode "hospr210/HOSPR210-stripped.cbl:682:682"
    node42a --> nodeEnd
    node41 -->|"No"| node43{"Is billing date > 20010930?"}
    
    node43 -->|"Yes"| node44a["Process bill for 2002"]
    click node44a openCode "hospr210/HOSPR210-stripped.cbl:631:631"
    node44a --> nodeEnd
    node43 -->|"No"| node45{"Is billing date > 20010331?"}
    
    node45 -->|"Yes"| node46a["Process bill for 2001A"]
    click node46a openCode "hospr210/HOSPR210-stripped.cbl:580:580"
    node46a --> nodeEnd
    node45 -->|"No"| node47{"Is billing date > 20000930?"}
    
    node47 -->|"Yes"| node48a["Process bill for 2001"]
    click node48a openCode "hospr210/HOSPR210-stripped.cbl:529:529"
    node48a --> nodeEnd
    node47 -->|"No"| node49{"Is billing date > 19990930?"}
    
    node49 -->|"Yes"| node50a["Process bill for 2000"]
    click node50a openCode "hospr210/HOSPR210-stripped.cbl:478:478"
    node50a --> nodeEnd
    node49 -->|"No"| node51{"Is billing date > 19980930?"}
    
    node51 -->|"Yes"| node52a["Process bill for 1999"]
    click node52a openCode "hospr210/HOSPR210-stripped.cbl:427:427"
    node52a --> nodeEnd
    node51 -->|"No"| node53a["Process bill for 1998"]
    click node53a openCode "hospr210/HOSPR210-stripped.cbl:349:352"
    node53a --> nodeEnd
    nodeEnd["End processing"]

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node2a goToHeading "2021 Billing Routine Entry"
node2a:::HeadingStyle
click node3 goToHeading "Branching to 2020 Billing Logic"
node3:::HeadingStyle
click node4 goToHeading "Entering 2020 Billing Routine"
node4:::HeadingStyle
click node5 goToHeading "Branching to 2019 Billing Logic"
node5:::HeadingStyle
click node6 goToHeading "Entering 2019 Billing Routine"
node6:::HeadingStyle
click node7 goToHeading "Branching to 2018 Billing Logic"
node7:::HeadingStyle
click node8 goToHeading "Entering 2018 Billing Routine"
node8:::HeadingStyle
click node9 goToHeading "Branching to 2017 Billing Logic"
node9:::HeadingStyle
click node10 goToHeading "Entering 2017 Billing Routine"
node10:::HeadingStyle
click node11 goToHeading "Branching to 2016 Billing Logic"
node11:::HeadingStyle
click node12 goToHeading "Starting 2016 Billing Logic and Data Validation"
node12:::HeadingStyle
click node13 goToHeading "Branching to 2016 General Billing Logic"
node13:::HeadingStyle
click node14 goToHeading "2016 General Billing Routine Entry"
node14:::HeadingStyle
click node15 goToHeading "Branching to 2015 Billing Logic"
node15:::HeadingStyle
click node16 goToHeading "Starting 2015 Billing Logic and Data Validation"
node16:::HeadingStyle
click node17 goToHeading "Branching to 2014 Billing Logic"
node17:::HeadingStyle
click node18 goToHeading "Starting 2014 Billing Logic and Data Validation"
node18:::HeadingStyle
click node19 goToHeading "Switching to 2013 Billing Rules"
node19:::HeadingStyle
click node20 goToHeading "Calculating 2013 Payment Rates"
node20:::HeadingStyle
click node21 goToHeading "Switching to 2012 Billing Rules"
node21:::HeadingStyle
click node22 goToHeading "Calculating 2012 Payment Rates"
node22:::HeadingStyle
click node23 goToHeading "Switching to 2011 Billing Rules"
node23:::HeadingStyle
click node24 goToHeading "Calculating 2011 Payment Rates"
node24:::HeadingStyle
click node25 goToHeading "Switching to 2010 Billing Rules"
node25:::HeadingStyle
click node26 goToHeading "Calculating 2010 Payment Rates"
node26:::HeadingStyle
click node27 goToHeading "Switching to 2009 Billing Rules"
node27:::HeadingStyle
click node28 goToHeading "Applying 2009 Payment Formulas"
node28:::HeadingStyle
click node29 goToHeading "Switching to 2008 Billing Rules"
node29:::HeadingStyle
click node30 goToHeading "Applying 2008 Payment Formulas"
node30:::HeadingStyle
click node31 goToHeading "Switching to 2007-1 Billing Rules"
node31:::HeadingStyle
click node32 goToHeading "Applying 2007-1 Payment Formulas"
node32:::HeadingStyle
click node33 goToHeading "Switching to 2007 Billing Rules"
node33:::HeadingStyle
click node34 goToHeading "Applying 2007 Payment Formulas"
node34:::HeadingStyle
click node35 goToHeading "Branching to 2006 Billing Logic"
node35:::HeadingStyle
click node36 goToHeading "Calculating 2006 Payment Rates"
node36:::HeadingStyle
click node37 goToHeading "Branching to 2005 Billing Logic"
node37:::HeadingStyle
click node38 goToHeading "Calculating 2005 Payment Rates"
node38:::HeadingStyle
click node39 goToHeading "Branching to 2004 Billing Logic"
node39:::HeadingStyle
click node40 goToHeading "Calculating 2004 Payment Rates"
node40:::HeadingStyle
click node41 goToHeading "Branching to 2003 Billing Logic"
node41:::HeadingStyle
click node42 goToHeading "Calculating 2003 Payment Rates"
node42:::HeadingStyle
click node43 goToHeading "Branching to 2002 Billing Logic"
node43:::HeadingStyle
click node44 goToHeading "Calculating 2002 Payment Rates"
node44:::HeadingStyle
click node45 goToHeading "Branching to 2001A Billing Logic"
node45:::HeadingStyle
click node46 goToHeading "Calculating 2001A Payment Rates"
node46:::HeadingStyle
click node47 goToHeading "Branching to 2001 Billing Logic"
node47:::HeadingStyle
click node48 goToHeading "Calculating 2001 Payment Rates"
node48:::HeadingStyle
click node49 goToHeading "Branching to 2000 Billing Logic"
node49:::HeadingStyle
click node50 goToHeading "Calculating 2000 Payment Rates"
node50:::HeadingStyle
click node51 goToHeading "Dispatching to 1999 Billing Logic"
node51:::HeadingStyle
click node52 goToHeading "Calculating 1999 Payment Rates"
node52:::HeadingStyle
click node53 goToHeading "Dispatching to 1998 Billing Logic"
node53:::HeadingStyle
```

This section determines which yearly billing logic to apply by examining the billing date and dispatching to the appropriate processing routine. It ensures that only the relevant year's rules are applied to each billing record.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                                                 | Implementation Details                                                                                                                                                                                                                                                                                                                                             |
| ------- | --------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | Billing logic dispatch by date | The billing logic routine is selected based on the billing date. Each date range is mapped to a specific yearly processing routine, ensuring the correct rules are applied for that period. | Date cutoffs are: 20200930, 20190930, 20180930, 20170930, 20160930, 20151231, 20150930, 20140930, 20130930, 20120930, 20110930, 20100930, 20090930, 20080930, 20070930, 20061231, 20060930, 20050930, 20040930, 20030930, 20020930, 20010930, 20010331, 20000930, 19990930, 19980930. Each range is inclusive of the lower bound and exclusive of the upper bound. |
| BR-002  | Decision Making | Yearly billing routine mapping | Each billing date range is mapped to a specific processing routine, ensuring that only the rules for that year are applied to the billing record.                                           | For example, if the billing date is after 20200930, the 2021 routine is used; if after 20190930 but not after 20200930, the 2020 routine is used, and so on down to 1998.                                                                                                                                                                                          |
| BR-003  | Technical Step  | Billing data initialization    | Before any billing logic is applied, all billing and logic fields are reset to their default values to prevent data from previous runs affecting the current calculation.                   | All numeric and logic fields are set to zero or their default values. This includes payment amounts, days paid, and grouped logic/date fields.                                                                                                                                                                                                                     |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="175" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `PROCEDURE DIVISION`, we kick things off by calling 1000-INITIALIZE to clear out billing and logic fields. This is necessary before any date-based dispatch, so the rest of the logic doesn't accidentally use old or garbage data. After that, the function will branch to the correct processing routine based on the BILL-FROM-DATE value.

```cobol
036100 PROCEDURE DIVISION USING BILL-315-DATA.
036200
036300
036500
037100
036900     PERFORM 1000-INITIALIZE
037000        THRU 1000-INITIALIZE-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="356" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

1000-INITIALIZE resets all the main billing fields and logic groups to zero or their default values. It uses MOVE for specific numeric fields and INITIALIZE for the grouped logic and date fields, making sure nothing from a previous run leaks into the current calculation.

```cobol
057900 1000-INITIALIZE.
058000
058400     MOVE ALL '0' TO BILL-RETURNED-DATA
058400                     BILL-RHC-DAYS-PAID
058500                     BILL-PAY-AMT1
058600                     BILL-PAY-AMT2
058700                     BILL-PAY-AMT3
058800                     BILL-PAY-AMT4
058900                     BILL-SIA-ADD-ON-PYMTS.
059000
059400     INITIALIZE RHC-LOGIC-FLAGS
059500                RHC-LOGIC-VALUES
059600                DATE-CALCULATION-FIELDS.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="184" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE DIVISION, after resetting everything, the code checks if BILL-FROM-DATE is after 20200930. If so, it calls 2021-V210-PROCESS-DATA to handle all the billing logic for that date range, then exits. This ensures only the relevant year's rules are applied.

```cobol
038700     IF BILL-FROM-DATE > 20200930
038800        PERFORM 2021-V210-PROCESS-DATA
038900           THRU 2021-V210-PROCESS-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## 2021 Billing Routine Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billing units (1-4) > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4180:4186"
    node1 -->|"Yes"| node2["Reject bill (set code '10') and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4184:4185"
    node1 -->|"No"| node3{"Is revenue code 0651 present?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4189:4191"
    node3 -->|"Yes"| node4["RHC 0651 Revenue Code Processing"]
    
    node3 -->|"No"| node5{"Is revenue code 0652 present?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4194:4196"
    node5 -->|"Yes"| node6["CHC 0652 Rate Calculation"]
    
    node5 -->|"No"| node7["Process other care types (0655/0656)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:4199:4206"
    node4 --> node8["Summing and Coding RHC 0651 Payments"]
    
    node6 --> node8
    node7 --> node8
    node8 --> node9["Compute total payment amount"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:4209:4225"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "RHC 0651 Revenue Code Processing"
node4:::HeadingStyle
click node6 goToHeading "CHC 0652 Rate Calculation"
node6:::HeadingStyle
click node8 goToHeading "Calculating Prior Service Days"
node8:::HeadingStyle
click node8 goToHeading "Splitting RHC Days and Applying Rates"
node8:::HeadingStyle
click node8 goToHeading "Calculating EOL SIA Payments"
node8:::HeadingStyle
click node8 goToHeading "Summing and Coding RHC 0651 Payments"
node8:::HeadingStyle
```

This section governs the initial validation and routing of billing records for the 2021 billing routine. It ensures that records with excessive billing units are rejected and that records are processed according to their revenue code, leading to the correct calculation of payment amounts.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                    | Implementation Details                                                                                                                                                       |
| ------- | --------------- | --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing units threshold rejection | If any of the billing units for the first four line items exceed 1000, the bill is rejected and a rejection code of '10' is set.               | The threshold for rejection is 1000 units. The rejection code set is '10', which is a string value. No further processing occurs for the record once this rule is triggered. |
| BR-002  | Decision Making | RHC 0651 revenue code routing     | If the revenue code for the first line item is '0651', the record is routed to the RHC 0651 revenue code processing logic.                     | The revenue code value is '0651', a string of four characters. This triggers specialized processing for this care type.                                                      |
| BR-003  | Decision Making | CHC 0652 revenue code routing     | If the revenue code for the first line item is not '0651' but is '0652', the record is routed to the CHC 0652 rate calculation logic.          | The revenue code value is '0652', a string of four characters. This triggers specialized processing for this care type.                                                      |
| BR-004  | Decision Making | Other care types routing          | If the revenue code for the first line item is neither '0651' nor '0652', the record is routed to processing for other care types (0655/0656). | This rule applies to all other revenue codes not explicitly handled by previous rules, such as '0655' and '0656'.                                                            |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4177" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2021-V210-PROCESS-DATA`, the first thing we do is check if any of the billing units (1-4) are over 1000. If so, we set BILL-RTC to '10' and exit, blocking further processing for this record.

```cobol
201100 2021-V210-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201900        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2021-V210-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4189" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks if BILL-REV1 is '0651'. If so, it calls 2021-V210-RHC-0651 to handle all the logic specific to that revenue code. This keeps the processing for each billing type isolated.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2021-V210-RHC-0651
203100           THRU 2021-V210-RHC-0651-EXIT.
```

---

</SwmSnippet>

### RHC 0651 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billed quantity (BILL-UNITS1) > 0?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4235:4237"
    node1 -->|"Yes"| node2{"Is service date (BILL-LINE-ITEM-DOS1)
>= admission date
(BILL-ADMISSION-DATE)?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4240:4242"
    node1 -->|"No"| node5["Billing skipped"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4236:4242"
    node2 -->|"Yes"| node3["Calculate prior service days, evaluate
eligibility, compute add-on units, sum
rate"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4246:4257"
    node2 -->|"No"| node5
    node3 --> node4["Billing completed"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4257:4257"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the processing of revenue code 0651 billing lines for RHC claims. It enforces eligibility checks and triggers the calculation of billing amounts when conditions are met.

| Rule ID | Category        | Rule Name                                             | Description                                                                                                                                                                                                                                | Implementation Details                                                                                                                                                                     |
| ------- | --------------- | ----------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Zero or Negative Units Skips Billing                  | If the billed quantity is not greater than zero, billing for the line is skipped and no further processing occurs.                                                                                                                         | The billed quantity is a number with up to 7 digits. If it is zero or negative, no calculations or billing actions are performed for this line.                                            |
| BR-002  | Data validation | Service Date Before Admission Skips Billing           | If the service date is before the admission date, billing for the line is skipped and no further processing occurs.                                                                                                                        | Both dates are 8-digit numbers in CCYYMMDD format. If the service date is before the admission date, no calculations or billing actions are performed for this line.                       |
| BR-003  | Decision Making | Billing Calculation Sequence Triggered by Valid Input | When the billed quantity is greater than zero and the service date is not before the admission date, the system calculates prior service days, evaluates eligibility, computes add-on units, and summarizes the rate for the billing line. | The calculation sequence includes prior service days, eligibility evaluation, add-on unit computation, and rate summarization. The output is a completed billing calculation for the line. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4232" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2021-V210-RHC-0651`, the code first checks if there are any units to process and if the date of service isn't before the admission date. If either check fails, it exits immediately.

```cobol
208500 2021-V210-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2021-V210-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4240" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks if the date of service is before the admission date. If so, it exits. Only valid date ranges get processed further.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2021-V210-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4246" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the checks, the code copies the date of service to DATE-2-DOS and calls V210-CALC-PRIOR-SVC-DAYS to figure out how many prior service days there are. Then it chains through RHC days evaluation, EOL SIA calculation, and finally summarizes the rate.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V210-CALC-PRIOR-SVC-DAYS
211200        THRU V210-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V210-EVAL-RHC-DAYS
211500        THRU V210-EVAL-RHC-DAYS-EXIT.
211600
211800     PERFORM V210-CALC-RHC-EOL-SIA
211800        THRU V210-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V210-SUM-RHC-0651-RATE
212100        THRU V210-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Prior Service Days

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate days between admission and
service"] --> node2{"Are additional covered days (add-on day
units) present?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4658:4669"
    node2 -->|"Yes"| node3["Set prior benefit days to add-on day
units"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4672:4673"
    node2 -->|"No"| node4["Set prior benefit days to zero"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4675:4676"
    node3 --> node5["Total prior service days = days between
admission and service + prior benefit
days"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4673:4673"
    node4 --> node5
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4679:4680"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the total prior service days for a bill, combining the elapsed days between admission and service with any additional covered days.

| Rule ID | Category        | Rule Name                              | Description                                                                                                                                                                                               | Implementation Details                                                                                                       |
| ------- | --------------- | -------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Days between admission and service     | The number of days between admission and service is calculated by converting both dates to integer values representing days since a base date, then subtracting the admission date from the service date. | Dates are in numeric YYYYMMDD format. The result is a number representing the difference in days.                            |
| BR-002  | Calculation     | Total prior service days calculation   | Total prior service days is calculated as the sum of days between admission and service and prior benefit days.                                                                                           | Total prior service days is a numeric value equal to days between admission and service plus prior benefit days.             |
| BR-003  | Calculation     | Date conversion for arithmetic         | Admission and service dates are converted from YYYYMMDD format to integer values representing days since a base date, enabling date arithmetic.                                                           | Input dates are numeric YYYYMMDD. Output is an integer representing days since a base date.                                  |
| BR-004  | Decision Making | Add-on day units as prior benefit days | If additional covered days (add-on day units) are present, they are used as prior benefit days; otherwise, prior benefit days are set to zero.                                                            | Add-on day units are numeric values. Prior benefit days are set to the value of add-on day units if present, otherwise zero. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4656" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V210-CALC-PRIOR-SVC-DAYS, the code converts admission and service dates to integers, subtracts them to get the days between, and then adds any prior benefit days if present.

```cobol
268900 V210-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4672" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code checks if there are any prior add-on units and uses that as prior benefit days; otherwise, it sets it to zero. Then it sums days-between-dates and prior benefit days to get the final prior service days value.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Days and Applying Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node2{"Has patient received 60 or more prior
service days? (PRIOR-SVC-DAYS >= 60)"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4267:4272"
    node2 -->|"Yes"| node3["Pay all billed days at low rate"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4268:4271"
    node3 --> node7["End"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:4271:4272"
    node2 -->|"No"| node4{"Are all billed days within high-rate
days left? (BILL-UNITS1 <=
HIGH-RATE-DAYS-LEFT)"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4275:4297"
    node4 -->|"Yes"| node5["Pay all billed days at high rate"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4280:4283"
    node5 --> node7
    node4 -->|"No"| node6["Pay high rate for remaining high-rate
days, low rate for the rest"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:4288:4295"
    node6 --> node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how billed RHC days are split between high-rate and low-rate buckets based on prior service days, and applies the corresponding payment rates to each bucket.

| Rule ID | Category        | Rule Name                                 | Description                                                                                                                                                                             | Implementation Details                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| ------- | --------------- | ----------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Low-rate payment calculation              | Payment for low-rate RHC days is calculated using either QIP or standard rates, depending on the QIP indicator.                                                                         | QIP indicator value '1' triggers QIP rates. Payment formula: ((LOW-RHC-LS-RATE-Q \* wage index) + LOW-RHC-NLS-RATE-Q) \* low-rate units for QIP, or ((LOW-RHC-LS-RATE \* wage index) + LOW-RHC-NLS-RATE) \* low-rate units for standard. Payment amount is a number with up to 6 digits and 2 decimals.                                                                                                                                                                                                     |
| BR-002  | Calculation     | High-rate payment calculation             | Payment for high-rate RHC days is calculated using either QIP or standard rates, depending on the QIP indicator.                                                                        | QIP indicator value '1' triggers QIP rates. Payment formula: ((HIGH-RHC-LS-RATE-Q \* wage index) + HIGH-RHC-NLS-RATE-Q) \* high-rate units for QIP, or ((HIGH-RHC-LS-RATE \* wage index) + HIGH-RHC-NLS-RATE) \* high-rate units for standard. Payment amount is a number with up to 6 digits and 2 decimals.                                                                                                                                                                                               |
| BR-003  | Decision Making | Low rate for 60+ prior days               | If the patient has received 60 or more prior service days, all billed RHC days are paid at the low rate.                                                                                | The threshold for low rate assignment is 60 prior service days. Payment is calculated using either QIP or standard low RHC rates, multiplied by the wage index and billed units. Payment amount is a number with up to 6 digits and 2 decimals. The indicator for low-rate days is set to 'Y'.                                                                                                                                                                                                              |
| BR-004  | Decision Making | High rate for days within high-rate limit | If the patient has fewer than 60 prior service days and all billed days fit within the remaining high-rate days, all billed days are paid at the high rate.                             | The threshold for high rate assignment is 60 prior service days. Payment is calculated using either QIP or standard high RHC rates, multiplied by the wage index and billed units. Payment amount is a number with up to 6 digits and 2 decimals. The indicator for high-rate days is set to 'Y'.                                                                                                                                                                                                           |
| BR-005  | Decision Making | Split high and low rate for excess days   | If the patient has fewer than 60 prior service days and billed days exceed the remaining high-rate days, high rate is applied to the remaining high-rate days and low rate to the rest. | The threshold for splitting is 60 prior service days. High-rate days left is calculated as 60 minus prior service days. Payment for high-rate days uses either QIP or standard high RHC rates, multiplied by wage index and high-rate units. Payment for low-rate days uses either QIP or standard low RHC rates, multiplied by wage index and low-rate units. Payment amounts are numbers with up to 6 digits and 2 decimals. Indicators for both high-rate and low-rate days are set to 'Y' as processed. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4265" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V210-EVAL-RHC-DAYS, the code checks if prior service days are 60 or more. If so, all units are assigned to the low-rate bucket and the low rate is applied. Otherwise, it figures out how many units get the high rate and splits the rest to low rate, applying the rates in sequence.

```cobol
213000 V210-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V210-APPLY-LOW-RHC-RATE
213900           THRU V210-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V210-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4306" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V210-APPLY-LOW-RHC-RATE calculates the payment for low-rate RHC days, using either QIP or standard rates depending on the indicator. It also marks that low-rate days were processed.

```cobol
218700 V210-APPLY-LOW-RHC-RATE.
218800
218800
219200     MOVE LR-BILL-UNITS1  TO BILL-LOW-RHC-DAYS.
218800
218800
218800
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2021-V210-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2021-V210-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2021-V210-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2021-V210-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4275" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in V210-EVAL-RHC-DAYS, if prior service days are under 60, the code figures out how many units get the high rate. If all units fit, it applies the high rate and exits. If not, it splits the units, applies the high rate to the first chunk, then the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V210-APPLY-HIGH-RHC-RATE
215700              THRU V210-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V210-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V210-APPLY-HIGH-RHC-RATE
216800              THRU V210-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V210-APPLY-LOW-RHC-RATE
217300              THRU V210-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4332" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V210-APPLY-HIGH-RHC-RATE calculates the payment for high-rate RHC days, using either QIP or standard rates. It also flags that high-rate days were processed.

```cobol
221700 V210-APPLY-HIGH-RHC-RATE.
221800
218800
218800
219200     MOVE HR-BILL-UNITS1  TO BILL-HIGH-RHC-DAYS.
218800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2021-V210-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2021-V210-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2021-V210-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2021-V210-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Calculating EOL SIA Payments

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are there any end-of-life add-on units
for days 1-7?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4359:4365"
    node1 -->|"Yes"| node2["Set SIA units indicator to 'Y'"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4367:4367"
    node1 -->|"No"| node3["Set SIA units indicator to 'N' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4369:4370"
    node2 --> node4{"Is QIP indicator '1'?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4376:4376"
    node4 -->|"Yes"| node5["Calculate SIA payment rate (Q rates:
964.99, 439.45)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4377:4380"
    node4 -->|"No"| node6["Calculate SIA payment rate (standard
rates: 984.21, 448.20)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:4382:4384"
    node5 --> node7
    node6 --> node7
    
    subgraph loop1["For each day (1-7)"]
      node7 --> node8{"Are there add-on units for this day?"}
      click node8 openCode "hospr210/HOSPR210-stripped.cbl:4389:4485"
      node8 -->|"Yes, units >= 16"| node9["Set hours to 4"]
      click node9 openCode "hospr210/HOSPR210-stripped.cbl:4392:4393"
      node8 -->|"Yes, units < 16"| node10["Set hours to units/4"]
      click node10 openCode "hospr210/HOSPR210-stripped.cbl:4395:4395"
      node8 -->|"No"| node13["Skip this day"]
      node9 --> node11["Calculate payment for this day"]
      click node11 openCode "hospr210/HOSPR210-stripped.cbl:4398:4399"
      node10 --> node11
      node11 --> node12["Next day"]
      node13 --> node12
    end
    node12 --> node14["Sum all daily payments for total SIA
payment"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:4488:4495"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if SIA EOL add-on units are present for the week and, if so, calculates the total SIA payment by applying the appropriate rates and conversion rules for each day.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                                                                        | Implementation Details                                                                                                                                         |
| ------- | --------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | SIA payment rate selection    | If the QIP indicator is '1', use QIP payment rates (964.99 and 439.45) to calculate the SIA payment rate; otherwise, use standard rates (984.21 and 448.20). The payment rate is calculated as ((LS rate \* wage index) + NLS rate) divided by 24. | QIP rates: LS = 964.99, NLS = 439.45. Standard rates: LS = 984.21, NLS = 448.20. Wage index is a decimal. The result is rounded and represents an hourly rate. |
| BR-002  | Calculation     | EOL units to hours conversion | For each day (1-7) with EOL add-on units, convert units to hours: if units are 16 or more, set hours to 4; if less than 16, divide units by 4 and round. If no units, skip the day.                                                                | Units are capped at 4 hours per day. If units < 16, hours = units / 4 (rounded). If units >= 16, hours = 4. If units = 0, no hours or payment for that day.    |
| BR-003  | Calculation     | Daily SIA payment calculation | For each day (1-7) with EOL hours calculated, multiply the hours by the SIA payment rate to determine the daily SIA payment.                                                                                                                       | Daily payment is a decimal value, rounded. Calculated as hours \* SIA payment rate.                                                                            |
| BR-004  | Calculation     | Weekly SIA payment total      | Sum the daily SIA payments for all seven days to determine the total SIA payment for the week.                                                                                                                                                     | Total payment is a decimal value, rounded. It is the sum of the daily payments for days 1-7.                                                                   |
| BR-005  | Decision Making | SIA units presence check      | If there are any EOL add-on units for days 1-7, set the SIA units indicator to 'Y'; otherwise, set it to 'N' and do not calculate payments.                                                                                                        | The SIA units indicator is a single character ('Y' or 'N'). Days are checked individually for units > 0.                                                       |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4357" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V210-CALC-RHC-EOL-SIA, the code checks if any EOL add-on units are present for the week. If not, it flags SIA-UNITS-IND as 'N' and exits. If any are present, it continues to the payment calculation.

```cobol
224700 V210-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V210-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4376" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After confirming EOL units are present, the code calculates SIA-PYMT-RATE. It uses QIP rates if the indicator is set, otherwise standard rates, and divides by 24 to get an hourly rate.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2021-V210-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2021-V210-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2021-V210-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2021-V210-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4389" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day with EOL units, the code converts units to hours, capping at 4 hours per day. If units are less than 16, it divides by 4 and rounds.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4398" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code multiplies the calculated hours for the day by the SIA payment rate to get the daily SIA payment.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4404" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The same unit-to-hour and payment calculation is repeated for day 2 if there are any units.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 = BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4418" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code repeats the same logic for day 3: convert units to hours, cap at 4, multiply by rate, and store the result.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
233900         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4432" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For day 4, the code only runs the calculation if there are units. Otherwise, it skips to the next day.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 = BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4446" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 5 follows the same pattern: units are converted to hours (max 4), then multiplied by the rate for the day's payment.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4460" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 6: if units are 16 or more, hours are set to 4; otherwise, units are divided by 4 and rounded. The payment is then calculated.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 = BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4474" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 7 uses the same logic: cap at 4 hours, multiply by the rate, and store the payment for that day.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 = BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4488" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds up all seven daily SIA payments to get the total SIA payment for the week.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing and Coding RHC 0651 Payments

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Compute payment rate (high + low bill
pay amounts)"] --> node2{"Is service units indicator 'Y'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2452:2456"
    node2 -->|"Yes"| node3{"Is high day?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2463:2463"
    node3 -->|"Yes"| node4["Assign billing code '77'"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2468:2468"
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2469:2469"
    node3 -->|"No"| node5{"Is low day?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2475:2475"
    node5 -->|"Yes"| node6["Assign billing code '74'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2476:2476"
    node2 -->|"No"| node7{"Is high day?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2490:2490"
    node7 -->|"Yes"| node8["Assign billing code '75'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2491:2491"
    node7 -->|"No"| node9{"Is low day?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2497:2497"
    node9 -->|"Yes"| node10["Assign billing code '73'"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2498:2498"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rate and assigns a billing code for RHC 0651 payments based on service indicators and day type. The output is used by downstream systems to process and categorize payments appropriately.

| Rule ID | Category        | Rule Name                            | Description                                                                                        | Implementation Details                                                                                                |
| ------- | --------------- | ------------------------------------ | -------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Payment rate calculation             | The payment rate is calculated as the sum of the high bill pay amount and the low bill pay amount. | The payment rate is a number with up to 6 digits before the decimal and 2 digits after the decimal (e.g., 999999.99). |
| BR-002  | Decision Making | Billing code 77 for SIA high day     | If the service units indicator is 'Y' and it is a high RHC day, assign billing code '77'.          | Billing code '77' is a two-character alphanumeric string.                                                             |
| BR-003  | Decision Making | Billing code 74 for SIA low day      | If the service units indicator is 'Y' and it is a low RHC day, assign billing code '74'.           | Billing code '74' is a two-character alphanumeric string.                                                             |
| BR-004  | Decision Making | Billing code 75 for non-SIA high day | If the service units indicator is 'N' and it is a high RHC day, assign billing code '75'.          | Billing code '75' is a two-character alphanumeric string.                                                             |
| BR-005  | Decision Making | Billing code 73 for non-SIA low day  | If the service units indicator is 'N' and it is a low RHC day, assign billing code '73'.           | Billing code '73' is a two-character alphanumeric string.                                                             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4502" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V210-SUM-RHC-0651-RATE, the code adds up the high-rate and low-rate payments, then sets the BILL-RTC code based on which flags are set for SIA and RHC day type.

```cobol
244600 V210-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4523" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code finalizes the BILL-RTC value based on the SIA and RHC flags, so downstream systems know exactly which logic path was taken.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### CHC 0652 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing code '0652'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4194:4194"
    node1 -->|"Yes"| node2["Call 2021-V210-CHC-0652 for special
billing processing"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4195:4196"
    node1 -->|"No"| node3["Continue without special processing"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4194:4196"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a billing record with revenue code '0652' should receive special processing by invoking a dedicated logic block. It acts as a routing mechanism based on the revenue code value.

| Rule ID | Category        | Rule Name                                | Description                                                                                              | Implementation Details                                                                                                                  |
| ------- | --------------- | ---------------------------------------- | -------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Special processing for revenue code 0652 | When the billing record's revenue code is '0652', special processing logic is triggered for that record. | The revenue code value '0652' is a four-character string. No other revenue code values trigger this special processing in this section. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4194" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2021-V210-PROCESS-DATA, the code checks if BILL-REV2 is '0652'. If so, it calls 2021-V210-CHC-0652 to handle that revenue code's logic.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2021-V210-CHC-0652
203600           THRU 2021-V210-CHC-0652-EXIT.
```

---

</SwmSnippet>

### CHC 0652 Rate Calculation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Are there service units to
process?"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4541:4545"
    node2{"BILL-UNITS2 > 0?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4543:4545"
    node3{"QIP indicator present? (BILL-QIP-IND =
'1')"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:253900:254000"
    node2 -- "No" --> node13["No units to process. Exit"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:4544:4545"
    node2 -- "Yes" --> node3

    %% QIP branch
    node3 -- "Yes" --> node4{"Service units < 32?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:252800:253300"
    node4 -- "Yes" --> node5["Initialize date fields and calculate
prior service days"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:252900:253200"
    node5 --> node6{"Prior service days < 60?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:254900:256300"
    node6 -- "Yes" --> node7["HIGH rate (QIP): (134.23 * wage index)
+ 61.13"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:255100:255400"
    node6 -- "No" --> node8["LOW rate (QIP): (106.10 * wage index) +
48.32"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:256000:257000"
    node4 -- "No" --> node9["CHC rate (QIP): (((964.99 * wage index)
+ 439.45) / 24) * (units / 4)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:257300:257900"

    %% Non-QIP branch
    node3 -- "No" --> node10{"Service units < 32?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:258900:259300"
    node10 -- "Yes" --> node11["Initialize date fields and calculate
prior service days"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:259200:259800"
    node11 --> node12{"Prior service days < 60?"}
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:259700:261100"
    node12 -- "Yes" --> node14["HIGH rate: (136.90 * wage index) +
62.35"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:259900:260200"
    node12 -- "No" --> node15["LOW rate: (108.21 * wage index) +
49.28"]
    click node15 openCode "hospr210/HOSPR210-stripped.cbl:260800:261100"
    node10 -- "No" --> node16["CHC rate: (((984.21 * wage index) +
448.20) / 24) * (units / 4)"]
    click node16 openCode "hospr210/HOSPR210-stripped.cbl:262000:262300"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rate for CHC 0652 hospice claims based on service units, QIP indicator, prior service days, and wage index. It applies specific business rules to select and compute the correct rate formula for each scenario.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                                                           | Implementation Details                                                                                                                                                                        |
| ------- | --------------- | -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | QIP low-unit rate selection      | If the QIP indicator is present and service units are less than 32, the rate is determined by prior service days: less than 60 days uses the high QIP rate formula, otherwise the low QIP rate formula.               | High QIP rate formula: (134.23 \* wage index) + 61.13. Low QIP rate formula: (106.10 \* wage index) + 48.32. The wage index is a numeric input. The output is a numeric rate value.           |
| BR-002  | Calculation     | QIP high-unit proration          | If the QIP indicator is present and service units are 32 or more, the rate is calculated using the QIP CHC proration formula.                                                                                         | QIP CHC proration formula: (((964.99 \* wage index) + 439.45) / 24) \* (units / 4). The wage index and units are numeric inputs. The output is a numeric rate value.                          |
| BR-003  | Calculation     | Standard low-unit rate selection | If the QIP indicator is not present and service units are less than 32, the rate is determined by prior service days: less than 60 days uses the high standard rate formula, otherwise the low standard rate formula. | High standard rate formula: (136.90 \* wage index) + 62.35. Low standard rate formula: (108.21 \* wage index) + 49.28. The wage index is a numeric input. The output is a numeric rate value. |
| BR-004  | Calculation     | Standard high-unit proration     | If the QIP indicator is not present and service units are 32 or more, the rate is calculated using the standard CHC proration formula.                                                                                | Standard CHC proration formula: (((984.21 \* wage index) + 448.20) / 24) \* (units / 4). The wage index and units are numeric inputs. The output is a numeric rate value.                     |
| BR-005  | Decision Making | No units to process              | If there are no service units to process, the calculation exits without computing a rate.                                                                                                                             | No rate is calculated or output if service units are zero or negative.                                                                                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4541" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2021-V210-CHC-0652, the code first checks if there are any units to process. If not, it exits. If units are less than 32, it sets up date fields and calculates prior service days for further rate logic.

```cobol
251200 2021-V210-CHC-0652.
251300
251900     IF BILL-UNITS2 NOT > 0
252000        GO TO 2021-V210-CHC-0652-EXIT
252100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4548" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

When units are less than 32, the code resets the date calculation fields, copies the date of service, and calls V210-CALC-PRIOR-SVC-DAYS to get the right prior service days value for rate selection.

```cobol
252800     IF BILL-UNITS2 < 32
252900        INITIALIZE DATE-CALCULATION-FIELDS
253000        MOVE BILL-LINE-ITEM-DOS2 TO DATE-2-DOS
253100        PERFORM V210-CALC-PRIOR-SVC-DAYS
253200           THRU V210-CALC-PRIOR-SVC-DAYS-EXIT
253300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4556" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2021-V210-CHC-0652, the code checks the QIP indicator and uses either the Q or standard rates for the payment calculation, depending on the flag.

```cobol
253900     IF BILL-QIP-IND = '1'
254000
254400        IF BILL-UNITS2 < 32
254500
254900           IF PRIOR-SVC-DAYS < 60
255000              COMPUTE WRK-PAY-RATE2 ROUNDED =
255100                      ((2021-V210-HIGH-RHC-LS-RATE-Q *
255200                        BILL-BENE-WAGE-INDEX) +
255300                        2021-V210-HIGH-RHC-NLS-RATE-Q)
255400
255800           ELSE
255900              COMPUTE WRK-PAY-RATE2 ROUNDED =
256000                      ((2021-V210-LOW-RHC-LS-RATE-Q *
256100                        BILL-BENE-WAGE-INDEX) +
256200                        2021-V210-LOW-RHC-NLS-RATE-Q)
256300           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4574" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if BILL-UNITS2 is 32 or more, the code uses a special proration formula for WRK-PAY-RATE2. It switches to Q rates if BILL-QIP-IND is '1', otherwise standard rates. This chunk handles the high-unit scenario, then jumps to the exit, so no further rate logic runs for this case.

```cobol
257100        ELSE
257200           COMPUTE WRK-PAY-RATE2 ROUNDED =
257300                   (((2021-V210-CHC-LS-RATE-Q *
257400                      BILL-BENE-WAGE-INDEX) +
257500                      2021-V210-CHC-NLS-RATE-Q) / 24) *
257600                      (BILL-UNITS2 / 4)
257700        END-IF
257800
257900        GO TO 2021-V210-CHC-0652-EXIT
258000
258100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4587" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if BILL-QIP-IND isn't '1', the code runs the same rate selection logic as before, but with standard rates. It checks units and prior service days to pick the right formula, mirroring the Q branch but without the Q rates.

```cobol
258700     IF BILL-QIP-IND NOT = '1'
258800
259200        IF BILL-UNITS2 < 32
259300
259700           IF PRIOR-SVC-DAYS < 60
259800              COMPUTE WRK-PAY-RATE2 ROUNDED =
259900                      ((2021-V210-HIGH-RHC-LS-RATE *
260000                        BILL-BENE-WAGE-INDEX) +
260100                        2021-V210-HIGH-RHC-NLS-RATE)
260200
260600           ELSE
260700              COMPUTE WRK-PAY-RATE2 ROUNDED =
260800                      ((2021-V210-LOW-RHC-LS-RATE *
260900                        BILL-BENE-WAGE-INDEX) +
261000                        2021-V210-LOW-RHC-NLS-RATE)
261100           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4604" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, this wraps up the rate calculation for CHC 0652. It covers the last branch: if units are 32 or more and QIP isn't set, it uses the standard CHC rates with the proration formula. After this, the function exits, returning the computed WRK-PAY-RATE2.

```cobol
261800        ELSE
261900             COMPUTE WRK-PAY-RATE2 ROUNDED =
262000                     (((2021-V210-CHC-LS-RATE *
262100                        BILL-BENE-WAGE-INDEX) +
262200                        2021-V210-CHC-NLS-RATE) / 24) *
262300                        (BILL-UNITS2 / 4)
262400        END-IF
262500     END-IF.
```

---

</SwmSnippet>

### Handling Inpatient Respite Care (IRC) Billing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing bill data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4199:4225"
    node1 --> node2{"Is billing code 0655?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4199:4201"
    node2 -->|"Yes"| node3{"Quality indicator = 1?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4621:4630"
    node3 -->|"Yes"| node4["Calculate IRC payment using quality rate"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4622:4624"
    node3 -->|"No"| node5["Calculate IRC payment using standard
rate"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4627:4629"
    node2 -->|"No"| node6["Skip IRC calculation"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:4199:4201"
    node1 --> node7{"Is billing code 0656?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:4204:4206"
    node7 -->|"Yes"| node8{"Quality indicator = 1?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:4640:4649"
    node8 -->|"Yes"| node9["Calculate GIC payment using quality rate"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:4641:4643"
    node8 -->|"No"| node10["Calculate GIC payment using standard
rate"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:4646:4648"
    node7 -->|"No"| node11["Skip GIC calculation"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:4204:4206"
    node4 --> node12["Aggregate payment totals and update bill
fields"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:4209:4225"
    node5 --> node12
    node9 --> node12
    node10 --> node12
    node6 --> node12
    node11 --> node12
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and calculates payment amounts for Inpatient Respite Care and General Inpatient Care services on a bill, based on revenue codes and quality indicators, and aggregates these with other payment components to produce the total bill payment.

| Rule ID | Category    | Rule Name                 | Description                                                                                                                                                                                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                                                                          |
| ------- | ----------- | ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | IRC Payment Calculation   | When the billing revenue code is '0655', the system calculates the IRC payment. If the quality indicator is '1', the quality rate is used; otherwise, the standard rate is used. The payment is calculated by adjusting the labor share rate by the provider wage index, adding the non-labor share rate, and multiplying by the number of units. | Revenue code: '0655'. Quality indicator: '1'. Payment = ((IRC labor share rate \* provider wage index) + IRC non-labor share rate) \* units. If quality indicator is '1', use quality rates; otherwise, use standard rates. Output is a number representing the payment amount. |
| BR-002  | Calculation | GIC Payment Calculation   | When the billing revenue code is '0656', the system calculates the GIC payment. If the quality indicator is '1', the quality rate is used; otherwise, the standard rate is used. The payment is calculated by adjusting the labor share rate by the provider wage index, adding the non-labor share rate, and multiplying by the number of units. | Revenue code: '0656'. Quality indicator: '1'. Payment = ((GIC labor share rate \* provider wage index) + GIC non-labor share rate) \* units. If quality indicator is '1', use quality rates; otherwise, use standard rates. Output is a number representing the payment amount. |
| BR-003  | Calculation | Total Payment Aggregation | The total payment amount for the bill is calculated by summing the payment amounts for all service types and the SIA add-on. Each calculated payment is then mapped to its corresponding billing field, and the working payment rates are reset for the next calculation.                                                                         | Total payment = sum of all working payment rates (for each service type) + SIA add-on total. Each payment is a number. SIA add-on total is the sum of seven daily add-on payments. Each payment is mapped to a billing field of type number with two decimal places.            |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4199" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2021-V210-PROCESS-DATA, the code checks if IRC billing (revenue code 0655) is present. If so, it calls the IRC calculation routine to add the payment for that service type.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2021-V210-IRC-0655
204100           THRU 2021-V210-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4619" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2021-V210-IRC-0655 handles the IRC payment calculation. It picks Q or standard rates based on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE3.

```cobol
263600 2021-V210-IRC-0655.
263700
264100     IF BILL-QIP-IND = '1'
264200        COMPUTE WRK-PAY-RATE3 ROUNDED =
264300               ((2021-V210-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
264400                 + 2021-V210-IRC-NLS-RATE-Q) *  BILL-UNITS3
264500
264900     ELSE
265000        COMPUTE WRK-PAY-RATE3 ROUNDED =
265100               ((2021-V210-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
265200                 + 2021-V210-IRC-NLS-RATE) *  BILL-UNITS3
265300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4204" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2021-V210-PROCESS-DATA, the code checks for the GIC revenue code (0656). If present, it calls the GIC calculation routine to add the payment for that service type.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2021-V210-GIC-0656
204600           THRU 2021-V210-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4638" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2021-V210-GIC-0656 calculates the GIC payment. It uses Q or standard rates depending on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE4.

```cobol
266400 2021-V210-GIC-0656.
266500
266900     IF BILL-QIP-IND = '1'
267000        COMPUTE WRK-PAY-RATE4 ROUNDED =
267100               ((2021-V210-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
267200                 + 2021-V210-GIC-NLS-RATE-Q) *  BILL-UNITS4
267300
267700     ELSE
267800        COMPUTE WRK-PAY-RATE4 ROUNDED =
267900               ((2021-V210-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
268000                 + 2021-V210-GIC-NLS-RATE) *  BILL-UNITS4
268100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4209" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2021-V210-PROCESS-DATA, the code sums up all the working pay rates and the SIA add-on to get the total payment. It then moves each working rate to its billing field and resets the working rates to zero for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2020 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 20190930?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:192:192"
    node1 -->|"Yes"| node2["Process billing data under new rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:193:194"
    node2 --> node3["End program"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:195:195"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to invoke the 2020 billing logic based on the billing-from-date. It acts as a gatekeeper for applying new business rules for billing data.

| Rule ID | Category        | Rule Name                 | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                                                |
| ------- | --------------- | ------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2020 billing logic cutoff | If the billing-from-date is after September 30, 2019, the 2020 billing logic is invoked to process the billing data. Otherwise, the program ends without invoking the 2020 logic. | The cutoff date is 20190930. The billing-from-date is compared as a numeric value. No output is generated in this section; only the decision to invoke further processing or end the program is made. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="192" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2020 window. If so, it calls the 2020 billing logic to handle that year's rules and exits.

```cobol
038700     IF BILL-FROM-DATE > 20190930
038800        PERFORM 2020-V200-PROCESS-DATA
038900           THRU 2020-V200-PROCESS-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## Entering 2020 Billing Routine

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any bill units above 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3662:3667"
    node1 -->|"Yes"| node2["Reject claim due to excessive units"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3666:3667"
    node1 -->|"No"| node3{"Is billing code 0651?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3671:3673"
    node3 -->|"Yes"| node4["2020 RHC 0651 Revenue Code Processing"]
    
    node3 -->|"No"| node5{"Is billing code 0652?"}
    
    node4 --> node5
    node5 -->|"Yes"| node6["Calculating CHC 0652 Payment"]
    
    node5 -->|"No"| node7{"Is billing code 0655?"}
    
    node6 --> node7
    node7 -->|"Yes"| node8["Processing IRC 0655 Revenue Code"]
    
    node7 -->|"No"| node9{"Is billing code 0656?"}
    
    node8 --> node9
    node9 -->|"Yes"| node10["Process GIC 0656 payment"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:4122:4133"
    node9 -->|"No"| node11["Compute total payment amount"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:3691:3708"
    node10 --> node11
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "2020 RHC 0651 Revenue Code Processing"
node4:::HeadingStyle
click node5 goToHeading "Processing CHC 0652 Revenue Code"
node5:::HeadingStyle
click node6 goToHeading "Calculating CHC 0652 Payment"
node6:::HeadingStyle
click node7 goToHeading "Processing IRC 0655 Revenue Code"
node7:::HeadingStyle
click node8 goToHeading "Processing IRC 0655 Revenue Code"
node8:::HeadingStyle
click node9 goToHeading "Processing IRC 0655 Revenue Code"
node9:::HeadingStyle
```

This section governs the validation and processing of 2020 healthcare billing claims, ensuring claims with excessive units are rejected and that each revenue code is processed according to its business rules. The section ensures compliance with payment calculation rules for each type of service.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                | Implementation Details                                                                                                                                                             |
| ------- | --------------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Excessive units rejection     | If any billing unit field in the claim exceeds 1000, the claim is rejected and a specific rejection code is set.                                                           | The threshold for rejection is 1000 units. The rejection code set is '10'.                                                                                                         |
| BR-002  | Calculation     | Total payment calculation     | The total payment amount for the claim is calculated as the sum of the payment amounts for each eligible service line, including any add-on payments for days 1 through 7. | The total payment is the sum of add-on payments for days 1 through 7. Each add-on payment is a number. The output format is a numeric value representing the total payment amount. |
| BR-003  | Decision Making | RHC 0651 revenue code routing | If the first revenue code in the claim is '0651', the claim is processed using the RHC 0651 payment rules.                                                                 | The revenue code value is '0651'. Only the first revenue code field is checked for this rule.                                                                                      |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3659" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2020-V200-PROCESS-DATA, the code blocks any record with more than 1000 units in any billing slot by setting a return code and exiting. This prevents processing obviously bad or outlier data.

```cobol
201100 2020-V200-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201900        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2020-V200-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3671" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code checks for each revenue code and calls the matching routine. Here, if the first code is '0651', it jumps to the RHC logic for that code, so only the relevant billing rules run for the present services.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2020-V200-RHC-0651
203100           THRU 2020-V200-RHC-0651-EXIT.
```

---

</SwmSnippet>

### 2020 RHC 0651 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are there units to process?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3718:3720"
    node1 -->|"Yes"| node2{"Is service date on or after admission
date?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3723:3725"
    node1 -->|"No"| node6["Exit"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3719:3720"
    node2 -->|"Yes"| node3["Move service date for calculation"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3729:3730"
    node2 -->|"No"| node6
    node3 --> node4["Calculate prior service days"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3730:3732"
    node4 --> node5["Evaluate relevant days for rate"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3733:3735"
    node5 --> node7["Calculate end-of-life add-on units"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3736:3738"
    node7 --> node8["Sum up rate for billing item"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3739:3740"
    node8 --> node9["Exit"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:3740:3740"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a billing line for revenue code 0651 is eligible for processing and, if so, performs the necessary calculations to determine the billable rate. It ensures that only valid, billable records are processed and that all required calculations are performed in sequence for those records.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                                                                                                         | Implementation Details                                                                                                                                                                                      |
| ------- | --------------- | ----------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Minimum units for billing           | A billing line is only eligible for processing if the number of units is greater than zero. Records with zero or negative units are skipped and not processed further.                                                              | The minimum required units is 1. Any record with 0 or fewer units is not considered billable and is excluded from further processing.                                                                       |
| BR-002  | Data validation | Service date after admission        | A billing line is only eligible for processing if the service date is on or after the admission date. Records with a service date before the admission date are skipped and not processed further.                                  | The service date must be greater than or equal to the admission date for the record to be considered billable.                                                                                              |
| BR-003  | Calculation     | Sequential RHC billing calculations | For billing lines that meet eligibility criteria, the system calculates the number of prior service days, evaluates relevant RHC days for the rate, calculates end-of-life add-on units, and sums up the rate for the billing item. | The calculations are performed in the following sequence: prior service days, RHC days evaluation, end-of-life SIA calculation, and rate summation. Each calculation step is required for eligible records. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3715" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2020-V200-RHC-0651, the code skips any record with zero units or a service date before admission. Only valid, billable records get processed further.

```cobol
208500 2020-V200-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2020-V200-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3723" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units check, the code immediately skips any record where the service date is before admission. This double filter ensures only legit records move forward.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2020-V200-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3729" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the checks, the code copies the service date for calculation, then chains through prior service days, RHC days evaluation, EOL SIA calculation, and finally sums up the rates for this billing line.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V200-CALC-PRIOR-SVC-DAYS
211200        THRU V200-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V200-EVAL-RHC-DAYS
211500        THRU V200-EVAL-RHC-DAYS-EXIT.
211600
211800     PERFORM V200-CALC-RHC-EOL-SIA
211800        THRU V200-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V200-SUM-RHC-0651-RATE
212100        THRU V200-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Prior Service Days (2020)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Determine admission and service dates,
calculate days between"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4142:4153"
    node1 --> node2{"Are there add-on benefit days (add-on
day 1 units) to include?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4156:4160"
    node2 -->|"Yes"| node3["Use add-on day 1 units as benefit days"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4157:4157"
    node2 -->|"No"| node4["Use zero as benefit days"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4159:4159"
    node3 --> node5["Sum days between dates and benefit days
for total prior service days"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4163:4164"
    node4 --> node5

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total prior service days for a hospital billing event by determining the days between admission and service dates and including any add-on benefit days.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                          | Implementation Details                                                                                       |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Admission date integer conversion    | Convert the admission date to an integer value representing the number of days since a base date, enabling date arithmetic.          | The admission date is in YYYYMMDD format and is converted to an integer representing days since a base date. |
| BR-002  | Calculation     | Service date integer conversion      | Convert the service date to an integer value representing the number of days since a base date, enabling date arithmetic.            | The service date is in YYYYMMDD format and is converted to an integer representing days since a base date.   |
| BR-003  | Calculation     | Days between admission and service   | Calculate the number of days between the admission date and the service date by subtracting the integer values of the two dates.     | The result is a signed integer representing the number of days between the two dates.                        |
| BR-004  | Calculation     | Total prior service days calculation | Sum the days between admission and service dates with any benefit days to determine the total prior service days.                    | The total prior service days is the sum of the days between dates and the benefit days.                      |
| BR-005  | Decision Making | Add-on benefit days inclusion        | If add-on benefit days (add-on day 1 units) are present and greater than zero, use their value as benefit days; otherwise, use zero. | If add-on day 1 units > 0, benefit days equals add-on day 1 units; if not, benefit days equals zero.         |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4140" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V200-CALC-PRIOR-SVC-DAYS, the code converts admission and service dates to integers, then subtracts them to get the days between. This is the base for all the downstream rate logic.

```cobol
268900 V200-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4156" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After getting the days between, the code checks for any prior add-on units and adds them in. The final prior service days value is the sum, which feeds into the next rate logic.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Days and Applying Rates (2020)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node2{"Are prior service days >= 60?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3750:3755"
    node2 -->|"Yes (>= 60)"| node3["Apply low RHC rate to all billing units"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3751:3754"
    node2 -->|"No (< 60)"| node4["Calculate high-rate days left (60 -
prior service days)"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3759:3760"
    node4 --> node5{"Are billing units <= high-rate days
left?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3762:3780"
    node5 -->|"Yes"| node6["Apply high RHC rate to all billing units"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3763:3766"
    node5 -->|"No"| node8["Apply high RHC rate to high-rate days
left"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3771:3773"
    node8 --> node9["Apply low RHC rate to remaining units
(billing units - high-rate days left)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:3775:3778"
    node9 --> node7["End of RHC day evaluation"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3754:3781"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how to split RHC billing units between high and low rates based on prior service days and calculates payment amounts for each rate, considering QIP status.

| Rule ID | Category        | Rule Name                             | Description                                                                                                                       | Implementation Details                                                                                                                                                                                                                                                                                                      |
| ------- | --------------- | ------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | High rate days calculation            | If prior service days are less than 60, calculate the number of high-rate days left as 60 minus prior service days.               | The threshold is 60 prior service days. High-rate days left is calculated as 60 minus prior service days. The result is a number.                                                                                                                                                                                           |
| BR-002  | Calculation     | Low-rate payment calculation          | Payment for low-rate RHC days is calculated using either Q or standard low-rate constants, wage index, and QIP indicator.         | Payment formula: If QIP indicator is '1', use Q low-rate constants; otherwise, use standard low-rate constants. Formula: ((low-rate LS constant \* wage index) + low-rate NLS constant) \* low-rate units. Payment amount is a number rounded to two decimal places.                                                        |
| BR-003  | Calculation     | High-rate payment calculation         | Payment for high-rate RHC days is calculated using either Q or standard high-rate constants, wage index, and QIP indicator.       | Payment formula: If QIP indicator is '1', use Q high-rate constants; otherwise, use standard high-rate constants. Formula: ((high-rate LS constant \* wage index) + high-rate NLS constant) \* high-rate units. Payment amount is a number rounded to two decimal places.                                                   |
| BR-004  | Decision Making | Low rate threshold                    | If prior service days are 60 or more, all billing units are assigned the low RHC rate for payment calculation.                    | The threshold is 60 prior service days. All billing units are treated as low-rate units. Payment is calculated using either Q or standard low-rate constants, wage index, and the QIP indicator. Payment amount is a number rounded to two decimal places.                                                                  |
| BR-005  | Decision Making | All units high rate                   | If billing units are less than or equal to high-rate days left, all units are assigned the high RHC rate for payment calculation. | High-rate days left is calculated as 60 minus prior service days. All billing units are treated as high-rate units. Payment is calculated using either Q or standard high-rate constants, wage index, and the QIP indicator. Payment amount is a number rounded to two decimal places.                                      |
| BR-006  | Decision Making | Split units between high and low rate | If billing units exceed high-rate days left, assign high-rate to the maximum eligible units and low-rate to the remaining units.  | High-rate days left is calculated as 60 minus prior service days. High-rate units are capped at high-rate days left. Remaining units are assigned low-rate. Payment for each group is calculated using respective rate constants, wage index, and QIP indicator. Payment amounts are numbers rounded to two decimal places. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3748" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V200-EVAL-RHC-DAYS, if prior service days are 60 or more, all units get the low rate. Otherwise, the code figures out how many units get the high rate, splits them, and applies the right rates to each chunk.

```cobol
213000 V200-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V200-APPLY-LOW-RHC-RATE
213900           THRU V200-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V200-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3789" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V200-APPLY-LOW-RHC-RATE calculates the low-rate RHC payment using either Q or standard rates, depending on the QIP flag, and marks that low-rate days were processed.

```cobol
218700 V200-APPLY-LOW-RHC-RATE.
218800
218800
219200     MOVE LR-BILL-UNITS1  TO BILL-LOW-RHC-DAYS.
218800
218800
218800
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2020-V200-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2020-V200-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2020-V200-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2020-V200-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3758" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in V200-EVAL-RHC-DAYS, if prior service days are under 60, the code figures out how many units get the high rate, applies it, and if there are leftovers, applies the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V200-APPLY-HIGH-RHC-RATE
215700              THRU V200-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V200-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V200-APPLY-HIGH-RHC-RATE
216800              THRU V200-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V200-APPLY-LOW-RHC-RATE
217300              THRU V200-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3815" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V200-APPLY-HIGH-RHC-RATE calculates the high-rate RHC payment using either Q or standard rates, depending on the QIP flag, and marks that high-rate days were processed.

```cobol
221700 V200-APPLY-HIGH-RHC-RATE.
221800
218800
218800
219200     MOVE HR-BILL-UNITS1  TO BILL-HIGH-RHC-DAYS.
218800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2020-V200-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2020-V200-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2020-V200-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2020-V200-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Calculating EOL SIA Payments (2020)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Any end-of-life add-on units for any
day?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3842:3848"
    node1 -->|"Yes"| node13["Mark SIA units indicator as 'Y'"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:3850:3850"
    node13 --> node2{"QIP indicator = '1'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3859:3859"
    node1 -->|"No"| node8["Mark SIA units indicator as 'N' and exit"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3852:3853"
    node2 -->|"Yes"| node3["Calculate SIA payment rate using QIP
rates and wage index"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3860:3862"
    node2 -->|"No"| node4["Calculate SIA payment rate using
standard rates and wage index"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3865:3867"
    node3 --> node5
    node4 --> node5
    subgraph loop1["For each end-of-life day (1-7)"]
        node5 --> node6{"Units for this day > 0?"}
        click node6 openCode "hospr210/HOSPR210-stripped.cbl:3872:3872"
        node6 -->|"Yes"| node7{"Units >= 16?"}
        click node7 openCode "hospr210/HOSPR210-stripped.cbl:3875:3875"
        node6 -->|"No"| node5
        node7 -->|"Yes"| node9["Set hours to 4"]
        click node9 openCode "hospr210/HOSPR210-stripped.cbl:3876:3876"
        node7 -->|"No"| node10["Calculate hours as units/4"]
        click node10 openCode "hospr210/HOSPR210-stripped.cbl:3878:3878"
        node9 --> node11["Calculate payment for this day"]
        click node11 openCode "hospr210/HOSPR210-stripped.cbl:3881:3882"
        node10 --> node11
        node11 --> node5
    end
    node5 --> node12["Sum daily payments for total SIA payment"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:3971:3978"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the Service Intensity Add-on (SIA) payment for hospice end-of-life care, determining eligibility and payment amounts for each day based on units provided and applicable rates.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                           | Implementation Details                                                                                                                                                     |
| ------- | --------------- | ----------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | SIA payment rate selection    | When calculating the SIA payment rate, use QIP rates if the QIP indicator is '1'; otherwise, use standard rates. In both cases, the rate is adjusted by the beneficiary wage index and divided by 24. | QIP rates: LS = 940.24, NLS = 428.18. Standard rates: LS = 958.94, NLS = 436.69. The formula is ((LS rate \* wage index) + NLS rate) / 24. The result is a rounded number. |
| BR-002  | Calculation     | EOL units to hours conversion | For each day with EOL add-on units greater than zero, convert units to hours by dividing by 4 and rounding. If units are 16 or more, cap hours at 4 for that day.                                     | Each day is processed independently. 4 units equal 1 hour. Maximum hours per day is 4. Hours are rounded to two decimal places.                                            |
| BR-003  | Calculation     | Daily SIA payment calculation | For each day with EOL hours calculated, the daily SIA payment is determined by multiplying the hours by the SIA payment rate. The result is rounded.                                                  | Daily payment is a number rounded to two decimal places. Calculated as hours \* SIA payment rate.                                                                          |
| BR-004  | Calculation     | Total SIA payment aggregation | The total SIA payment for the week is the sum of the daily SIA payments for all seven days.                                                                                                           | Total payment is a number rounded to two decimal places. Calculated as the sum of the seven daily SIA payments.                                                            |
| BR-005  | Decision Making | SIA units eligibility flag    | If any end-of-life add-on units are present for any of the seven days, the SIA units indicator is set to 'Y'; otherwise, it is set to 'N' and the SIA calculation is skipped.                         | The SIA units indicator is a single-character flag with possible values 'Y' or 'N'.                                                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3840" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V200-CALC-RHC-EOL-SIA, the code checks all seven days for EOL add-on units. If any are present, it flags SIA-UNITS-IND as 'Y'; otherwise, it skips the rest of the SIA logic.

```cobol
224700 V200-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V200-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3859" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After flagging SIA units, the code calculates the SIA payment rate. It uses Q or standard rates depending on the QIP flag, and always divides by 24 to get an hourly rate.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2020-V200-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2020-V200-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2020-V200-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2020-V200-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3872" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day with EOL units, the code converts units to hours (max 4 per day), then multiplies by the SIA rate to get the daily payment. This logic repeats for all seven days.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3881" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After figuring out the hours for day 1, the code multiplies by the SIA rate to get the payment for that day. Same pattern repeats for the other days.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3887" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code repeats the same logic for day 2: convert units to hours, cap at 4, multiply by rate, and store the result. This ensures each day's SIA payment is handled individually.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 = BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3901" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 3 gets the same treatment: units are converted to hours, capped, and multiplied by the SIA rate for that day's payment.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
233900         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3915" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For day 4, the code only runs the calculation if there are units. Otherwise, it skips to the next day.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 = BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3929" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 5 follows the same pattern: units are converted to hours (max 4), then multiplied by the rate for the day's payment.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3943" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 6: if units are 16 or more, hours are set to 4; otherwise, units are divided by 4 and rounded. The payment is then calculated.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 = BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3957" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 7 uses the same logic: cap at 4 hours, multiply by the rate, and store the payment for that day.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 = BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3971" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds up all seven daily SIA payments to get the total SIA payment for the week.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing and Coding RHC 0651 Payments (2020)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate total pay rate"] --> node2{"Is SIA-UNITS-IND = 'Y'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3989:3990"
    node2 -->|"Yes"| node3{"Is RHC-HIGH-DAY-IND = 'Y'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3994:4004"
    node3 -->|"Yes"| node4["Assign billing rate code '77'"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3996:3997"
    node3 -->|"No"| node5{"Is RHC-LOW-DAY-IND = 'Y'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4000:4001"
    node5 -->|"Yes"| node6["Assign billing rate code '74'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:4001:4001"
    node2 -->|"No"| node7{"Is RHC-HIGH-DAY-IND = 'Y'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:4007:4017"
    node7 -->|"Yes"| node8["Assign billing rate code '75'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:4010:4010"
    node7 -->|"No"| node9{"Is RHC-LOW-DAY-IND = 'Y'?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:4013:4014"
    node9 -->|"Yes"| node10["Assign billing rate code '73'"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:4014:4014"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total RHC payment and determines the billing rate code for a payment record based on SIA and RHC day type indicators.

| Rule ID | Category        | Rule Name                     | Description                                                                                  | Implementation Details                                                                                                                              |
| ------- | --------------- | ----------------------------- | -------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Total pay rate calculation    | The total pay rate is calculated as the sum of the high day and low day RHC payment amounts. | The total pay rate is a number representing the sum of the high and low day payment amounts. No specific output format is enforced in this section. |
| BR-002  | Decision Making | SIA high day billing code     | If SIA units are present and the day is a high RHC day, assign billing rate code '77'.       | The billing rate code is set to the string '77'.                                                                                                    |
| BR-003  | Decision Making | SIA low day billing code      | If SIA units are present and the day is a low RHC day, assign billing rate code '74'.        | The billing rate code is set to the string '74'.                                                                                                    |
| BR-004  | Decision Making | Non-SIA high day billing code | If SIA units are not present and the day is a high RHC day, assign billing rate code '75'.   | The billing rate code is set to the string '75'.                                                                                                    |
| BR-005  | Decision Making | Non-SIA low day billing code  | If SIA units are not present and the day is a low RHC day, assign billing rate code '73'.    | The billing rate code is set to the string '73'.                                                                                                    |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3986" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V200-SUM-RHC-0651-RATE, the code adds up the high and low RHC payments, then sets the BILL-RTC code based on which flags are set for SIA and RHC day type.

```cobol
244600 V200-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4007" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the function sets the BILL-RTC code based on the SIA-UNITS-IND, RHC-HIGH-DAY-IND, and RHC-LOW-DAY-IND flags. If SIA units are present, it picks '77' for high days or '74' for low days. If not, it uses '75' for high days or '73' for low days. This encodes which billing path was taken for later processing.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### Processing CHC 0652 Revenue Code

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing code '0652'?"}
    node1 -->|"Yes"| node2["Process special handling for '0652'"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3676:3676"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3677:3678"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a billing record requires special CHC payment processing based on its revenue code.

| Rule ID | Category        | Rule Name                 | Description                                                                                                   | Implementation Details                                                                                                       |
| ------- | --------------- | ------------------------- | ------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | CHC 0652 special handling | When the billing record's revenue code is '0652', the system triggers CHC-specific payment calculation logic. | The revenue code is a 4-character alphanumeric field. No additional constants or output formats are specified for this rule. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3676" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2020-V200-PROCESS-DATA, the code checks if BILL-REV2 is '0652' and, if so, calls the CHC calculation routine. This makes sure CHC-specific payment logic runs when that service is present.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2020-V200-CHC-0652
203600           THRU 2020-V200-CHC-0652-EXIT.
```

---

</SwmSnippet>

### Calculating CHC 0652 Payment

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment rate calculation"] --> node2{"Are any units billed?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:4025:4029"
    node2 -->|"No"| node3["Exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:4027:4029"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4028:4029"
    node2 -->|"Yes"| node4{"Is claim QIP eligible?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4040:4068"
    node4 -->|"Yes"| node5{"Are units billed < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4032:4037"
    node5 -->|"Yes"| node6{"Are prior service days < 60?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:4044:4055"
    node6 -->|"Yes"| node7["Calculate payment rate: (131.04 * wage
index + 59.67)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:4045:4048"
    node6 -->|"No"| node8["Calculate payment rate: (103.56 * wage
index + 47.16)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:4051:4054"
    node5 -->|"No"| node9["Calculate payment rate: ((940.24 * wage
index + 428.18) / 24) * (units / 4)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:4059:4063"
    node4 -->|"No"| node10{"Are units billed < 32?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:4073:4095"
    node10 -->|"Yes"| node11{"Are prior service days < 60?"}
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:4075:4086"
    node11 -->|"Yes"| node12["Calculate payment rate: (133.64 * wage
index + 60.86)"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:4076:4079"
    node11 -->|"No"| node13["Calculate payment rate: (105.62 * wage
index + 48.10)"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:4082:4085"
    node10 -->|"No"| node14["Calculate payment rate: ((958.94 * wage
index + 436.69) / 24) * (units / 4)"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:4089:4093"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rate for CHC 0652 claims by applying a set of business rules based on billing units, QIP eligibility, and prior service days. The output ensures the payment rate is consistent with regulatory and contractual requirements.

| Rule ID | Category        | Rule Name                                           | Description                                                                                                                                                      | Implementation Details                                                                                                                                                                     |
| ------- | --------------- | --------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | High RHC rate for low units and short prior service | If the number of units billed is less than 32 and prior service days are less than 60, the high RHC rate formula is used for payment calculation.                | For QIP: Payment rate = (131.04 \* wage index + 59.67). For non-QIP: Payment rate = (133.64 \* wage index + 60.86).                                                                        |
| BR-002  | Calculation     | Low RHC rate for low units and long prior service   | If the number of units billed is less than 32 and prior service days are 60 or more, the low RHC rate formula is used for payment calculation.                   | For QIP: Payment rate = (103.56 \* wage index + 47.16). For non-QIP: Payment rate = (105.62 \* wage index + 48.10).                                                                        |
| BR-003  | Calculation     | Prorated rate for high units                        | If the number of units billed is 32 or more, the payment rate is calculated using a proration formula based on the applicable constants and the number of units. | For QIP: Payment rate = ((940.24 \* wage index + 428.18) / 24) \* (units / 4). For non-QIP: Payment rate = ((958.94 \* wage index + 436.69) / 24) \* (units / 4).                          |
| BR-004  | Decision Making | No units billed exclusion                           | If there are no units billed, the payment calculation is skipped and no payment rate is set for the claim.                                                       | No payment rate is calculated or output if units billed is zero or less.                                                                                                                   |
| BR-005  | Decision Making | QIP eligibility rate selection                      | If the QIP indicator is set, the payment rate is calculated using the QIP-specific rates and formulas.                                                           | QIP-specific constants: High RHC LS Rate Q = 131.04, High RHC NLS Rate Q = 59.67, Low RHC LS Rate Q = 103.56, Low RHC NLS Rate Q = 47.16, CHC LS Rate Q = 940.24, CHC NLS Rate Q = 428.18. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4025" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2020-V200-CHC-0652, the function exits right away if there are no units to process. If there are units, it branches into different rate logic depending on the unit count and QIP indicator.

```cobol
251200 2020-V200-CHC-0652.
251300
251900     IF BILL-UNITS2 NOT > 0
252000        GO TO 2020-V200-CHC-0652-EXIT
252100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4032" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

When units are under 32, the code sets up the date fields and calls the prior service days calculation. That value decides if the high or low RHC rate applies for this chunk.

```cobol
252800     IF BILL-UNITS2 < 32
252900        INITIALIZE DATE-CALCULATION-FIELDS
253000        MOVE BILL-LINE-ITEM-DOS2 TO DATE-2-DOS
253100        PERFORM V200-CALC-PRIOR-SVC-DAYS
253200           THRU V200-CALC-PRIOR-SVC-DAYS-EXIT
253300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4040" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2020-V200-CHC-0652, the code checks the QIP indicator. If it's set, it uses the '-Q' rates for all calculations; otherwise, it uses the standard rates. This switches the payment logic based on the billing scenario.

```cobol
253900     IF BILL-QIP-IND = '1'
254000
254400        IF BILL-UNITS2 < 32
254500
254900           IF PRIOR-SVC-DAYS < 60
255000              COMPUTE WRK-PAY-RATE2 ROUNDED =
255100                      ((2020-V200-HIGH-RHC-LS-RATE-Q *
255200                        BILL-BENE-WAGE-INDEX) +
255300                        2020-V200-HIGH-RHC-NLS-RATE-Q)
255400
255800           ELSE
255900              COMPUTE WRK-PAY-RATE2 ROUNDED =
256000                      ((2020-V200-LOW-RHC-LS-RATE-Q *
256100                        BILL-BENE-WAGE-INDEX) +
256200                        2020-V200-LOW-RHC-NLS-RATE-Q)
256300           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4058" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For units 32 or more, the code uses a proration formula with the Q rates, then exits. This handles the high-unit scenario in one shot, skipping the rest of the rate logic.

```cobol
257100        ELSE
257200           COMPUTE WRK-PAY-RATE2 ROUNDED =
257300                   (((2020-V200-CHC-LS-RATE-Q *
257400                      BILL-BENE-WAGE-INDEX) +
257500                      2020-V200-CHC-NLS-RATE-Q) / 24) *
257600                      (BILL-UNITS2 / 4)
257700        END-IF
257800
257900        GO TO 2020-V200-CHC-0652-EXIT
258000
258100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4071" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the QIP indicator isn't set, the code runs the same rate logic as before, but with the standard rates. The structure is identical, just using a different set of variables.

```cobol
258700     IF BILL-QIP-IND NOT = '1'
258800
259200        IF BILL-UNITS2 < 32
259300
259700           IF PRIOR-SVC-DAYS < 60
259800              COMPUTE WRK-PAY-RATE2 ROUNDED =
259900                      ((2020-V200-HIGH-RHC-LS-RATE *
260000                        BILL-BENE-WAGE-INDEX) +
260100                        2020-V200-HIGH-RHC-NLS-RATE)
260200
260600           ELSE
260700              COMPUTE WRK-PAY-RATE2 ROUNDED =
260800                      ((2020-V200-LOW-RHC-LS-RATE *
260900                        BILL-BENE-WAGE-INDEX) +
261000                        2020-V200-LOW-RHC-NLS-RATE)
261100           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4088" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The function ends by setting WRK-PAY-RATE2 using a bunch of nested checks: QIP indicator, unit count, and prior service days. It picks the right rate and formula for each case, so the payment matches the billing rules.

```cobol
261800        ELSE
261900             COMPUTE WRK-PAY-RATE2 ROUNDED =
262000                     (((2020-V200-CHC-LS-RATE *
262100                        BILL-BENE-WAGE-INDEX) +
262200                        2020-V200-CHC-NLS-RATE) / 24) *
262300                        (BILL-UNITS2 / 4)
262400        END-IF
262500     END-IF.
```

---

</SwmSnippet>

### Processing IRC 0655 Revenue Code

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3681:3681"
    node1 --> node2{"Is billing code '0655'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3681:3681"
    node2 -->|"Yes"| node3{"Is quality indicator '1'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:4105:4105"
    node3 -->|"Yes"| node4["Calculate IRC payment (quality-adjusted)"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:4106:4108"
    node3 -->|"No"| node5["Calculate IRC payment (standard)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:4111:4113"
    node2 -->|"No"| node6["Proceed to next check"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3686:3686"
    node6 --> node7{"Is billing code '0656'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3686:3686"
    node7 -->|"Yes"| node8{"Is quality indicator '1'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:4124:4124"
    node8 -->|"Yes"| node9["Calculate GIC payment (quality-adjusted)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:4125:4127"
    node8 -->|"No"| node10["Calculate GIC payment (standard)"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:4130:4132"
    node7 -->|"No"| node11["Continue"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:3691:3691"
    node4 --> node12["Aggregate all payment rates into total"]
    node5 --> node12
    node9 --> node12
    node10 --> node12
    node11 --> node12
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:3691:3696"
    node12 --> node13["Store payment results"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:3699:3702"
    node13 --> node14["Reset working payment rates to zero"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:3705:3708"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and calculates payment amounts for IRC (0655) and GIC (0656) revenue codes based on billing data and quality indicators, then aggregates and stores the results for billing.

| Rule ID | Category       | Rule Name                   | Description                                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                                                                 |
| ------- | -------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation    | IRC payment calculation     | When the billing revenue code is '0655', calculate the IRC payment using either the quality-adjusted or standard rate, depending on whether the quality indicator is '1'. | Revenue code: '0655'. Quality indicator: '1'. Payment is calculated as ((labor share rate \* provider wage index) + non-labor share rate) \* units. If quality indicator is '1', use quality-adjusted rates; otherwise, use standard rates.                                                            |
| BR-002  | Calculation    | GIC payment calculation     | When the billing revenue code is '0656', calculate the GIC payment using either the quality-adjusted or standard rate, depending on whether the quality indicator is '1'. | Revenue code: '0656'. Quality indicator: '1'. Payment is calculated as ((labor share rate \* provider wage index) + non-labor share rate) \* units. If quality indicator is '1', use quality-adjusted rates; otherwise, use standard rates.                                                            |
| BR-003  | Calculation    | Total payment aggregation   | Aggregate all calculated payment rates and SIA add-on payments into the total payment amount for the bill.                                                                | Total payment is the sum of all working payment rates (including IRC, GIC, and others) plus the SIA add-on total. SIA add-on total is the sum of seven daily add-on payments. Output format for total payment is a number with up to 6 digits before the decimal and 2 digits after (e.g., 999999.99). |
| BR-004  | Writing Output | Store payment results       | Store each calculated payment rate in its corresponding billing field after aggregation.                                                                                  | Each payment rate is stored in a billing field with a format of up to 6 digits before the decimal and 2 digits after (e.g., 999999.99).                                                                                                                                                                |
| BR-005  | Technical Step | Reset working payment rates | Reset all working payment rates to zero after storing the results, preparing for the next calculation cycle.                                                              | All working payment rates are set to zero. This ensures no carryover between calculation cycles.                                                                                                                                                                                                       |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3681" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2020-V200-PROCESS-DATA, the code checks if IRC billing is present and calls the IRC calculation routine. This adds the payment for inpatient respite care to the bill if needed.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2020-V200-IRC-0655
204100           THRU 2020-V200-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4103" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2020-V200-IRC-0655 checks the QIP indicator and picks the right set of rates. It adjusts the labor share by the provider wage index, adds the non-labor share, and multiplies by the units to get the payment.

```cobol
263600 2020-V200-IRC-0655.
263700
264100     IF BILL-QIP-IND = '1'
264200        COMPUTE WRK-PAY-RATE3 ROUNDED =
264300               ((2020-V200-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
264400                 + 2020-V200-IRC-NLS-RATE-Q) *  BILL-UNITS3
264500
264900     ELSE
265000        COMPUTE WRK-PAY-RATE3 ROUNDED =
265100               ((2020-V200-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
265200                 + 2020-V200-IRC-NLS-RATE) *  BILL-UNITS3
265300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3686" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2020-V200-PROCESS-DATA, the code checks for the GIC revenue code and calls the GIC calculation routine if present. This lets the bill include payments for general inpatient care when needed.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2020-V200-GIC-0656
204600           THRU 2020-V200-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="4122" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2020-V200-GIC-0656 checks the QIP indicator and uses the right set of rates. It adjusts the labor share by the provider wage index, adds the non-labor share, and multiplies by the units for the payment.

```cobol
266400 2020-V200-GIC-0656.
266500
266900     IF BILL-QIP-IND = '1'
267000        COMPUTE WRK-PAY-RATE4 ROUNDED =
267100               ((2020-V200-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
267200                 + 2020-V200-GIC-NLS-RATE-Q) *  BILL-UNITS4
267300
267700     ELSE
267800        COMPUTE WRK-PAY-RATE4 ROUNDED =
267900               ((2020-V200-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
268000                 + 2020-V200-GIC-NLS-RATE) *  BILL-UNITS4
268100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3691" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2020-V200-PROCESS-DATA, the code sums up all the working pay rates and the SIA add-on for the total payment. Then it moves each working rate to its billing field and clears the working rates for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205800
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2019 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 2018-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:199:199"
    node1 -->|"Yes"| node2["Call 2019-V190-PROCESS-DATA to process
billing data"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:200:201"
    node2 --> node3["Exit function"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:202:202"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to process billing data using the 2019 billing rules based on the billing-from-date. It ensures that billing records dated after September 30, 2018, are processed using the updated logic.

| Rule ID | Category        | Rule Name                    | Description                                                                                                                                                                | Implementation Details                                                                                                                                     |
| ------- | --------------- | ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2019 Billing Logic Branching | If the billing-from-date is after September 30, 2018, process the billing data using the 2019 billing logic. Otherwise, exit the function without invoking the 2019 logic. | The cutoff date is 20180930 (September 30, 2018). The billing-from-date is compared as a numeric value in the format CCYYMMDD (century, year, month, day). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="199" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2019 range and calls the 2019 billing logic if so. This switches the processing to the right set of rules for that year.

```cobol
038700     IF BILL-FROM-DATE > 20180930
038800        PERFORM 2019-V190-PROCESS-DATA
038900           THRU 2019-V190-PROCESS-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## Entering 2019 Billing Routine

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any service units (1-4) > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3145:3151"
    node1 -->|"Yes"| node2["2019 RHC 0651 Revenue Code Processing"]
    
    node1 -->|"No"| node3{"Is Routine Home Care ('0651') present?"}
    
    node3 -->|"Yes"| node4["2019 RHC 0651 Revenue Code Processing"]
    
    node3 -->|"No"| node5["Continue"]
    node4 --> node6["Calculating Prior Service Days (2019)"]
    
    node6 --> node7["Splitting RHC Days and Applying Rates (2019)"]
    
    node7 --> node8["Calculating EOL SIA Payments (2019)"]
    
    node8 --> node9["Summing and Coding RHC Payments (2019)"]
    
    node5 --> node9
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "2019 RHC 0651 Revenue Code Processing"
node4:::HeadingStyle
click node6 goToHeading "Calculating Prior Service Days (2019)"
node6:::HeadingStyle
click node7 goToHeading "Splitting RHC Days and Applying Rates (2019)"
node7:::HeadingStyle
click node8 goToHeading "Calculating EOL SIA Payments (2019)"
node8:::HeadingStyle
click node9 goToHeading "Summing and Coding RHC Payments (2019)"
node9:::HeadingStyle
click node2 goToHeading "2019 RHC 0651 Revenue Code Processing"
node2:::HeadingStyle
click node3 goToHeading "2019 RHC 0651 Revenue Code Processing"
node3:::HeadingStyle
```

This section governs the validation and processing of 2019 healthcare billing records, ensuring that only valid records are processed for payment and that payments are calculated according to business rules for routine home care and service intensity add-ons.

| Rule ID | Category        | Rule Name                | Description                                                                                                                                              | Implementation Details                                                                                                                                                  |
| ------- | --------------- | ------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Service unit upper limit | If any service unit field (slots 1-4) exceeds 1000, the record is rejected and an error code is set. No further billing logic is applied to that record. | The upper limit for each service unit field is 1000. If exceeded, the return code is set to '10'.                                                                       |
| BR-002  | Calculation     | SIA payment aggregation  | The total SIA (Service Intensity Add-on) payment is calculated as the sum of the daily SIA payment amounts for days 1 through 7.                         | The total SIA payment is the sum of seven daily payment amounts. Each daily amount is a number. The total is stored as a number with up to six digits and two decimals. |
| BR-003  | Decision Making | RHC revenue code routing | If the revenue code '0651' is present in the first slot, the record is routed to the 2019 routine home care (RHC) processing logic.                      | The revenue code '0651' identifies routine home care. Only the first revenue code field is checked in this section.                                                     |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3142" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2019-V190-PROCESS-DATA, the code blocks any record with more than 1000 units in any slot by setting a return code and exiting. This filters out bad data before any billing logic runs.

```cobol
201100 2019-V190-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201900        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2019-V190-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3154" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code checks the revenue codes and calls the matching routine for each one. For example, if BILL-REV1 is '0651', it runs the RHC logic for that code.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2019-V190-RHC-0651
203100           THRU 2019-V190-RHC-0651-EXIT.
```

---

</SwmSnippet>

### 2019 RHC 0651 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Evaluate billing line eligibility"] --> node2{"Are billed units (BILL-UNITS1) > 0?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3198:3201"
    node2 -->|"No"| node7["Exit: Billing line not eligible"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3201:3203"
    node2 -->|"Yes"| node3{"Is date of service
(BILL-LINE-ITEM-DOS1) on or after
admission date (BILL-ADMISSION-DATE)?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3206:3208"
    node3 -->|"No"| node7
    node3 -->|"Yes"| node4["Calculate prior service days"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3212:3214"
    node4 --> node5["Evaluate RHC days"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3216:3217"
    node5 --> node6["Calculate end-of-life SIA"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3219:3220"
    node6 --> node8["Sum up final RHC rate"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3222:3223"
    node8 --> node7["Exit"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3202:3223"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a billing line for Revenue Code 0651 is eligible for processing under 2019 RHC rules and, if so, performs a series of calculations to determine the final rate.

| Rule ID | Category        | Rule Name                                      | Description                                                                                                                                                                             | Implementation Details                                                                                                                                                                        |
| ------- | --------------- | ---------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Minimum billed units eligibility               | A billing line is considered eligible for processing only if the number of billed units is greater than zero.                                                                           | The minimum value for billed units is 1. If billed units are zero or less, the billing line is not processed further.                                                                         |
| BR-002  | Data validation | Service date after admission eligibility       | A billing line is considered eligible for processing only if the date of service is on or after the admission date.                                                                     | The date of service must not be before the admission date. If it is, the billing line is not processed further.                                                                               |
| BR-003  | Calculation     | Sequential RHC calculations for eligible lines | For billing lines that meet eligibility criteria, the system calculates prior service days, evaluates RHC days, calculates end-of-life SIA, and sums up the final RHC rate in sequence. | The calculations are performed in the following order: prior service days, RHC days, end-of-life SIA, and final RHC rate. Each calculation step is performed only for eligible billing lines. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3198" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2019-V190-RHC-0651, the code skips any record with zero units or a service date before admission. Only valid, billable records get processed.

```cobol
208500 2019-V190-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2019-V190-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3206" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units check, the code immediately skips any record where the service date is before admission. This double filter ensures only legit records move forward.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2019-V190-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3212" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the checks, the code copies the service date for calculation, then chains through prior service days, RHC days evaluation, EOL SIA calculation, and finally sums up the rates for this billing line.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V190-CALC-PRIOR-SVC-DAYS
211200        THRU V190-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V190-EVAL-RHC-DAYS
211500        THRU V190-EVAL-RHC-DAYS-EXIT.
211600
211800     PERFORM V190-CALC-RHC-EOL-SIA
211800        THRU V190-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V190-SUM-RHC-0651-RATE
212100        THRU V190-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Prior Service Days (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Set admission date and date of service;
calculate days between them"] --> node2{"Are add-on units for prior benefit days
greater than zero?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3625:3636"
    node2 -->|"Yes"| node3["Set prior benefit days to add-on units"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3639:3643"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3640:3641"
    node2 -->|"No"| node4["Set prior benefit days to zero"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3642:3642"
    node3 --> node5["Calculate prior service days: days
between admission and service plus prior
benefit days"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3646:3647"
    node4 --> node5

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the prior service days for a billing record by determining the days between admission and service dates and adjusting for any prior benefit add-on units.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                           | Implementation Details                                                                                                                                                                |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Date to integer conversion           | Convert the admission date and date of service to integer values representing the number of days since a base date, enabling accurate date arithmetic.                                | The dates are in YYYYMMDD format and are converted to integer values representing days since a base date. This enables subtraction to determine the number of days between two dates. |
| BR-002  | Calculation     | Days between admission and service   | Calculate the number of days between the admission date and the date of service by subtracting the integer value of the admission date from the integer value of the date of service. | The result is a signed integer representing the number of days between the two dates.                                                                                                 |
| BR-003  | Calculation     | Total prior service days calculation | Calculate the total prior service days by adding the days between admission and service to the prior benefit days.                                                                    | The result is a whole number representing the total prior service days for the billing record.                                                                                        |
| BR-004  | Decision Making | Prior benefit days add-on            | If the number of add-on units for prior benefit days is greater than zero, set the prior benefit days to the value of these add-on units; otherwise, set prior benefit days to zero.  | Add-on units are whole numbers. If no add-on units are present, prior benefit days is set to zero.                                                                                    |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3623" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V190-CALC-PRIOR-SVC-DAYS, the code converts admission and service dates to integers, then subtracts them to get the days between. This is the base for all the downstream rate logic.

```cobol
268900 V190-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3639" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After getting the days between, the code checks for any prior add-on units and adds them in. The final prior service days value is the sum, which feeds into the next rate logic.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Days and Applying Rates (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Evaluate RHC days for billing"] --> node2{"Prior service days >= 60?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3231:3233"
    node2 -->|"Yes"| node3["Bill all days at low RHC rate"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3233:3238"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3234:3237"
    node2 -->|"No"| node4["Calculate high-rate days left"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3242:3242"
    node4 --> node5{"Are billing units <= high-rate days
left?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3245:3250"
    node5 -->|"Yes"| node6["Bill all days at high RHC rate"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3246:3249"
    node5 -->|"No"| node7["Bill high-rate days at high RHC rate"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3254:3256"
    node7 --> node8["Bill remaining days at low RHC rate"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3258:3261"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how RHC days are split and billed at high or low rates for 2019, based on prior service days and billing units. It applies the correct rates and calculates payment amounts accordingly.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                                                                | Implementation Details                                                                                                                                                                                                                                                                                                          |
| ------- | --------------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Low Rate Payment Calculation  | When billing at the low RHC rate, the payment amount is calculated using either the QIP or standard low RHC rates, multiplied by the beneficiary wage index and the number of low-rate days.                                               | If the QIP indicator is '1', use the QIP low RHC rates; otherwise, use the standard low RHC rates. The formula is: ((low RHC LS rate \* wage index) + low RHC NLS rate) \* number of low-rate days. The payment amount is rounded. Output includes the payment amount and a flag indicating low-rate days were processed.       |
| BR-002  | Calculation     | High Rate Payment Calculation | When billing at the high RHC rate, the payment amount is calculated using either the QIP or standard high RHC rates, multiplied by the beneficiary wage index and the number of high-rate days.                                            | If the QIP indicator is '1', use the QIP high RHC rates; otherwise, use the standard high RHC rates. The formula is: ((high RHC LS rate \* wage index) + high RHC NLS rate) \* number of high-rate days. The payment amount is rounded. Output includes the payment amount and a flag indicating high-rate days were processed. |
| BR-003  | Decision Making | All Days Low Rate Threshold   | If the number of prior service days is 60 or more, all billing units are billed at the low RHC rate.                                                                                                                                       | The threshold for switching to the low RHC rate is 60 prior service days. All billing units are assigned to low-rate billing. The output includes the total number of billed units at the low rate and the calculated payment amount.                                                                                           |
| BR-004  | Decision Making | All Days High Rate Condition  | If the number of prior service days is less than 60 and the billing units are less than or equal to the remaining high-rate days, all billing units are billed at the high RHC rate.                                                       | The maximum number of high-rate days is 60 minus prior service days. All billing units are assigned to high-rate billing. The output includes the total number of billed units at the high rate and the calculated payment amount.                                                                                              |
| BR-005  | Decision Making | Split High and Low Rate Days  | If the number of prior service days is less than 60 and the billing units exceed the remaining high-rate days, the first portion up to the high-rate days is billed at the high RHC rate, and the remainder is billed at the low RHC rate. | The split occurs at 60 minus prior service days. The first portion (up to the high-rate days left) is billed at the high rate, and the remainder is billed at the low rate. Outputs include the number of days and payment amounts for both high and low rates.                                                                 |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3231" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V190-EVAL-RHC-DAYS, the code checks if prior service days are 60 or more. If so, all units get the low rate. Otherwise, it figures out how many units get the high rate, splits them, and applies the right rates to each chunk.

```cobol
213000 V190-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V190-APPLY-LOW-RHC-RATE
213900           THRU V190-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V190-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3272" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V190-APPLY-LOW-RHC-RATE calculates the payment for low-rate RHC days, using either QIP or standard rates depending on the indicator. It also marks that low-rate days were processed.

```cobol
218700 V190-APPLY-LOW-RHC-RATE.
218800
218800
219200     MOVE LR-BILL-UNITS1  TO BILL-LOW-RHC-DAYS.
218800
218800
218800
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2019-V190-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2019-V190-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2019-V190-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2019-V190-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3241" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If prior service days are under 60, the code figures out how many units get the high rate, applies it, and if there are leftovers, applies the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V190-APPLY-HIGH-RHC-RATE
215700              THRU V190-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V190-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V190-APPLY-HIGH-RHC-RATE
216800              THRU V190-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V190-APPLY-LOW-RHC-RATE
217300              THRU V190-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3298" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V190-APPLY-HIGH-RHC-RATE calculates the payment for high-rate RHC days, using either QIP or standard rates. It also flags that high-rate days were processed.

```cobol
221700 V190-APPLY-HIGH-RHC-RATE.
221800
218800
218800
219200     MOVE HR-BILL-UNITS1  TO BILL-HIGH-RHC-DAYS.
218800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2019-V190-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2019-V190-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2019-V190-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2019-V190-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Calculating EOL SIA Payments (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Any end-of-life add-on units for days
1-7?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:225300:226500"
    node1 -->|"Yes"| node2{"Is QIP indicator '1'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:227700:228900"
    node1 -->|"No"| node3["Mark SIA units as 'N' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:226300:226400"
    node2 -->|"Yes"| node4["Calculate SIA payment rate (QIP: 671.83,
305.95, wage index)"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:227800:228100"
    node2 -->|"No"| node5["Calculate SIA payment rate (Standard:
685.30, 312.08, wage index)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:228600:229000"
    node4 --> loop1
    node5 --> loop1
    subgraph loop1["For each day with end-of-life add-on
units (days 1-7)"]
        loop1a{"Units for day >= 16?"}
        click loop1a openCode "hospr210/HOSPR210-stripped.cbl:230500:230900"
        loop1a -->|"Yes"| loop1b["Set hours to 4"]
        click loop1b openCode "hospr210/HOSPR210-stripped.cbl:230600:230700"
        loop1a -->|"No"| loop1c["Calculate hours as units/4"]
        click loop1c openCode "hospr210/HOSPR210-stripped.cbl:230800:230900"
        loop1b --> loop1d["Calculate daily payment: hours * SIA
rate"]
        click loop1d openCode "hospr210/HOSPR210-stripped.cbl:231100:231200"
        loop1c --> loop1d
    end
    loop1d --> node6["Sum daily payments for total SIA payment"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:242800:243500"
    node3 --> node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether SIA payments apply for a hospice claim, calculates the appropriate payment rate based on QIP status, computes daily payments for each eligible day, and sums these to produce the total SIA payment for the week.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                                             | Implementation Details                                                                                                                                        |
| ------- | --------------- | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | QIP-based SIA rate selection    | If the QIP indicator is '1', the SIA payment rate is calculated using the QIP-specific constants and the beneficiary wage index; otherwise, standard constants are used.                                | QIP SIA rate: ((671.83 \* wage index) + 305.95) / 24. Standard SIA rate: ((685.30 \* wage index) + 312.08) / 24. The result is rounded to two decimal places. |
| BR-002  | Calculation     | Daily hours calculation and cap | For each day with EOL add-on units, the number of hours is capped at 4 if units are 16 or more; otherwise, hours are calculated as units divided by 4, rounded to two decimal places.                   | If units >= 16, hours = 4. If units < 16, hours = units / 4, rounded to two decimal places. Applies separately to each of days 1-7.                           |
| BR-003  | Calculation     | Daily SIA payment calculation   | For each day with EOL add-on units, the daily SIA payment is calculated as the product of the calculated hours and the SIA payment rate, rounded to two decimal places.                                 | Daily payment = hours \* SIA payment rate, rounded to two decimal places. Applies to each of days 1-7 individually.                                           |
| BR-004  | Calculation     | Total SIA payment aggregation   | The total SIA payment amount for the week is calculated as the sum of the daily SIA payments for days 1-7.                                                                                              | Total payment = sum of daily payments for days 1-7. The result is a numeric value with two decimal places.                                                    |
| BR-005  | Decision Making | SIA eligibility flag            | If there are any EOL add-on units for days 1-7, the claim is flagged as eligible for SIA payment calculation; otherwise, SIA logic is skipped and the claim is marked as not eligible for SIA payments. | Eligibility is determined by the presence of units for any of the seven days. The flag is set to 'Y' for eligible, 'N' for not eligible.                      |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3323" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V190-CALC-RHC-EOL-SIA, the code checks all seven days for EOL add-on units. If any are present, it flags SIA-UNITS-IND as 'Y'; otherwise, it skips the rest of the SIA logic.

```cobol
224700 V190-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V190-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3342" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After flagging SIA units, the code calculates the SIA payment rate. It uses Q or standard rates depending on the QIP flag, and always divides by 24 to get an hourly rate.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2019-V190-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2019-V190-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2019-V190-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2019-V190-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3355" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day with EOL units, the code converts units to hours, capping at 4 hours per day. If units are less than 16, it divides by 4 and rounds.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3364" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After figuring out the hours for day 1, the code multiplies by the SIA rate to get the payment for that day. Same pattern repeats for the other days.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3370" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code repeats the same logic for day 2: convert units to hours, cap at 4, multiply by rate, and store the result. This ensures each day's SIA payment is handled individually.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 = BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3384" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 3 gets the same treatment: units are converted to hours, capped, and multiplied by the SIA rate for that day's payment.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
233900         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3398" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code handles the EOL add-on payment calculation for day 4. If there are any units, it computes the hours (capped at 4), multiplies by the SIA rate, and stores the result. This is the same pattern as the previous days and leads into the calculation for day 5.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 = BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3412" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code repeats the EOL add-on calculation for day 5. It checks for units, computes hours (capped at 4), multiplies by the SIA rate, and stores the payment. This mirrors the logic for the other days and keeps the calculation consistent.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3426" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code processes the EOL add-on for day 6. It only runs if there are units, applies the same 16-unit threshold and 4-hour cap, then calculates the daily payment. This continues the per-day calculation sequence.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 = BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3440" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code finalizes the per-day EOL add-on calculation for day 7, using the same logic as days 1-6. Each day's units are converted to hours (capped at 4), multiplied by the SIA rate, and stored. This ensures consistent, capped daily payments across the week.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 = BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3454" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code sums up the daily EOL add-on payments for all seven days to produce the total SIA payment amount for the week. This value feeds directly into the final billing calculation.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing and Coding RHC Payments (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate payment rate"] --> node2{"Service units indicator?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3472:3473"
    node2 -->|"Y"| node3{"High day indicator?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3477:3477"
    node3 -->|"Y"| node4["Assign billing code '77'"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3479:3480"
    node3 -->|"N"| node5{"Low day indicator?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2483:2484"
    node5 -->|"Y"| node6["Assign billing code '74'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3484:3484"
    node2 -->|"N"| node7{"High day indicator?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3492:3493"
    node7 -->|"Y"| node8["Assign billing code '75'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3493:3493"
    node7 -->|"N"| node9{"Low day indicator?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2496:2497"
    node9 -->|"Y"| node10["Assign billing code '73'"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:3497:3497"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total RHC payment rate and determines the appropriate billing code based on service unit and day indicators for 2019 RHC payments.

| Rule ID | Category        | Rule Name                  | Description                                                                                            | Implementation Details                                                                                                       |
| ------- | --------------- | -------------------------- | ------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | RHC Payment Rate Summation | The total RHC payment rate is calculated as the sum of the high-rate and low-rate RHC payment amounts. | The payment rate is a numeric value with up to 6 digits before the decimal and 2 digits after the decimal (e.g., 999999.99). |
| BR-002  | Decision Making | Billing Code 77 Assignment | If the service units indicator is 'Y' and the RHC high day indicator is 'Y', assign billing code '77'. | Billing code is a string value '77'.                                                                                         |
| BR-003  | Decision Making | Billing Code 74 Assignment | If the service units indicator is 'Y' and the RHC low day indicator is 'Y', assign billing code '74'.  | Billing code is a string value '74'.                                                                                         |
| BR-004  | Decision Making | Billing Code 75 Assignment | If the service units indicator is 'N' and the RHC high day indicator is 'Y', assign billing code '75'. | Billing code is a string value '75'.                                                                                         |
| BR-005  | Decision Making | Billing Code 73 Assignment | If the service units indicator is 'N' and the RHC low day indicator is 'Y', assign billing code '73'.  | Billing code is a string value '73'.                                                                                         |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3469" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V190-SUM-RHC-0651-RATE, the code adds up the high-rate and low-rate RHC payments, then sets the BILL-RTC code based on which SIA and RHC day flags are set. This marks the billing path for later processing.

```cobol
244600 V190-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3490" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code finalizes BILL-RTC based on the SIA and RHC flags. This step encodes the billing logic path for downstream systems, but doesn't affect the payment amount itself.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### Processing CHC Revenue Code (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing code '0652'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3159:3161"
    node1 -->|"Yes"| node2["Process special logic for code '0652'"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3160:3161"
    node1 -->|"No"| node3["(No further action)"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3161:3161"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to trigger special CHC payment logic based on the presence of revenue code '0652' in the billing data.

| Rule ID | Category        | Rule Name           | Description                                                                                                                    | Implementation Details                                                                                                     |
| ------- | --------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | CHC payment trigger | When the second billing revenue code is '0652', the system triggers the CHC payment calculation routine for that billing line. | The revenue code is a 4-character alphanumeric string. The constant value '0652' is used to identify CHC-related services. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3159" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2019-V190-PROCESS-DATA, the code checks if the second revenue code is '0652' and, if so, calls the CHC calculation routine. This triggers the logic for CHC payments when that service is present.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2019-V190-CHC-0652
203600           THRU 2019-V190-CHC-0652-EXIT.
```

---

</SwmSnippet>

### Calculating CHC Payment (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any units billed? (BILL-UNITS2 >
0)"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3510:3512"
    node1 -->|"No"| nodeExit["Exit"]
    click nodeExit openCode "hospr210/HOSPR210-stripped.cbl:3511:3512"
    node1 -->|"Yes"| node2{"Is claim QIP? (BILL-QIP-IND = '1')"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3523:3551"
    node2 -->|"Yes"| node3{"Are units billed < 32? (BILL-UNITS2 <
32)"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3525:3551"
    node3 -->|"Yes"| nodePriorSvc["Calculate prior service days"]
    click nodePriorSvc openCode "hospr210/HOSPR210-stripped.cbl:3516:3519"
    nodePriorSvc --> node4{"Prior service days < 60?
(PRIOR-SVC-DAYS < 60)"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3527:3538"
    node4 -->|"Yes"| node5["Calculate payment rate: High QIP rates
(LS: 132.19, NLS: 60.20)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3528:3531"
    node4 -->|"No"| node6["Calculate payment rate: Low QIP rates
(LS: 103.88, NLS: 47.30)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3534:3537"
    node3 -->|"No"| node7["Calculate payment rate: CHC QIP rates
(LS: 671.83, NLS: 305.95)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3542:3546"
    node2 -->|"No"| node8{"Are units billed < 32? (BILL-UNITS2 <
32)"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3556:3578"
    node8 -->|"Yes"| nodePriorSvc2["Calculate prior service days"]
    click nodePriorSvc2 openCode "hospr210/HOSPR210-stripped.cbl:3516:3519"
    nodePriorSvc2 --> node9{"Prior service days < 60?
(PRIOR-SVC-DAYS < 60)"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:3558:3569"
    node9 -->|"Yes"| node10["Calculate payment rate: High rates (LS:
134.84, NLS: 61.41)"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:3559:3562"
    node9 -->|"No"| node11["Calculate payment rate: Low rates (LS:
105.96, NLS: 48.25)"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:3565:3568"
    node8 -->|"No"| node12["Calculate payment rate: CHC rates (LS:
685.30, NLS: 312.08)"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:3572:3576"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the CHC payment rate for a billing line in 2019, using business rules based on units billed, QIP status, and prior service days. It ensures the correct rate and formula are applied for each scenario.

| Rule ID | Category        | Rule Name                                       | Description                                                                                                                                                                        | Implementation Details                                                                                                       |
| ------- | --------------- | ----------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | High QIP rate for low units and recent service  | If the claim is QIP and units billed are less than 32, and prior service days are less than 60, the payment rate is calculated using the high QIP rates: LS = 132.19, NLS = 60.20. | High QIP rates: LS = 132.19, NLS = 60.20. The formula is: (LS rate \* wage index) + NLS rate.                                |
| BR-002  | Calculation     | Low QIP rate for low units and extended service | If the claim is QIP and units billed are less than 32, and prior service days are 60 or more, the payment rate is calculated using the low QIP rates: LS = 103.88, NLS = 47.30.    | Low QIP rates: LS = 103.88, NLS = 47.30. The formula is: (LS rate \* wage index) + NLS rate.                                 |
| BR-003  | Calculation     | CHC QIP rate for high units                     | If the claim is QIP and units billed are 32 or more, the payment rate is calculated using the CHC QIP rates: LS = 671.83, NLS = 305.95, prorated by units billed.                  | CHC QIP rates: LS = 671.83, NLS = 305.95. The formula is: (((LS rate \* wage index) + NLS rate) / 24) \* (units billed / 4). |
| BR-004  | Calculation     | High rate for low units and recent service      | If the claim is not QIP and units billed are less than 32, and prior service days are less than 60, the payment rate is calculated using the high rates: LS = 134.84, NLS = 61.41. | High rates: LS = 134.84, NLS = 61.41. The formula is: (LS rate \* wage index) + NLS rate.                                    |
| BR-005  | Calculation     | Low rate for low units and extended service     | If the claim is not QIP and units billed are less than 32, and prior service days are 60 or more, the payment rate is calculated using the low rates: LS = 105.96, NLS = 48.25.    | Low rates: LS = 105.96, NLS = 48.25. The formula is: (LS rate \* wage index) + NLS rate.                                     |
| BR-006  | Calculation     | CHC rate for high units                         | If the claim is not QIP and units billed are 32 or more, the payment rate is calculated using the CHC rates: LS = 685.30, NLS = 312.08, prorated by units billed.                  | CHC rates: LS = 685.30, NLS = 312.08. The formula is: (((LS rate \* wage index) + NLS rate) / 24) \* (units billed / 4).     |
| BR-007  | Decision Making | No units billed exclusion                       | If no units are billed, the payment calculation is skipped and no payment rate is set for the billing line.                                                                        | No payment rate is calculated or output if the units billed are zero or less.                                                |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3508" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2019-V190-CHC-0652, the code exits immediately if there are no units to process. This prevents unnecessary calculations for empty billing lines.

```cobol
251200 2019-V190-CHC-0652.
251300
251900     IF BILL-UNITS2 NOT > 0
252000        GO TO 2019-V190-CHC-0652-EXIT
252100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3515" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if units are less than 32, the code sets up the date fields, copies the date of service, and calls V190-CALC-PRIOR-SVC-DAYS. This value is used to pick the right rate for the payment calculation.

```cobol
252800     IF BILL-UNITS2 < 32
252900        INITIALIZE DATE-CALCULATION-FIELDS
253000        MOVE BILL-LINE-ITEM-DOS2 TO DATE-2-DOS
253100        PERFORM V190-CALC-PRIOR-SVC-DAYS
253200           THRU V190-CALC-PRIOR-SVC-DAYS-EXIT
253300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3523" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2019-V190-CHC-0652, the code checks the QIP indicator. If it's set, it uses the '-Q' rates for all calculations; otherwise, it uses the standard rates. This switches the payment logic based on the billing scenario.

```cobol
253900     IF BILL-QIP-IND = '1'
254000
254400        IF BILL-UNITS2 < 32
254500
254900           IF PRIOR-SVC-DAYS < 60
255000              COMPUTE WRK-PAY-RATE2 ROUNDED =
255100                      ((2019-V190-HIGH-RHC-LS-RATE-Q *
255200                        BILL-BENE-WAGE-INDEX) +
255300                        2019-V190-HIGH-RHC-NLS-RATE-Q)
255400
255800           ELSE
255900              COMPUTE WRK-PAY-RATE2 ROUNDED =
256000                      ((2019-V190-LOW-RHC-LS-RATE-Q *
256100                        BILL-BENE-WAGE-INDEX) +
256200                        2019-V190-LOW-RHC-NLS-RATE-Q)
256300           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3541" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if units are 32 or more, the code uses a proration formula with the Q rates, then exits. This handles the high-unit scenario in one shot, skipping the rest of the rate logic.

```cobol
257100        ELSE
257200           COMPUTE WRK-PAY-RATE2 ROUNDED =
257300                   (((2019-V190-CHC-LS-RATE-Q *
257400                      BILL-BENE-WAGE-INDEX) +
257500                      2019-V190-CHC-NLS-RATE-Q) / 24) *
257600                      (BILL-UNITS2 / 4)
257700        END-IF
257800
257900        GO TO 2019-V190-CHC-0652-EXIT
258000
258100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3554" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the QIP indicator isn't set, the code runs the same rate logic as before, but with the standard rates. The structure is identical, just using a different set of variables.

```cobol
258700     IF BILL-QIP-IND NOT = '1'
258800
259200        IF BILL-UNITS2 < 32
259300
259700           IF PRIOR-SVC-DAYS < 60
259800              COMPUTE WRK-PAY-RATE2 ROUNDED =
259900                      ((2019-V190-HIGH-RHC-LS-RATE *
260000                        BILL-BENE-WAGE-INDEX) +
260100                        2019-V190-HIGH-RHC-NLS-RATE)
260200
260600           ELSE
260700              COMPUTE WRK-PAY-RATE2 ROUNDED =
260800                      ((2019-V190-LOW-RHC-LS-RATE *
260900                        BILL-BENE-WAGE-INDEX) +
261000                        2019-V190-LOW-RHC-NLS-RATE)
261100           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3571" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The function ends by setting WRK-PAY-RATE2 using a bunch of nested checks: QIP indicator, unit count, and prior service days. It picks the right rate and formula for each case, so the payment matches the billing rules.

```cobol
261800        ELSE
261900             COMPUTE WRK-PAY-RATE2 ROUNDED =
262000                     (((2019-V190-CHC-LS-RATE *
262100                        BILL-BENE-WAGE-INDEX) +
262200                        2019-V190-CHC-NLS-RATE) / 24) *
262300                        (BILL-UNITS2 / 4)
262400        END-IF
262500     END-IF.
```

---

</SwmSnippet>

### Processing IRC Revenue Code (2019)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"]
    node1 --> node2{"Is billing code 0655 present?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3164:3166"
    node2 -->|"Yes"| node3{"Is quality indicator present?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3588:3597"
    node3 -->|"Yes"| node4["Calculate quality-adjusted payment rate
for 0655"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3589:3591"
    node3 -->|"No"| node5["Calculate standard payment rate for 0655"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3594:3596"
    node1 --> node6{"Is billing code 0656 present?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3169:3171"
    node6 -->|"Yes"| node7{"Is quality indicator present?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3607:3616"
    node7 -->|"Yes"| node8["Calculate quality-adjusted payment rate
for 0656"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3608:3610"
    node7 -->|"No"| node9["Calculate standard payment rate for 0656"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:3613:3615"
    node4 --> node10["Sum all payment rates and additional
payments"]
    node5 --> node10
    node8 --> node10
    node9 --> node10
    node10["Sum all payment rates and additional
payments"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:3174:3179"
    node10 --> node11["Store results in bill fields"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:3182:3185"
    node11 --> node12["Reset intermediate payment rates to zero"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:3188:3191"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and calculates payment amounts for IRC and GIC revenue codes on a bill, applying quality adjustments and summing all relevant payment components.

| Rule ID | Category       | Rule Name                        | Description                                                                                                                                                                                 | Implementation Details                                                                                                                                                                                                            |
| ------- | -------------- | -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | IRC Payment Calculation for 0655 | When the third billing revenue code is '0655', the system calculates the IRC payment for that line using either the quality-adjusted or standard rate, depending on the quality indicator.  | The payment is calculated using either the quality-adjusted or standard rates. The formula is: ((LS rate \* provider wage index) + NLS rate) \* units. The result is stored as a number with up to 6 digits and 2 decimal places. |
| BR-002  | Calculation    | GIC Payment Calculation for 0656 | When the fourth billing revenue code is '0656', the system calculates the GIC payment for that line using either the quality-adjusted or standard rate, depending on the quality indicator. | The payment is calculated using either the quality-adjusted or standard rates. The formula is: ((LS rate \* provider wage index) + NLS rate) \* units. The result is stored as a number with up to 6 digits and 2 decimal places. |
| BR-003  | Calculation    | Total Payment Calculation        | The total payment amount for the bill is calculated as the sum of all working payment rates and the SIA add-on payment.                                                                     | The total payment is the sum of four working payment rates and the SIA add-on. The result is stored as a number with up to 6 digits and 2 decimal places.                                                                         |
| BR-004  | Writing Output | Store Payment Results            | Each working payment rate is stored in its corresponding billing payment field after calculation.                                                                                           | Each payment field is a number with up to 6 digits and 2 decimal places. The mapping is one-to-one between working payment rates and billing payment fields.                                                                      |
| BR-005  | Technical Step | Reset Intermediate Payment Rates | After storing the results, all intermediate working payment rates are reset to zero to prepare for the next calculation cycle.                                                              | All working payment rates are set to zero. These are numeric fields used for intermediate calculations.                                                                                                                           |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3164" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2019-V190-PROCESS-DATA, the code checks if the third revenue code is '0655' and, if so, calls the IRC calculation routine. This adds the payment for inpatient respite care to the bill if needed.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2019-V190-IRC-0655
204100           THRU 2019-V190-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3586" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2019-V190-IRC-0655 calculates the IRC payment. It picks Q or standard rates based on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE3.

```cobol
263600 2019-V190-IRC-0655.
263700
264100     IF BILL-QIP-IND = '1'
264200        COMPUTE WRK-PAY-RATE3 ROUNDED =
264300               ((2019-V190-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
264400                 + 2019-V190-IRC-NLS-RATE-Q) *  BILL-UNITS3
264500
264900     ELSE
265000        COMPUTE WRK-PAY-RATE3 ROUNDED =
265100               ((2019-V190-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
265200                 + 2019-V190-IRC-NLS-RATE) *  BILL-UNITS3
265300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3169" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2019-V190-PROCESS-DATA, the code checks for the GIC revenue code and calls the GIC calculation routine if present. This lets the bill include payments for general inpatient care when needed.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2019-V190-GIC-0656
204600           THRU 2019-V190-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3605" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

2019-V190-GIC-0656 calculates the GIC payment. It uses Q or standard rates depending on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE4.

```cobol
266400 2019-V190-GIC-0656.
266500
266900     IF BILL-QIP-IND = '1'
267000        COMPUTE WRK-PAY-RATE4 ROUNDED =
267100               ((2019-V190-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
267200                 + 2019-V190-GIC-NLS-RATE-Q) *  BILL-UNITS4
267300
267700     ELSE
267800        COMPUTE WRK-PAY-RATE4 ROUNDED =
267900               ((2019-V190-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
268000                 + 2019-V190-GIC-NLS-RATE) *  BILL-UNITS4
268100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3174" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2019-V190-PROCESS-DATA, the code sums up all the working pay rates and the SIA add-on for the total payment. Then it moves each working rate to its billing field and clears the working rates for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205800
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2018 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is the bill's from date
(BILL-FROM-DATE) after 2017-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:206:206"
    node1 -->|"Yes"| node2["Process billing data using 2018 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:207:208"
    node2 --> node3["End (no further processing)"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:209:209"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to process billing data using the 2018 rules based on the bill's from date. It acts as a gatekeeper for invoking the 2018 billing logic.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                       | Implementation Details                                                                                                                              |
| ------- | --------------- | ------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2018 billing logic trigger                       | If the bill's from date is after September 30, 2017, process the billing data using the 2018 rules.                                               | The date threshold is 20170930. The bill's from date is expected to be a numeric value in the format CCYYMMDD (e.g., 20171001 for October 1, 2017). |
| BR-002  | Decision Making | No 2018 billing logic for pre-October 2017 bills | If the bill's from date is not after September 30, 2017, do not process the billing data using the 2018 rules and end processing in this section. | The date threshold is 20170930. The bill's from date is expected to be a numeric value in the format CCYYMMDD.                                      |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="206" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after 20170930. If so, it calls the 2018 billing logic to handle that year's rules and exits.

```cobol
038700     IF BILL-FROM-DATE > 20170930
038800        PERFORM 2018-V180-PROCESS-DATA
038900           THRU 2018-V180-PROCESS-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## Entering 2018 Billing Routine

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any service units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2637:2643"
    node1 -->|"Yes"| node2["Mark bill for special handling and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2641:2642"
    node1 -->|"No"| node3{"Which revenue code applies?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2646:2656"
    node3 -->|"0651"| node4["2018 RHC 0651 Revenue Code Processing"]
    
    node3 -->|"0652"| node5["Calculating CHC Payment"]
    
    node3 -->|"0655"| node6["Inpatient respite care: check QIP
indicator"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3071:3079"
    node3 -->|"0656"| node7["General inpatient care: check QIP
indicator"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3090:3098"
    node4 --> node8["Sum all payment rates and add service
intensity"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2952:2990"
    node5 --> node8
    node6 --> node8
    node7 --> node8
    node8 --> node9["Store payment results and reset rates"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2666:2683"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "2018 RHC 0651 Revenue Code Processing"
node4:::HeadingStyle
click node5 goToHeading "Calculating CHC Payment"
node5:::HeadingStyle
```

This section governs the initial screening and routing of 2018 billing records, ensuring data integrity and directing records to the appropriate payment calculation logic based on revenue codes.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                                                                             | Implementation Details                                                                                                                                                                     |
| ------- | --------------- | ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Excessive service units rejection   | If any service unit count in a billing record exceeds 1000, the record is marked for special handling and is not processed further in this section.                                                     | The threshold for service units is 1000. The output for special handling is a return code of '10'.                                                                                         |
| BR-002  | Calculation     | RHC payment aggregation and storage | For revenue code '0651', all payment rates are summed and the service intensity amount is added to determine the total payment, which is then stored. Payment rates are reset after storing the result. | The total payment is the sum of all payment rates plus the service intensity amount. The result is stored in a designated output field, and payment rates are reset to zero after storing. |
| BR-003  | Decision Making | Revenue code routing                | Billing records are routed to specific payment calculation routines based on the value of the first revenue code.                                                                                       | Recognized revenue codes include '0651', '0652', '0655', and '0656'. Each code triggers a different calculation routine.                                                                   |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2634" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2018-V180-PROCESS-DATA, the code blocks any record with more than 1000 units in any billing slot by setting a return code and exiting. This prevents processing obviously bad or outlier data.

```cobol
201100 2018-V180-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201800        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2018-V180-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2646" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks if the first revenue code is '0651' and, if so, calls the RHC calculation routine for that code. This triggers the logic for RHC payments when that service is present.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2018-V180-RHC-0651
203100           THRU 2018-V180-RHC-0651-EXIT.
```

---

</SwmSnippet>

### 2018 RHC 0651 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing billing line item"] --> node2{"Are units to bill (> 0)?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2690:2692"
    node2 -->|"Yes"| node3{"Is service date on or after admission
date?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2693:2695"
    node2 -->|"No"| node6["Exit"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2694:2695"
    node3 -->|"Yes"| node4["Calculate prior service days"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2698:2700"
    node3 -->|"No"| node6
    node4 --> node5["Evaluate RHC days"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2704:2706"
    node5 --> node7["Calculate SIA"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2708:2709"
    node7 --> node8["Sum rates"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2711:2712"
    node8 --> node6
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2714:2715"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and processing of billing line items for the 2018 RHC 0651 Revenue Code. It ensures that only records with billable units and valid service dates are processed, and then performs a sequence of calculations for those records.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                               | Implementation Details                                                                                                                                                       |
| ------- | --------------- | ------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billable units required         | A billing line item is processed only if the number of units to bill is greater than zero. If the units are zero or less, the record is not processed further.                            | The threshold for processing is strictly greater than zero. No further processing occurs for records with zero or negative units.                                            |
| BR-002  | Data validation | Valid service date range        | A billing line item is processed only if the date of service is on or after the admission date. If the date of service is before the admission date, the record is not processed further. | The date of service must not be before the admission date. Records with earlier service dates are not processed.                                                             |
| BR-003  | Calculation     | Sequential billing calculations | For each valid billing line item, the system calculates prior service days, evaluates RHC days, calculates SIA, and sums the rates in sequence.                                           | The calculations are performed in the following order: prior service days, RHC days, SIA, and rate summing. Each calculation is performed by a dedicated process or routine. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2690" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In 2018-V180-RHC-0651, the code exits immediately if there are no units or if the date of service is before admission. Only valid, billable records get processed.

```cobol
208500 2018-V180-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2018-V180-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2698" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks if the date of service is before the admission date. If so, it exits. Only valid date ranges get processed further.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2018-V180-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2704" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now, the code sets up the date of service for calculation, then chains through prior service days calculation, RHC days evaluation, EOL SIA calculation, and finally sums up the rates for this billing line.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V180-CALC-PRIOR-SVC-DAYS
211200        THRU V180-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V180-EVAL-RHC-DAYS
211500        THRU V180-EVAL-RHC-DAYS-EXIT.
211600
211800     PERFORM V180-CALC-RHC-EOL-SIA
211800        THRU V180-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V180-SUM-RHC-0651-RATE
212100        THRU V180-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Prior Service Days (2018)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start: Use admission and service dates"] --> node2["Calculate days between admission and
service"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:3108:3115"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:3118:3119"
    node2 --> node3{"Are add-on day units greater than
zero?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3122:3126"
    node3 -->|"Yes"| node4["Set prior benefit days to add-on units"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3123:3123"
    node3 -->|"No"| node5["Set prior benefit days to zero"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3125:3125"
    node4 --> node6["Calculate total prior service days for
patient"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3129:3130"
    node5 --> node6
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total prior service days for a patient by determining the days between admission and service dates and adjusting for any add-on day units. The result is used to drive downstream rate logic.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                 | Implementation Details                                                                                      |
| ------- | --------------- | ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Admission date integer conversion    | Convert the admission date to an integer value representing the number of days since a base date, enabling date arithmetic for further calculations.        | The admission date is in YYYYMMDD format and is converted to an integer using the INTEGER-OF-DATE function. |
| BR-002  | Calculation     | Service date integer conversion      | Convert the service date to an integer value representing the number of days since a base date, enabling date arithmetic for further calculations.          | The service date is in YYYYMMDD format and is converted to an integer using the INTEGER-OF-DATE function.   |
| BR-003  | Calculation     | Days between admission and service   | Calculate the number of days between the admission date and the service date by subtracting the admission date integer from the service date integer.       | The result is a signed integer representing the number of days between the two dates.                       |
| BR-004  | Calculation     | Total prior service days calculation | Calculate the total prior service days for the patient as the sum of days between admission and service dates and prior benefit days.                       | Total prior service days = days between admission and service dates + prior benefit days.                   |
| BR-005  | Decision Making | Prior benefit days from add-on units | If the number of add-on day units is greater than zero, set prior benefit days to the value of add-on day units; otherwise, set prior benefit days to zero. | If add-on day units > 0, prior benefit days = add-on day units; if not, prior benefit days = 0.             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3106" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V180-CALC-PRIOR-SVC-DAYS, the code converts the admission and service dates to integers, then subtracts them to get the days between. This is the base for all the downstream rate logic.

```cobol
268900 V180-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3122" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds prior benefit days to the days between, giving the total prior service days. This value is used for rate selection in the next steps.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Days and Applying Rates (2018)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node2{"Has patient received >= 60 prior
service days?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2725:2730"
    node2 -->|"Yes (>= 60 days)"| node3["Bill all current days at low rate"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2726:2728"
    node3 --> node4["Apply low rate payment calculation"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2764:2777"
    node2 -->|"No (< 60 days)"| node6["Calculate high rate days left"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2734:2734"
    node6 --> node7{"Are all billing units <= high rate days
left?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2737:2737"
    node7 -->|"Yes"| node8["Bill all current days at high rate"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2738:2740"
    node8 --> node9["Apply high rate payment calculation"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2785:2798"
    node7 -->|"No"| node10["Split: Some days at high rate, remainder
at low rate"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2746:2751"
    node10 --> node11["Apply high rate payment calculation"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2747:2748"
    node11 --> node12["Apply low rate payment calculation"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2752:2753"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how RHC billing units are split between high and low rate buckets based on prior service days, and calculates payment amounts for each bucket using the appropriate rates.

| Rule ID | Category        | Rule Name                               | Description                                                                                                                                                                                                                          | Implementation Details                                                                                                                                                                                                                                                                                                                                    |
| ------- | --------------- | --------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Low rate payment calculation            | For low-rate days, payment is calculated using either QIP or standard low RHC rates, depending on the QIP indicator. The formula multiplies the sum of the wage-indexed LS rate and the NLS rate by the number of low-rate units.    | QIP indicator determines which rate set is used. Payment formula: ((LS rate \* wage index) + NLS rate) \* units. Payment amount is a number with two decimal places.                                                                                                                                                                                      |
| BR-002  | Calculation     | High rate payment calculation           | For high-rate days, payment is calculated using either QIP or standard high RHC rates, depending on the QIP indicator. The formula multiplies the sum of the wage-indexed LS rate and the NLS rate by the number of high-rate units. | QIP indicator determines which rate set is used. Payment formula: ((LS rate \* wage index) + NLS rate) \* units. Payment amount is a number with two decimal places.                                                                                                                                                                                      |
| BR-003  | Decision Making | Low rate assignment for >=60 prior days | If the patient has received 60 or more prior service days, all current billing units are assigned to the low-rate bucket and the low rate is applied to all units.                                                                   | The threshold is 60 prior service days. All billing units are assigned to the low-rate bucket. Payment is calculated using either QIP or standard low RHC rates, multiplied by the wage index and units. Payment amount is a number with two decimal places.                                                                                              |
| BR-004  | Decision Making | High rate assignment for <60 prior days | If the patient has fewer than 60 prior service days, calculate how many units can be billed at the high rate. If all current billing units fit within the remaining high-rate days, bill all at the high rate.                       | The threshold is 60 prior service days. High-rate days left is calculated as 60 minus prior service days. Payment is calculated using either QIP or standard high RHC rates, multiplied by the wage index and units. Payment amount is a number with two decimal places.                                                                                  |
| BR-005  | Decision Making | Split high and low rate assignment      | If the patient has fewer than 60 prior service days and billing units exceed the remaining high-rate days, split the units: bill the maximum allowed at the high rate, and the remainder at the low rate.                            | The threshold is 60 prior service days. High-rate days left is calculated as 60 minus prior service days. Units are split: high-rate bucket gets high-rate days left, low-rate bucket gets the remainder. Payment amounts are calculated separately for each bucket using their respective formulas. Payment amounts are numbers with two decimal places. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2723" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In V180-EVAL-RHC-DAYS, the code checks if prior service days are 60 or more. If so, all units are assigned to the low-rate bucket and the low rate is applied. Otherwise, it figures out how many units get the high rate and splits the rest to low rate, applying the rates in sequence.

```cobol
213000 V180-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V180-APPLY-LOW-RHC-RATE
213900           THRU V180-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V180-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2764" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V180-APPLY-LOW-RHC-RATE calculates the payment for low-rate RHC days, using either QIP or standard rates depending on the indicator. It also marks that low-rate days were processed.

```cobol
218700 V180-APPLY-LOW-RHC-RATE.
218800
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2018-V180-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2018-V180-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2018-V180-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2018-V180-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2733" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in V180-EVAL-RHC-DAYS, if prior service days are under 60, the code figures out how many units get the high rate. If all units fit, it applies the high rate and exits. If not, it splits the units, applies the high rate to the first chunk, then the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V180-APPLY-HIGH-RHC-RATE
215700              THRU V180-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V180-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V180-APPLY-HIGH-RHC-RATE
216800              THRU V180-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V180-APPLY-LOW-RHC-RATE
217300              THRU V180-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2785" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

V180-APPLY-HIGH-RHC-RATE calculates the payment for high-rate RHC days, using either QIP or standard rates. It also flags that high-rate days were processed.

```cobol
221700 V180-APPLY-HIGH-RHC-RATE.
221800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2018-V180-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2018-V180-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2018-V180-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2018-V180-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Calculating EOL SIA Eligibility and Setup

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are there any add-on units for any day
in the last week?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2808:2814"
    node1 -->|"Yes"| node2{"Is bill eligible for QIP?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2825:2834"
    node2 -->|"Yes"| node3["Calculate SIA payment rate using QIP
rates (657.61, 299.47) and wage index"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2826:2828"
    node2 -->|"No"| node4["Calculate SIA payment rate using
standard rates (670.90, 305.52) and wage
index"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2831:2833"
    node3 --> node5["Calculate daily payments for each day"]
    node4 --> node5
    subgraph loop1["For each day in last week (days 1-7)"]
        node5 --> node6{"Are add-on units for this day > 0?"}
        click node6 openCode "hospr210/HOSPR210-stripped.cbl:2838:2934"
        node6 -->|"Yes"| node7{"Are units >= 16?"}
        click node7 openCode "hospr210/HOSPR210-stripped.cbl:2841:2929"
        node7 -->|"Yes"| node8["Set hours to maximum (4)"]
        click node8 openCode "hospr210/HOSPR210-stripped.cbl:2842:2927"
        node7 -->|"No"| node9["Calculate proportional hours (units/4)"]
        click node9 openCode "hospr210/HOSPR210-stripped.cbl:2844:2929"
        node8 --> node10["Compute daily payment: hours * SIA
payment rate"]
        click node10 openCode "hospr210/HOSPR210-stripped.cbl:2847:2933"
        node9 --> node10
        node10 --> node6
    end
    node5 --> node11["Sum daily payments for total SIA payment
(SIA-PAY-AMT-TOTAL)"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2937:2944"
    node1 -->|"No"| node12["No SIA payment calculated"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2818:2819"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a bill is eligible for SIA payment based on EOL add-on units, calculates the appropriate payment rate, computes daily SIA payments, and aggregates them for the total weekly SIA payment.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                                                  | Implementation Details                                                                                                                            |
| ------- | --------------- | ----------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | SIA payment rate selection    | If SIA eligibility is set, the payment rate is determined by QIP status: QIP rates are used if QIP indicator is '1', otherwise standard rates are used. The rate is calculated as ((LS rate \* wage index) + NLS rate) / 24. | QIP rates: LS = 657.61, NLS = 299.47. Standard rates: LS = 670.90, NLS = 305.52. Wage index is a numeric value. Payment rate is a rounded number. |
| BR-002  | Calculation     | EOL units to hours conversion | For each day with EOL add-on units greater than zero, units are converted to hours by dividing by 4 and rounding, with a maximum of 4 hours. If units are 16 or more, hours are set to 4.                                    | Units are numeric values. Hours are calculated as units/4, rounded, capped at 4. If units >= 16, hours = 4.                                       |
| BR-003  | Calculation     | Daily SIA payment calculation | For each day with EOL add-on units, the daily SIA payment is calculated as hours multiplied by the SIA payment rate. Payments are rounded.                                                                                   | Daily payment is a rounded number: hours \* SIA payment rate.                                                                                     |
| BR-004  | Calculation     | Total SIA payment aggregation | The total SIA payment for the week is calculated as the sum of daily SIA payments for all seven days.                                                                                                                        | Total payment is a rounded number: sum of daily payments for days 1-7.                                                                            |
| BR-005  | Decision Making | EOL SIA eligibility           | If any EOL add-on units for the seven days are greater than zero, SIA eligibility is set and SIA payment calculation proceeds.                                                                                               | EOL add-on units are numeric values for each day (1-7). Eligibility is binary: 'Y' if any units > 0, 'N' otherwise.                               |
| BR-006  | Decision Making | No SIA payment when no units  | If none of the EOL add-on units for the week are greater than zero, no SIA payment is calculated and the process exits.                                                                                                      | No payment is calculated. Eligibility indicator is set to 'N'.                                                                                    |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2806" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V180-CALC-RHC-EOL-SIA`, the code checks all seven EOL add-on unit fields. If any are nonzero, SIA-UNITS-IND is set to 'Y' so the SIA logic runs. If all are zero, SIA-UNITS-IND is set to 'N' and the function exits—no SIA payment is needed.

```cobol
224700 V180-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V180-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2825" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after checking for EOL units, the code figures out the SIA payment rate. It picks either the Q or standard rates based on the QIP flag, applies the wage index, adds the NLS rate, and divides by 24. This sets up the rate used for all daily SIA calculations.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2018-V180-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2018-V180-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2018-V180-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2018-V180-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2838" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day with EOL add-on units, the code converts units to hours (divide by 4, max 4 hours), then multiplies by the SIA rate to get the day's payment. This repeats for all seven days.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2847" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After figuring out the hours for day 1, the code multiplies by the SIA rate to get the payment for that day. Same pattern repeats for the other days.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2853" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 2 gets the same treatment: units are converted to hours, capped, and multiplied by the SIA rate for that day's payment.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 = BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2867" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 3 gets the same logic: check units, convert to hours, cap at 4, and calculate the payment.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
233900         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2881" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For day 4, the code only runs the calculation if there are units. Otherwise, it skips to the next day.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 = BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2895" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 5 follows the same pattern: units are converted to hours (max 4), then multiplied by the rate for the day's payment.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2909" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 6: if units are 16 or more, hours are set to 4; otherwise, units are divided by 4 and rounded. The payment is then calculated.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 = BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2923" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 7 uses the same logic: cap at 4 hours, multiply by the rate, and store the payment for that day.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 = BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2937" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds up all seven daily SIA payments to get the total SIA payment for the week.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing RHC Payments and Setting Billing Codes

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate total pay rate (sum of high
and low rate amounts)"] --> node2{"SIA units indicator = 'Y'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2955:2956"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2960:2960"
    node2 -->|"Yes"| node3{"High day indicator = 'Y'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2962:2962"
    node2 -->|"No"| node6{"High day indicator = 'Y'?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2975:2975"
    node3 -->|"Yes"| node4["Set bill rate code to 77"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2963:2963"
    node3 -->|"No"| node5{"Low day indicator = 'Y'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2966:2966"
    node5 -->|"Yes"| node8["Set bill rate code to 74"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2967:2967"
    node6 -->|"Yes"| node7["Set bill rate code to 75"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2976:2976"
    node6 -->|"No"| node10{"Low day indicator = 'Y'?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2979:2979"
    node10 -->|"Yes"| node11["Set bill rate code to 73"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2980:2980"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total RHC payment rate and determines the billing rate code for downstream processing, based on SIA and RHC day indicators.

| Rule ID | Category        | Rule Name                     | Description                                                                                                  | Implementation Details                                                                                |
| ------- | --------------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Total pay rate calculation    | The total pay rate is calculated as the sum of the high-rate payment amount and the low-rate payment amount. | The total pay rate is a number with up to 6 digits before the decimal and 2 digits after the decimal. |
| BR-002  | Decision Making | SIA high day billing code     | If SIA units are present and it is a high RHC day, the billing rate code is set to 77.                       | The billing rate code is a two-character string. The value '77' is used for this scenario.            |
| BR-003  | Decision Making | SIA low day billing code      | If SIA units are present and it is a low RHC day, the billing rate code is set to 74.                        | The billing rate code is a two-character string. The value '74' is used for this scenario.            |
| BR-004  | Decision Making | Non-SIA high day billing code | If SIA units are not present and it is a high RHC day, the billing rate code is set to 75.                   | The billing rate code is a two-character string. The value '75' is used for this scenario.            |
| BR-005  | Decision Making | Non-SIA low day billing code  | If SIA units are not present and it is a low RHC day, the billing rate code is set to 73.                    | The billing rate code is a two-character string. The value '73' is used for this scenario.            |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2952" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V180-SUM-RHC-0651-RATE`, the code adds up the high-rate and low-rate payments for WRK-PAY-RATE1, then sets BILL-RTC based on the SIA and RHC day flags. This encodes which billing path was used for later processing.

```cobol
244600 V180-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2973" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The function finalizes BILL-RTC based on the SIA and RHC flags. This step encodes the billing logic path for downstream systems, but doesn't affect the payment amount itself.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### Branching to CHC Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-REV2 = '0652'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2651:2651"
    node1 -->|"Yes"| node2["Perform special processing for '0652'
(2018-V180-CHC-0652)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2652:2653"
    node2 --> node3["End"]
    node1 -->|"No"| node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2653:2653"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to invoke special CHC billing logic based on the value of the second revenue code. It acts as a decision point in the billing process flow.

| Rule ID | Category        | Rule Name           | Description                                                                                                  | Implementation Details                                                                                                 |
| ------- | --------------- | ------------------- | ------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | CHC billing trigger | When the second revenue code is '0652', the system triggers special CHC billing logic for that service line. | The value '0652' is the only value that triggers this logic in this section. The revenue code is a 4-character string. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2651" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2018-V180-PROCESS-DATA, the code checks if the second revenue code is '0652'. If so, it calls the CHC calculation routine to handle that service's payment logic.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2018-V180-CHC-0652
203600           THRU 2018-V180-CHC-0652-EXIT.
```

---

</SwmSnippet>

### Calculating CHC Payment

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any units billed?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2993:2995"
    node1 -->|"Yes"| node2{"Are units billed less than 32?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2998:3003"
    node1 -->|"No"| nodeExit["Exit"]
    click nodeExit openCode "hospr210/HOSPR210-stripped.cbl:2994:2994"
    node2 -->|"Yes"| node3{"Is claim a Quality Indicator (QIP)?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3006:3034"
    node2 -->|"No"| node6["Calculate CHC rate (uses CHC rates, wage
index, units)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:3025:3030"
    node3 -->|"Yes"| node4{"Prior service days less than 60?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3010:3021"
    node3 -->|"No"| node8["Calculate CHC rate (uses CHC rates, wage
index, units)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3025:3030"
    node4 -->|"Yes"| node5["Calculate High RHC QIP rate (uses high
QIP rates and wage index)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3011:3014"
    node4 -->|"No"| node7["Calculate Low RHC QIP rate (uses low QIP
rates and wage index)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:3017:3020"
    node5 --> nodeExit
    node7 --> nodeExit
    node6 --> nodeExit
    node8 --> nodeExit
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the CHC payment rate for a hospice claim by evaluating claim characteristics and applying the appropriate rate calculation logic. It ensures that payments are calculated according to business rules for unit thresholds, QIP status, and prior service days.

| Rule ID | Category    | Rule Name                   | Description                                                                                                                                                                                                                                                                                  | Implementation Details                     |
| ------- | ----------- | --------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------ |
| BR-001  | Calculation | QIP low unit rate selection | For claims with fewer than 32 units billed and QIP indicator set, the payment rate is determined by whether prior service days are less than 60. If so, the high QIP rate is used; otherwise, the low QIP rate is used. The wage index is applied to the LS rate, and the NLS rate is added. | \- High QIP rate: LS = 129.84, NLS = 59.13 |

- Low QIP rate: LS = 101.97, NLS = 46.44
- Wage index is applied to LS rate, then NLS rate is added
- Threshold for prior service days is 60
- Output is a numeric payment amount, rounded as specified in the code           | | BR-002  | Calculation     | Standard low unit rate selection             | For claims with fewer than 32 units billed and QIP indicator not set, the payment rate is determined by whether prior service days are less than 60. If so, the high standard rate is used; otherwise, the low standard rate is used. The wage index is applied to the LS rate, and the NLS rate is added. | - High standard rate: LS = 132.46, NLS = 60.32
- Low standard rate: LS = 104.03, NLS = 47.38
- Wage index is applied to LS rate, then NLS rate is added
- Threshold for prior service days is 60
- Output is a numeric payment amount, rounded as specified in the code | | BR-003  | Calculation     | High unit proration                          | For claims with 32 or more units billed, the payment is prorated using a formula: the CHC rate (QIP or standard, depending on QIP indicator) is divided by 24 and multiplied by (units billed divided by 4). The wage index is applied to the LS rate, and the NLS rate is added before proration.         | - For QIP: LS = 657.61, NLS = 299.47
- For standard: LS = 670.90, NLS = 305.52
- Formula: Payment = (((LS rate \* wage index) + NLS rate) / 24) \* (units billed / 4)
- Output is a numeric payment amount, rounded as specified in the code                              | | BR-004  | Calculation     | Prior service days calculation for low units | For claims with fewer than 32 units billed, the date calculation fields are reset, the date of service is copied, and prior service days are calculated before rate selection. This ensures the correct rate is chosen based on service history.                                                           | - The date calculation fields are reset
- The date of service is used for prior service days calculation
- Prior service days are used to select the correct rate for payment calculation
- Output is a numeric payment amount, rounded as specified in the code        | | BR-005  | Decision Making | No units billed exit                         | If no units are billed, the CHC payment calculation is not performed and the process exits for this claim line.                                                                                                                                                                                            | No payment is calculated or output if units billed is zero or less. The process exits for this claim line without further calculation.                                                                                                                                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2991" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2018-V180-CHC-0652`, the code exits if there are no units. For unit counts under 32, it sets up the date fields and calculates prior service days, which are used to pick the right rate for the payment calculation.

```cobol
251200 2018-V180-CHC-0652.
251300
251900     IF BILL-UNITS2 NOT > 0
252000        GO TO 2018-V180-CHC-0652-EXIT
252100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2998" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

When units are under 32, the code resets the date calculation fields, copies the date of service, and calls V180-CALC-PRIOR-SVC-DAYS to get the right prior service days value for rate selection.

```cobol
252800     IF BILL-UNITS2 < 32
252900        INITIALIZE DATE-CALCULATION-FIELDS
253000        MOVE BILL-LINE-ITEM-DOS2 TO DATE-2-DOS
253100        PERFORM V180-CALC-PRIOR-SVC-DAYS
253200           THRU V180-CALC-PRIOR-SVC-DAYS-EXIT
253300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3006" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2018-V180-CHC-0652, the code checks the QIP indicator and uses either the Q or standard rates for the payment calculation, depending on the flag.

```cobol
253900     IF BILL-QIP-IND = '1'
254000
254400        IF BILL-UNITS2 < 32
254500
254900           IF PRIOR-SVC-DAYS < 60
255000              COMPUTE WRK-PAY-RATE2 ROUNDED =
255100                      ((2018-V180-HIGH-RHC-LS-RATE-Q *
255200                        BILL-BENE-WAGE-INDEX) +
255300                        2018-V180-HIGH-RHC-NLS-RATE-Q)
255400
255800           ELSE
255900              COMPUTE WRK-PAY-RATE2 ROUNDED =
256000                      ((2018-V180-LOW-RHC-LS-RATE-Q *
256100                        BILL-BENE-WAGE-INDEX) +
256200                        2018-V180-LOW-RHC-NLS-RATE-Q)
256300           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3024" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For unit counts 32 or higher, the code uses a proration formula: it divides the rate by 24 and multiplies by (units/4) to get the payment. This handles high-unit scenarios in one shot.

```cobol
257100        ELSE
257200           COMPUTE WRK-PAY-RATE2 ROUNDED =
257300                   (((2018-V180-CHC-LS-RATE-Q *
257400                      BILL-BENE-WAGE-INDEX) +
257500                      2018-V180-CHC-NLS-RATE-Q) / 24) *
257600                      (BILL-UNITS2 / 4)
257700        END-IF
257800
257900        GO TO 2018-V180-CHC-0652-EXIT
258000
258100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3037" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the QIP indicator isn't set, the code runs the same rate selection logic as before, but with standard rates. The structure is identical, just using a different set of variables.

```cobol
258700     IF BILL-QIP-IND NOT = '1'
258800
259200        IF BILL-UNITS2 < 32
259300
259700           IF PRIOR-SVC-DAYS < 60
259800              COMPUTE WRK-PAY-RATE2 ROUNDED =
259900                      ((2018-V180-HIGH-RHC-LS-RATE *
260000                        BILL-BENE-WAGE-INDEX) +
260100                        2018-V180-HIGH-RHC-NLS-RATE)
260200
260600           ELSE
260700              COMPUTE WRK-PAY-RATE2 ROUNDED =
260800                      ((2018-V180-LOW-RHC-LS-RATE *
260900                        BILL-BENE-WAGE-INDEX) +
261000                        2018-V180-LOW-RHC-NLS-RATE)
261100           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3054" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The function ends by setting WRK-PAY-RATE2 using a bunch of nested checks: QIP indicator, unit count, and prior service days. It picks the right rate and formula for each case, so the payment matches the billing rules.

```cobol
261800        ELSE
261900             COMPUTE WRK-PAY-RATE2 ROUNDED =
262000                     (((2018-V180-CHC-LS-RATE *
262100                        BILL-BENE-WAGE-INDEX) +
262200                        2018-V180-CHC-NLS-RATE) / 24) *
262300                        (BILL-UNITS2 / 4)
262400        END-IF
262500     END-IF.
```

---

</SwmSnippet>

### Branching to IRC Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2656:2656"
    node1 --> node2{"Is billing code '0655'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2656:2656"
    node2 -->|"Yes"| node3{"Is quality indicator '1'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:3071:3071"
    node3 -->|"Yes"| node4["Calculate IRC payment (quality-adjusted
rates, wage index, units)"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:3072:3074"
    node3 -->|"No"| node5["Calculate IRC payment (standard rates,
wage index, units)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:3077:3079"
    node2 -->|"No"| node6
    node6["Continue"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2661:2661"
    node6 --> node7{"Is billing code '0656'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2661:2661"
    node7 -->|"Yes"| node8{"Is quality indicator '1'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:3090:3090"
    node8 -->|"Yes"| node9["Calculate GIC payment (quality-adjusted
rates, wage index, units)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:3091:3093"
    node8 -->|"No"| node10["Calculate GIC payment (standard rates,
wage index, units)"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:3096:3098"
    node7 -->|"No"| node11["Continue"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2666:2666"
    node4 --> node12["Aggregate payment rates and SIA add-ons
into total"]
    node5 --> node12
    node9 --> node12
    node10 --> node12
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2666:2671"
    node12 --> node13["Store payment amounts in bill record"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:2674:2677"
    node13 --> node14["Reset working payment rates"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:2680:2683"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and calculates payment amounts for hospice billing based on the presence of IRC and GIC revenue codes and the quality indicator. It ensures that the correct payment rates are applied and that all payment components are aggregated and stored in the bill record.

| Rule ID | Category       | Rule Name                            | Description                                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                                                  |
| ------- | -------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | IRC payment calculation              | When the billing revenue code is '0655', the system calculates the IRC payment using either quality-adjusted or standard rates, depending on the quality indicator value. | Revenue code '0655' triggers IRC payment logic. Quality indicator '1' selects quality-adjusted rates; otherwise, standard rates are used. Payment is calculated as ((labor share rate \* provider wage index) + non-labor share rate) \* units. All rates and units are numeric values. |
| BR-002  | Calculation    | GIC payment calculation              | When the billing revenue code is '0656', the system calculates the GIC payment using either quality-adjusted or standard rates, depending on the quality indicator value. | Revenue code '0656' triggers GIC payment logic. Quality indicator '1' selects quality-adjusted rates; otherwise, standard rates are used. Payment is calculated as ((labor share rate \* provider wage index) + non-labor share rate) \* units. All rates and units are numeric values. |
| BR-003  | Calculation    | Total payment aggregation            | After calculating individual payment rates and SIA add-ons, the system aggregates all payment components into the total payment amount for the bill.                      | Total payment is the sum of all working payment rates (numeric values) and the SIA add-on total. The total is stored as a numeric value in the bill record.                                                                                                                             |
| BR-004  | Writing Output | Store payment amounts in bill record | The calculated payment amounts for each service type are stored in the corresponding fields of the bill record.                                                           | Each payment amount is stored as a numeric value in its respective field in the bill record. Field sizes and formats are defined in the bill record structure.                                                                                                                          |
| BR-005  | Technical Step | Reset working payment rates          | After storing payment amounts, the working payment rate values are reset to zero to prepare for the next calculation cycle.                                               | All working payment rate values are set to zero (numeric value) after use.                                                                                                                                                                                                              |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2656" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2018-V180-PROCESS-DATA, the code checks if IRC billing (revenue code 0655) is present. If so, it calls the IRC calculation routine to add the payment for that service type.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2018-V180-IRC-0655
204100           THRU 2018-V180-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3069" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`2018-V180-IRC-0655` checks the QIP indicator and picks the right set of rates. It adjusts the labor share by the provider wage index, adds the non-labor share, and multiplies by the units to get the payment.

```cobol
263600 2018-V180-IRC-0655.
263700
264100     IF BILL-QIP-IND = '1'
264200        COMPUTE WRK-PAY-RATE3 ROUNDED =
264300               ((2018-V180-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
264400                 + 2018-V180-IRC-NLS-RATE-Q) *  BILL-UNITS3
264500
264900     ELSE
265000        COMPUTE WRK-PAY-RATE3 ROUNDED =
265100               ((2018-V180-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
265200                 + 2018-V180-IRC-NLS-RATE) *  BILL-UNITS3
265300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2661" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2018-V180-PROCESS-DATA, the code checks for the GIC revenue code and calls the GIC calculation routine if present. This lets the bill include payments for general inpatient care when needed.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2018-V180-GIC-0656
204600           THRU 2018-V180-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="3088" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`2018-V180-GIC-0656` calculates the GIC payment. It uses Q or standard rates depending on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE4.

```cobol
266400 2018-V180-GIC-0656.
266500
266900     IF BILL-QIP-IND = '1'
267000        COMPUTE WRK-PAY-RATE4 ROUNDED =
267100               ((2018-V180-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
267200                 + 2018-V180-GIC-NLS-RATE-Q) *  BILL-UNITS4
267300
267700     ELSE
267800        COMPUTE WRK-PAY-RATE4 ROUNDED =
267900               ((2018-V180-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
268000                 + 2018-V180-GIC-NLS-RATE) *  BILL-UNITS4
268100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2666" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the calculations, the code sums up WRK-PAY-RATE1 to WRK-PAY-RATE4 and the SIA add-on for the total payment. Then it moves each working rate to its billing field and clears the working rates for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205800
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2017 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing date after 2016-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:213:213"
    node1 -->|"Yes"| node2["Process billing data
(2017-V170-PROCESS-DATA)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:214:215"
    node2 --> node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:216:216"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to process billing data using the 2017 billing logic based on the billing date.

| Rule ID | Category        | Rule Name                                | Description                                                                                                   | Implementation Details                                                                                                                                |
| ------- | --------------- | ---------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2017 Billing Logic Branch                | If the billing date is after September 30, 2016, the 2017 billing logic is invoked for processing.            | The constant date used for comparison is 20160930, representing September 30, 2016. No other constants or output formats are referenced in this rule. |
| BR-002  | Decision Making | No 2017 Billing Logic for Pre-2017 Dates | If the billing date is not after September 30, 2016, processing ends without invoking the 2017 billing logic. | The constant date used for comparison is 20160930, representing September 30, 2016. No other constants or output formats are referenced in this rule. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="213" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after 20160930. If so, it calls the 2017 billing logic to handle that year's rules and exits.

```cobol
038700     IF BILL-FROM-DATE > 20160930
038800        PERFORM 2017-V170-PROCESS-DATA
038900           THRU 2017-V170-PROCESS-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## Entering 2017 Billing Routine

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any bill units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2130:2136"
    node1 -->|"Yes"| nodeA["Reject claim due to excessive units"]
    click nodeA openCode "hospr210/HOSPR210-stripped.cbl:2134:2135"
    node1 -->|"No"| node2{"Is service code 0651?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2139:2141"
    node2 -->|"Yes"| node3["2017 RHC 0651 Revenue Code Processing"]
    
    node2 -->|"No"| node4{"Is service code 0652?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2144:2146"
    node4 -->|"Yes"| node5["Calculating CHC Payment"]
    
    node4 -->|"No"| node6{"Is service code 0655?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2149:2151"
    node6 -->|"Yes"| node7{"QIP indicator = '1'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2564:2573"
    node7 -->|"Yes"| node8["Calculate IRC payment with QIP logic"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2565:2567"
    node7 -->|"No"| node9["Calculate IRC payment standard logic"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2570:2572"
    node6 -->|"No"| nodeB{"Is service code 0656?"}
    click nodeB openCode "hospr210/HOSPR210-stripped.cbl:2154:2156"
    nodeB -->|"Yes"| nodeC{"QIP indicator = '1'?"}
    click nodeC openCode "hospr210/HOSPR210-stripped.cbl:2583:2592"
    nodeC -->|"Yes"| nodeD["Calculate GIC payment with QIP logic"]
    click nodeD openCode "hospr210/HOSPR210-stripped.cbl:2584:2586"
    nodeC -->|"No"| nodeE["Calculate GIC payment standard logic"]
    click nodeE openCode "hospr210/HOSPR210-stripped.cbl:2589:2591"
    nodeB -->|"No"| nodeF["Sum and assign payment amounts to bill"]
    click nodeF openCode "hospr210/HOSPR210-stripped.cbl:2159:2176"
    node3 --> nodeF
    node5 --> nodeF
    node8 --> nodeF
    node9 --> nodeF
    nodeD --> nodeF
    nodeE --> nodeF

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "2017 RHC 0651 Revenue Code Processing"
node3:::HeadingStyle
click node5 goToHeading "Calculating CHC Payment"
node5:::HeadingStyle
```

This section governs the processing of 2017 billing claims, determining claim eligibility, routing claims for specialized payment logic, and aggregating payment amounts based on business rules for service codes and quality indicators.

| Rule ID | Category        | Rule Name                  | Description                                                                                                        | Implementation Details                                                                                                                                                |
| ------- | --------------- | -------------------------- | ------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Excessive units rejection  | Reject any claim where the units in any billing slot exceed 1000.                                                  | The threshold for rejection is 1000 units. If triggered, the claim is rejected and a return code of '10' is set. No further processing occurs for the claim.          |
| BR-002  | Calculation     | Aggregate payment amounts  | Sum all calculated payment amounts and assign the total to the bill after processing the service code logic.       | The sum includes all payment amounts calculated during service code processing. The total is assigned to the bill as the final payment amount.                        |
| BR-003  | Decision Making | RHC 0651 routing           | Route claims with service code '0651' for RHC payment processing using 2017 logic.                                 | Service code must match '0651'. The claim is processed using the RHC logic for 2017, which may involve additional calculations and evaluations specific to this code. |
| BR-004  | Decision Making | CHC 0652 routing           | Route claims with service code '0652' for CHC payment calculation using 2017 logic.                                | Service code must match '0652'. The claim is processed using the CHC logic for 2017.                                                                                  |
| BR-005  | Decision Making | IRC 0655 QIP logic routing | Route claims with service code '0655' for IRC payment calculation, applying QIP logic if the QIP indicator is '1'. | If QIP indicator is '1', QIP-specific payment logic is applied; otherwise, standard IRC payment logic is used.                                                        |
| BR-006  | Decision Making | GIC 0656 QIP logic routing | Route claims with service code '0656' for GIC payment calculation, applying QIP logic if the QIP indicator is '1'. | If QIP indicator is '1', QIP-specific payment logic is applied; otherwise, standard GIC payment logic is used.                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2127" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2017-V170-PROCESS-DATA`, the code blocks any record with more than 1000 units in any billing slot by setting a return code and exiting. This prevents processing obviously bad or outlier data.

```cobol
201100 2017-V170-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201800        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2017-V170-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2139" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code checks the revenue codes and calls the matching routine for each one. For example, if BILL-REV1 is '0651', it runs the RHC logic for that code.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2017-V170-RHC-0651
203100           THRU 2017-V170-RHC-0651-EXIT.
```

---

</SwmSnippet>

### 2017 RHC 0651 Revenue Code Processing

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start rate calculation for billing item"] --> node2{"Are billed units greater than zero?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2183:2186"
    node2 -->|"Units > 0"| node3{"Is line item date of service after or
equal to admission date?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2186:2188"
    node2 -->|"Units not > 0"| node8["Do not process item"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2187:2188"
    node3 -->|"Date valid"| node4["Calculate prior service days"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2191:2193"
    node3 -->|"Date before admission"| node8
    node4 --> node5["Evaluate relevant days for rate"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2197:2199"
    node5 --> node6["Calculate end-of-life add-on"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2201:2202"
    node6 --> node7["Sum up final rate"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2204:2205"
    node7 --> node9["Finish - Rate calculated for item"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2207:2208"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the eligibility and processing of hospice billing line items for revenue code 0651. It ensures only valid, billable items are processed and calculates the appropriate rate for each eligible item.

| Rule ID | Category        | Rule Name                                 | Description                                                                                                                                                  | Implementation Details                                                                                                                                                                                                                                                                                                                           |
| ------- | --------------- | ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Skip zero or negative units               | A billing item is not processed if the number of billed units is zero or negative.                                                                           | No specific constants are used. The check is for any value less than or equal to zero. The output is that the item is skipped from further processing.                                                                                                                                                                                           |
| BR-002  | Data validation | Skip service date before admission        | A billing item is not processed if the line item date of service is before the admission date.                                                               | No specific constants are used. The check compares two date fields. The output is that the item is skipped from further processing.                                                                                                                                                                                                              |
| BR-003  | Calculation     | Rate calculation sequence for valid items | For each valid billing item, the system calculates prior service days, evaluates relevant RHC days, applies end-of-life add-ons, and sums up the final rate. | The calculations are performed in a specific sequence: prior service days, RHC days evaluation, end-of-life add-on calculation, and final rate summation. The output is a calculated rate for the billing item. The detailed formats and constants for each calculation are defined in the respective calculation routines, not in this section. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2183" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2017-V170-RHC-0651`, the code skips any record with zero units or a service date before admission. Only valid, billable records get processed.

```cobol
208500 2017-V170-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2017-V170-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2191" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units check, the code immediately skips any record where the service date is before admission. This double filter ensures only legit records move forward.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2017-V170-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2197" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the checks, the code copies the service date for calculation, then chains through prior service days, RHC days evaluation, EOL SIA calculation, and finally sums up the rates for this billing line.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V170-CALC-PRIOR-SVC-DAYS
211200        THRU V170-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V170-EVAL-RHC-DAYS
211500        THRU V170-EVAL-RHC-DAYS-EXIT.
211600
211700     PERFORM V170-CALC-RHC-EOL-SIA
211800        THRU V170-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V170-SUM-RHC-0651-RATE
212100        THRU V170-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Days Between Admission and Service

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Obtain patient's admission and service
dates"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2599:2601"
    node1 --> node2["Calculate days between admission and
service"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2604:2612"
    node2 --> node3{"Are there add-on days?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2615:2615"
    node3 -->|"Yes"| node4["Set prior benefit days to add-on days"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2616:2616"
    node3 -->|"No"| node5["Set prior benefit days to zero"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2618:2618"
    node4 --> node6["Sum days between admission and service
with prior benefit days"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2622:2623"
    node5 --> node6
    node6["Total prior service days determined"]

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the total prior service days for a patient, which is a key input for subsequent rate calculations. It ensures that both the elapsed days and any additional benefit days are included in the total.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                           | Implementation Details                                                                                                                                             |
| ------- | --------------- | ------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation     | Admission date integer conversion    | Convert the patient's admission date from YYYYMMDD format to an integer representing days since a base date, enabling date arithmetic.                | The admission date is a string in YYYYMMDD format. The output is an integer representing the number of days since a base date, suitable for arithmetic operations. |
| BR-002  | Calculation     | Service date integer conversion      | Convert the patient's service date from YYYYMMDD format to an integer representing days since a base date, enabling date arithmetic.                  | The service date is a string in YYYYMMDD format. The output is an integer representing the number of days since a base date, suitable for arithmetic operations.   |
| BR-003  | Calculation     | Days between admission and service   | Calculate the number of days between the admission date and the service date by subtracting the admission date integer from the service date integer. | The result is a signed integer representing the number of days between the two dates.                                                                              |
| BR-004  | Calculation     | Total prior service days calculation | Sum the days between admission and service with any prior benefit days to determine the total prior service days.                                     | The total prior service days is a numeric value equal to the sum of days between admission and service and prior benefit days.                                     |
| BR-005  | Decision Making | Add-on days as prior benefit days    | If the patient has any add-on day units greater than zero, use that value as the prior benefit days; otherwise, set prior benefit days to zero.       | Add-on day units are numeric values. If greater than zero, they are used as prior benefit days; otherwise, prior benefit days is set to zero.                      |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2599" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V170-CALC-PRIOR-SVC-DAYS`, the code converts the admission and service dates to integer format using FUNCTION INTEGER-OF-DATE, then subtracts them to get the number of days between. This sets up the base value for all later rate logic that depends on service duration.

```cobol
268900 V170-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2615" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After getting the days between dates, the code checks if there are any prior add-on units and uses that as prior benefit days; otherwise, it sets it to zero. Then it sums days-between-dates and prior benefit days to get the final prior service days value.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Units and Applying Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node2{"Are prior service days >= 60?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2218:2223"
    node2 -->|"Yes"| node3["Move all billed units to low-rate bucket"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2219:2220"
    node3 --> node4["Apply low rate payment"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2220:2221"
    node4 --> node8["Exit"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2222:2223"
    node2 -->|"No"| node5["Calculate high-rate days left"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2227:2228"
    node5 --> node6{"Are all billed units within high-rate
days left?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2230:2238"
    node6 -->|"Yes"| node7["Move all billed units to high-rate
bucket"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2231:2232"
    node7 --> node9["Apply high rate payment"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2232:2233"
    node9 --> node8
    node6 -->|"No"| node10["Split units: high-rate days left to
high-rate bucket, remaining units to
low-rate bucket"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2239:2244"
    node10 --> node11["Apply high rate payment"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2240:2241"
    node11 --> node12["Apply low rate payment"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2245:2246"
    node12 --> node8

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how RHC units are split between high-rate and low-rate buckets based on prior service days, and calculates payment amounts using the appropriate rates and wage index.

| Rule ID | Category        | Rule Name                                  | Description                                                                                                                                                                                                                                                               | Implementation Details                                                                                                                                                                                                                                                                        |
| ------- | --------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | QIP rate selection and payment calculation | For both high-rate and low-rate payment calculations, if the QIP flag is set to '1', QIP rates are used; otherwise, standard rates are used. The payment is calculated by multiplying the selected rate by the wage index and units, and adding the non-labor share rate. | QIP flag value is '1'. Rate constants used are 2017-V170-HIGH-RHC-LS-RATE-Q, 2017-V170-HIGH-RHC-NLS-RATE-Q, 2017-V170-LOW-RHC-LS-RATE-Q, 2017-V170-LOW-RHC-NLS-RATE-Q for QIP; otherwise, standard rates. Wage index is a decimal number. Payment amount is a number with two decimal places. |
| BR-002  | Decision Making | Low-rate assignment for 60+ prior days     | If prior service days are 60 or more, all billed units are assigned to the low-rate bucket and payment is calculated using the low-rate formula.                                                                                                                          | The threshold is 60 days. Payment is calculated using either QIP or standard low-rate constants, multiplied by the wage index and units. Payment amount is a number with two decimal places.                                                                                                  |
| BR-003  | Decision Making | High-rate assignment when units fit        | If prior service days are less than 60 and all billed units fit within the remaining high-rate days, all units are assigned to the high-rate bucket and payment is calculated using the high-rate formula.                                                                | High-rate days left is calculated as 60 minus prior service days. Payment is calculated using either QIP or standard high-rate constants, multiplied by the wage index and units. Payment amount is a number with two decimal places.                                                         |
| BR-004  | Decision Making | Split units between high-rate and low-rate | If prior service days are less than 60 and billed units exceed the remaining high-rate days, units are split: high-rate days left are assigned to the high-rate bucket and the rest to the low-rate bucket. Payments are calculated separately for each bucket.           | High-rate days left is calculated as 60 minus prior service days. Payment for each bucket uses the respective rate constants (QIP or standard), wage index, and units. Payment amounts are numbers with two decimal places.                                                                   |
| BR-005  | Writing Output  | Processed day indicator                    | After payment calculation for either high-rate or low-rate bucket, an indicator is set to mark that a high-rate or low-rate day was processed.                                                                                                                            | Indicator fields are single-character ('Y').                                                                                                                                                                                                                                                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2216" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V170-EVAL-RHC-DAYS`, the code checks if prior service days are 60 or more. If so, all units are assigned to the low-rate bucket and the low-rate calculation is performed. This is where we call V170-APPLY-LOW-RHC-RATE to actually compute the payment for those units.

```cobol
213000 V170-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V170-APPLY-LOW-RHC-RATE
213900           THRU V170-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V170-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2257" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`V170-APPLY-LOW-RHC-RATE` checks if the QIP flag is set and picks either the Q or standard rates, then multiplies by the wage index and units to get the payment. It also flags that a low-rate day was processed.

```cobol
218700 V170-APPLY-LOW-RHC-RATE.
218800
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2017-V170-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2017-V170-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2017-V170-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2017-V170-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2226" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in V170-EVAL-RHC-DAYS, if prior service days are under 60, the code figures out how many units get the high rate. If all units fit, it applies the high rate and exits. If not, it splits the units, applies the high rate to the first chunk, then the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V170-APPLY-HIGH-RHC-RATE
215700              THRU V170-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V170-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V170-APPLY-HIGH-RHC-RATE
216800              THRU V170-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V170-APPLY-LOW-RHC-RATE
217300              THRU V170-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2278" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`V170-APPLY-HIGH-RHC-RATE` checks the QIP flag and picks the right set of rates, multiplies by the wage index and units, and sets the high-day indicator. This marks that a high-rate day was processed.

```cobol
221700 V170-APPLY-HIGH-RHC-RATE.
221800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2017-V170-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2017-V170-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2017-V170-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2017-V170-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Checking and Setting Up EOL SIA Eligibility

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Any end-of-life add-on units for any
day?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2301:2313"
    node1 -->|"Yes"| node2["Mark units present (SIA-UNITS-IND = 'Y')"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2309:2309"
    node2 --> node3{"QIP indicator is '1'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2318:2327"
    node1 -->|"No"| node8["Mark no units (SIA-UNITS-IND = 'N'),
skip payment calculation"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2312:2313"
    node3 -->|"Yes"| node4["Calculate payment rate with QIP
adjustment"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2319:2321"
    node3 -->|"No"| node5["Calculate payment rate without QIP
adjustment"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2324:2326"
    node4 --> node6
    node5 --> node6
    
    subgraph loop1["For each day 1 to 7: if units > 0"]
        node6 --> node7{"Units for day >= 16?"}
        click node7 openCode "hospr210/HOSPR210-stripped.cbl:2334:2338"
        node7 -->|"Yes"| node8a["Set hours to 4"]
        click node8a openCode "hospr210/HOSPR210-stripped.cbl:2335:2336"
        node7 -->|"No"| node9a["Calculate hours as units/4"]
        click node9a openCode "hospr210/HOSPR210-stripped.cbl:2337:2338"
        node8a --> node10a["Compute payment for day"]
        click node10a openCode "hospr210/HOSPR210-stripped.cbl:2340:2341"
        node9a --> node10a
        node10a --> node6
    end
    node6 --> node11["Sum daily payments for total payment"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2430:2437"
    node8 --> node11
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a patient is eligible for the SIA payment based on EOL add-on units, calculates the appropriate payment rate (with or without QIP adjustment), computes daily payments based on units and hours, and sums these for a total weekly payment.

| Rule ID | Category        | Rule Name                           | Description                                                                                                                                             | Implementation Details                                                                                                                                                                                      |
| ------- | --------------- | ----------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | QIP-adjusted SIA rate               | If the QIP indicator is set to '1', the SIA payment rate is calculated using QIP-adjusted rates and the wage index; otherwise, standard rates are used. | QIP-adjusted rates: 649.81 (LS) and 295.92 (NLS). Standard rates: 662.80 (LS) and 301.83 (NLS). The payment rate is calculated as ((LS rate \* wage index) + NLS rate) / 24, rounded to two decimal places. |
| BR-002  | Calculation     | Daily EOL units to hours conversion | For each day with EOL add-on units, the number of units is converted to hours by dividing by 4, with a maximum of 4 hours per day.                      | If units for a day are 16 or more, hours are set to 4. Otherwise, hours are calculated as units divided by 4, rounded to two decimal places. Maximum hours per day is 4.                                    |
| BR-003  | Calculation     | Daily SIA payment calculation       | For each day with EOL add-on units, the daily SIA payment is calculated by multiplying the computed hours by the SIA payment rate.                      | Daily payment is the product of hours (maximum 4 per day) and the SIA payment rate, rounded to two decimal places. Each day's payment is calculated and stored separately.                                  |
| BR-004  | Calculation     | Weekly SIA payment total            | The total SIA payment for the week is the sum of the daily SIA payments for all seven days.                                                             | The total payment is the sum of the seven daily payments, each rounded to two decimal places. The total is also rounded to two decimal places.                                                              |
| BR-005  | Decision Making | SIA eligibility by EOL units        | If any EOL add-on units are present for any day in the week, the case is marked as eligible for SIA payment calculation.                                | Eligibility is determined by the presence of any nonzero EOL add-on units for days 1 through 7. No specific format constraints are imposed beyond numeric comparison.                                       |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2299" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V170-CALC-RHC-EOL-SIA`, the code checks all seven EOL add-on unit fields. If any are nonzero, SIA-UNITS-IND is set to 'Y' so the SIA logic runs. If all are zero, SIA-UNITS-IND is set to 'N' and the function exits—no SIA payment is needed.

```cobol
224700 V170-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V170-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2318" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After confirming EOL units are present, the code calculates SIA-PYMT-RATE. It uses QIP rates if the indicator is set, otherwise standard rates, and divides by 24 to get an hourly rate.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2017-V170-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2017-V170-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2017-V170-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2017-V170-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2331" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day, if there are EOL add-on units, the code converts units to hours (divide by 4, max 4 hours), then multiplies by the SIA rate to get the day's payment. This repeats for all seven days.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2340" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After figuring out the hours for day 1, the code multiplies by the SIA rate to get the payment for that day. Same pattern repeats for the other days.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2346" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code repeats the same logic for day 2: convert units to hours, cap at 4, multiply by rate, and store the result. This ensures each day's SIA payment is handled individually.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 = BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2360" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 3 gets the same treatment: units are converted to hours, capped, and multiplied by the SIA rate for that day's payment.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
233900         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2374" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code handles the EOL add-on payment calculation for day 4. If there are any units, it computes the hours (capped at 4), multiplies by the SIA rate, and stores the result. This is the same pattern as the previous days and leads into the calculation for day 5.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 = BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2388" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code repeats the EOL add-on calculation for day 5. It checks for units, computes hours (capped at 4), multiplies by the SIA rate, and stores the payment. This mirrors the logic for the other days and keeps the calculation consistent.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2402" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code processes the EOL add-on for day 6. It only runs if there are units, applies the same 16-unit threshold and 4-hour cap, then calculates the daily payment. This continues the per-day calculation sequence.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 = BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2416" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, the code finalizes the per-day EOL add-on calculation for day 7, using the same logic as days 1-6. Each day's units are converted to hours (capped at 4), multiplied by the SIA rate, and stored. This ensures consistent, capped daily payments across the week.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 = BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2430" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds up all seven daily SIA payments to get the total SIA payment for the week.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing RHC Payments and Setting Billing Codes

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Compute total pay rate (sum of high and
low day payments)"] --> node2{"Is service unit indicator 'Y'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2448:2449"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2453:2453"
    node2 -->|"Yes"| node3{"Is high day indicator 'Y'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2455:2455"
    node3 -->|"Yes"| node4["Assign billing rate code '77'"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2456:2456"
    node3 -->|"No"| node5{"Is low day indicator 'Y'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2459:2459"
    node5 -->|"Yes"| node6["Assign billing rate code '74'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2460:2460"
    node2 -->|"No"| node7{"Is high day indicator 'Y'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2468:2468"
    node7 -->|"Yes"| node8["Assign billing rate code '75'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2469:2469"
    node7 -->|"No"| node9{"Is low day indicator 'Y'?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2472:2472"
    node9 -->|"Yes"| node10["Assign billing rate code '73'"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2473:2473"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total RHC payment and determines the billing rate code based on the combination of service unit and day-type indicators.

| Rule ID | Category        | Rule Name                             | Description                                                                                                   | Implementation Details                                                                                    |
| ------- | --------------- | ------------------------------------- | ------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Total pay rate calculation            | The total pay rate is calculated as the sum of the high-rate and low-rate payment amounts.                    | The total pay rate is a numeric value representing the sum of the high-rate and low-rate payment amounts. |
| BR-002  | Decision Making | Billing code for SIA and high day     | If the service unit indicator is 'Y' and the high day indicator is 'Y', the billing rate code is set to '77'. | The billing rate code is set to the string '77'.                                                          |
| BR-003  | Decision Making | Billing code for SIA and low day      | If the service unit indicator is 'Y' and the low day indicator is 'Y', the billing rate code is set to '74'.  | The billing rate code is set to the string '74'.                                                          |
| BR-004  | Decision Making | Billing code for non-SIA and high day | If the service unit indicator is 'N' and the high day indicator is 'Y', the billing rate code is set to '75'. | The billing rate code is set to the string '75'.                                                          |
| BR-005  | Decision Making | Billing code for non-SIA and low day  | If the service unit indicator is 'N' and the low day indicator is 'Y', the billing rate code is set to '73'.  | The billing rate code is set to the string '73'.                                                          |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2445" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V170-SUM-RHC-0651-RATE`, the code adds up the high-rate and low-rate payments, then sets the BILL-RTC code based on which flags are set for SIA and RHC day type.

```cobol
244600 V170-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2466" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code finalizes the BILL-RTC value based on the SIA and RHC flags, so downstream systems know exactly which logic path was taken.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### Branching to CHC Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing code '0652'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2144:2144"
    node1 -->|"Yes"| node2["Perform special processing for '0652'"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2145:2146"
    node1 -->|"No"| node3["End function"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2144:2146"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to invoke special CHC billing logic based on the presence of the '0652' code in the second revenue code field. It acts as a decision point for further processing.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                    | Implementation Details                                                                                              |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | CHC billing code branching           | When the second revenue code is '0652', the program triggers special processing for CHC billing logic.                         | The constant value '0652' is used to identify CHC billing logic. No other codes trigger this logic in this section. |
| BR-002  | Decision Making | No CHC billing logic for other codes | If the second revenue code is not '0652', no special CHC billing logic is performed and the function ends this decision point. | Any value other than '0652' in the second revenue code field results in no action in this section.                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2144" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2017-V170-PROCESS-DATA, the code checks if the second revenue code is '0652'. If so, it calls the CHC calculation routine to handle that service's payment logic.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2017-V170-CHC-0652
203600           THRU 2017-V170-CHC-0652-EXIT.
```

---

</SwmSnippet>

### Calculating CHC Payment

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are there any service units?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2486:2488"
    node1 -->|"No"| nodeExit["Exit (No payment calculated)"]
    click nodeExit openCode "hospr210/HOSPR210-stripped.cbl:2487:2488"
    node1 -->|"Yes"| node2{"Is Quality Indicator present?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2499:2527"
    node2 -->|"Yes"| node3{"Are units less than 32?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2491:2496"
    node3 -->|"Yes"| nodeInit["Initialize date fields and calculate
prior service days"]
    click nodeInit openCode "hospr210/HOSPR210-stripped.cbl:2492:2495"
    nodeInit --> node4{"Are prior service days less than 60?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2503:2514"
    node4 -->|"Yes"| node5["Calculate payment using High Routine
Home Care Rate (with Quality Indicator)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2504:2507"
    node4 -->|"No"| node6["Calculate payment using Low Routine
Home Care Rate (with Quality Indicator)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2510:2513"
    node3 -->|"No"| node7["Calculate payment using Continuous Home
Care Rate (with Quality Indicator,
prorated by units)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2518:2522"
    node2 -->|"No"| node8{"Are units less than 32?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2532:2545"
    node8 -->|"Yes"| nodeInit2["Initialize date fields and calculate
prior service days"]
    click nodeInit2 openCode "hospr210/HOSPR210-stripped.cbl:2492:2495"
    nodeInit2 --> node9{"Are prior service days less than 60?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2534:2539"
    node9 -->|"Yes"| node10["Calculate payment using High Routine
Home Care Rate"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2535:2538"
    node9 -->|"No"| node11["Calculate payment using Low Routine
Home Care Rate"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2541:2544"
    node8 -->|"No"| node12["Calculate payment using Continuous Home
Care Rate (prorated by units)"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2548:2552"
    node5 --> nodeExit
    node6 --> nodeExit
    node7 --> nodeExit
    node10 --> nodeExit
    node11 --> nodeExit
    node12 --> nodeExit
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment amount for a CHC billing line by applying business rules based on service units, Quality Indicator status, and prior service days. It ensures the correct rate and proration are used for each scenario.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                                                           | Implementation Details                                                                                                                                                          |
| ------- | --------------- | -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | High RHC QIP rate selection      | If the Quality Indicator is present and the number of service units is less than 32, and prior service days are less than 60, the payment is calculated using the High Routine Home Care Rate with Quality Indicator. | High Routine Home Care Rate with Quality Indicator: (128.36 \* wage index) + 58.46. The wage index is a decimal number. The result is rounded.                                  |
| BR-002  | Calculation     | Low RHC QIP rate selection       | If the Quality Indicator is present, service units are less than 32, and prior service days are 60 or more, the payment is calculated using the Low Routine Home Care Rate with Quality Indicator.                    | Low Routine Home Care Rate with Quality Indicator: (100.93 \* wage index) + 45.96. The wage index is a decimal number. The result is rounded.                                   |
| BR-003  | Calculation     | CHC QIP proration                | If the Quality Indicator is present and the number of service units is 32 or more, the payment is calculated using the Continuous Home Care Rate with Quality Indicator, prorated by units.                           | Continuous Home Care Rate with Quality Indicator: ((649.81 \* wage index) + 295.92) / 24, multiplied by (units / 4). The wage index is a decimal number. The result is rounded. |
| BR-004  | Calculation     | High RHC standard rate selection | If the Quality Indicator is not present and the number of service units is less than 32, and prior service days are less than 60, the payment is calculated using the High Routine Home Care Rate.                    | High Routine Home Care Rate: (130.93 \* wage index) + 59.62. The wage index is a decimal number. The result is rounded.                                                         |
| BR-005  | Calculation     | Low RHC standard rate selection  | If the Quality Indicator is not present, service units are less than 32, and prior service days are 60 or more, the payment is calculated using the Low Routine Home Care Rate.                                       | Low Routine Home Care Rate: (102.94 \* wage index) + 46.88. The wage index is a decimal number. The result is rounded.                                                          |
| BR-006  | Calculation     | CHC standard proration           | If the Quality Indicator is not present and the number of service units is 32 or more, the payment is calculated using the Continuous Home Care Rate, prorated by units.                                              | Continuous Home Care Rate: ((662.80 \* wage index) + 301.83) / 24, multiplied by (units / 4). The wage index is a decimal number. The result is rounded.                        |
| BR-007  | Decision Making | No units, no payment             | If there are no service units for the billing line, no payment is calculated and the process exits.                                                                                                                   | No payment is calculated if the service unit count is zero or negative.                                                                                                         |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2484" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2017-V170-CHC-0652`, the code exits if there are no units. For unit counts under 32, it sets up the date fields and calculates prior service days, which are used to pick the right rate for the payment calculation.

```cobol
251200 2017-V170-CHC-0652.
251300
251900     IF BILL-UNITS2 NOT > 0
252000        GO TO 2017-V170-CHC-0652-EXIT
252100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2491" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

When units are under 32, the code resets the date calculation fields, copies the date of service, and calls V170-CALC-PRIOR-SVC-DAYS to get the right prior service days value for rate selection.

```cobol
252800     IF BILL-UNITS2 < 32
252900        INITIALIZE DATE-CALCULATION-FIELDS
253000        MOVE BILL-LINE-ITEM-DOS2 TO DATE-2-DOS
253100        PERFORM V170-CALC-PRIOR-SVC-DAYS
253200           THRU V170-CALC-PRIOR-SVC-DAYS-EXIT
253300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2499" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2017-V170-CHC-0652, the code checks the QIP indicator and uses either the Q or standard rates for the payment calculation, depending on the flag.

```cobol
253900     IF BILL-QIP-IND = '1'
254000
254400        IF BILL-UNITS2 < 32
254500
254900           IF PRIOR-SVC-DAYS < 60
255000              COMPUTE WRK-PAY-RATE2 ROUNDED =
255100                      ((2017-V170-HIGH-RHC-LS-RATE-Q *
255200                        BILL-BENE-WAGE-INDEX) +
255300                        2017-V170-HIGH-RHC-NLS-RATE-Q)
255400
255800           ELSE
255900              COMPUTE WRK-PAY-RATE2 ROUNDED =
256000                      ((2017-V170-LOW-RHC-LS-RATE-Q *
256100                        BILL-BENE-WAGE-INDEX) +
256200                        2017-V170-LOW-RHC-NLS-RATE-Q)
256300           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2517" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For unit counts 32 or higher, the code uses a proration formula: it divides the rate by 24 and multiplies by (units/4) to get the payment. This handles high-unit scenarios in one shot.

```cobol
257100        ELSE
257200           COMPUTE WRK-PAY-RATE2 ROUNDED =
257300                   (((2017-V170-CHC-LS-RATE-Q *
257400                      BILL-BENE-WAGE-INDEX) +
257500                      2017-V170-CHC-NLS-RATE-Q) / 24) *
257600                      (BILL-UNITS2 / 4)
257700        END-IF
257800
257900        GO TO 2017-V170-CHC-0652-EXIT
258000
258100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2530" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the QIP indicator isn't set, the code runs the same rate selection logic as before, but with standard rates. The structure is identical, just using a different set of variables.

```cobol
258700     IF BILL-QIP-IND NOT = '1'
258800
259200        IF BILL-UNITS2 < 32
259300
259700           IF PRIOR-SVC-DAYS < 60
259800              COMPUTE WRK-PAY-RATE2 ROUNDED =
259900                      ((2017-V170-HIGH-RHC-LS-RATE *
260000                        BILL-BENE-WAGE-INDEX) +
260100                        2017-V170-HIGH-RHC-NLS-RATE)
260200
260600           ELSE
260700              COMPUTE WRK-PAY-RATE2 ROUNDED =
260800                      ((2017-V170-LOW-RHC-LS-RATE *
260900                        BILL-BENE-WAGE-INDEX) +
261000                        2017-V170-LOW-RHC-NLS-RATE)
261100           END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2547" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The function ends by setting WRK-PAY-RATE2 using a bunch of nested checks: QIP indicator, unit count, and prior service days. It picks the right rate and formula for each case, so the payment matches the billing rules.

```cobol
261800        ELSE
261900             COMPUTE WRK-PAY-RATE2 ROUNDED =
262000                     (((2017-V170-CHC-LS-RATE *
262100                        BILL-BENE-WAGE-INDEX) +
262200                        2017-V170-CHC-NLS-RATE) / 24) *
262300                        (BILL-UNITS2 / 4)
262400        END-IF
262500     END-IF.
```

---

</SwmSnippet>

### Branching to IRC Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2149:2149"
    node1 --> node2{"Service code '0655' present?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2149:2151"
    node2 -->|"Yes"| node3{"Quality incentive indicator = '1'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2564:2573"
    node3 -->|"Yes"| node4["Calculate payment rate for 0655 with
quality adjustment"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2565:2567"
    node3 -->|"No"| node5["Calculate payment rate for 0655 standard"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2570:2572"
    node2 -->|"No"| node6["Continue"]
    node4 --> node7{"Service code '0656' present?"}
    node5 --> node7
    node6 --> node7
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2154:2156"
    node7 -->|"Yes"| node8{"Quality incentive indicator = '1'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2583:2592"
    node8 -->|"Yes"| node9["Calculate payment rate for 0656 with
quality adjustment"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2584:2586"
    node8 -->|"No"| node10["Calculate payment rate for 0656 standard"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2589:2591"
    node7 -->|"No"| node11["Aggregate all payment components"]
    node9 --> node11
    node10 --> node11
    node11 --> node12["Reset payment rates"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:2159:2164"
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:2173:2176"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines and calculates payment amounts for hospice billing based on the presence of specific revenue codes and the quality incentive indicator. It aggregates all payment components and prepares the data for billing output.

| Rule ID | Category       | Rule Name                   | Description                                                                                                                                                                                                                                                                                                                                                        | Implementation Details                                                                                                                                                                                                                                                                                                          |
| ------- | -------------- | --------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | IRC payment calculation     | When the IRC service code '0655' is present, the payment rate for IRC is calculated. If the quality incentive indicator is '1', the quality-adjusted rates are used; otherwise, standard rates are applied. The payment is determined by adjusting the labor share by the provider wage index, adding the non-labor share, and multiplying by the number of units. | If the quality incentive indicator is '1', use quality-adjusted labor and non-labor rates; otherwise, use standard rates. The formula is: ((labor share rate \* provider wage index) + non-labor share rate) \* units. All rates and units are numeric values. The result is a rounded number representing the payment for IRC. |
| BR-002  | Calculation    | GIC payment calculation     | When the GIC service code '0656' is present, the payment rate for GIC is calculated. If the quality incentive indicator is '1', the quality-adjusted rates are used; otherwise, standard rates are applied. The payment is determined by adjusting the labor share by the provider wage index, adding the non-labor share, and multiplying by the number of units. | If the quality incentive indicator is '1', use quality-adjusted labor and non-labor rates; otherwise, use standard rates. The formula is: ((labor share rate \* provider wage index) + non-labor share rate) \* units. All rates and units are numeric values. The result is a rounded number representing the payment for GIC. |
| BR-003  | Calculation    | Total payment aggregation   | After calculating all payment components, the total payment amount is aggregated by summing the payment rates for all service types and the SIA add-on payment. The result is stored as the total payment amount for the bill.                                                                                                                                     | The total payment is the sum of the payment rates for all service types (numeric values) and the SIA add-on payment. The result is a numeric value representing the total payment for the bill.                                                                                                                                 |
| BR-004  | Technical Step | Reset working payment rates | After aggregating the total payment, the working payment rates for each service type are reset to zero to prepare for the next calculation cycle.                                                                                                                                                                                                                  | All working payment rates are set to zero (numeric value 0) after aggregation.                                                                                                                                                                                                                                                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2149" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2017-V170-PROCESS-DATA, the code checks if IRC billing (revenue code 0655) is present. If so, it calls the IRC calculation routine to add the payment for that service type.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2017-V170-IRC-0655
204100           THRU 2017-V170-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2562" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`2017-V170-IRC-0655` checks the QIP indicator and picks the right set of rates. It adjusts the labor share by the provider wage index, adds the non-labor share, and multiplies by the units to get the payment.

```cobol
263600 2017-V170-IRC-0655.
263700
264100     IF BILL-QIP-IND = '1'
264200        COMPUTE WRK-PAY-RATE3 ROUNDED =
264300               ((2017-V170-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
264400                 + 2017-V170-IRC-NLS-RATE-Q) *  BILL-UNITS3
264500
264900     ELSE
265000        COMPUTE WRK-PAY-RATE3 ROUNDED =
265100               ((2017-V170-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
265200                 + 2017-V170-IRC-NLS-RATE) *  BILL-UNITS3
265300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2154" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2017-V170-PROCESS-DATA, the code checks for the GIC revenue code and calls the GIC calculation routine if present. This lets the bill include payments for general inpatient care when needed.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2017-V170-GIC-0656
204600           THRU 2017-V170-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2581" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`2017-V170-GIC-0656` calculates the GIC payment. It uses Q or standard rates depending on the QIP indicator, adjusts the LS rate by the provider wage index, adds the NLS rate, and multiplies by the units to get WRK-PAY-RATE4.

```cobol
266400 2017-V170-GIC-0656.
266500
266900     IF BILL-QIP-IND = '1'
267000        COMPUTE WRK-PAY-RATE4 ROUNDED =
267100               ((2017-V170-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
267200                 + 2017-V170-GIC-NLS-RATE-Q) *  BILL-UNITS4
267300
267700     ELSE
267800        COMPUTE WRK-PAY-RATE4 ROUNDED =
267900               ((2017-V170-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
268000                 + 2017-V170-GIC-NLS-RATE) *  BILL-UNITS4
268100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2159" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the calculations, the code sums up WRK-PAY-RATE1 to WRK-PAY-RATE4 and the SIA add-on for the total payment. Then it moves each working rate to its billing field and clears the working rates for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205800
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2016 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 20151231?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:220:220"
    node1 -->|"Yes"| node2["Process billing data (2016 routine)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:221:222"
    node2 --> node3["Exit function"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:223:223"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to process billing data using the 2016 billing logic based on the billing date. It acts as a gatekeeper, routing billing records to the appropriate processing routine.

| Rule ID | Category        | Rule Name                    | Description                                                                                                                                                      | Implementation Details                                                                                   |
| ------- | --------------- | ---------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2016 billing logic branching | If the billing date is after December 31, 2015, the 2016 billing logic is invoked to process the billing data. Otherwise, the function exits without processing. | The cutoff date is 20151231. The billing date is compared as a number in the format CCYYMMDD (8 digits). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="220" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after 20151231. If so, it calls the 2016 billing logic to handle that year's rules and exits.

```cobol
037700     IF BILL-FROM-DATE > 20151231
037800        PERFORM 2016-V161-PROCESS-DATA
037900           THRU 2016-V161-PROCESS-EXIT
038000        GOBACK.
```

---

</SwmSnippet>

## Starting 2016 Billing Logic and Data Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any service units above 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1625:1631"
    node1 -->|"Yes"| node2["Mark claim for special handling and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1629:1630"
    node1 -->|"No"| node3{"Is billing code '0651'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1634:1636"
    node3 -->|"Yes"| node4["Processing RHC 0651 Revenue Code (2016)"]
    
    node3 -->|"No"| node5{"Is billing code '0652', '0655', or
'0656'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1640:1652"
    node5 -->|"Yes"| node6["Process add-on payment for other codes"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1641:1652"
    node5 -->|"No"| node7["Aggregate payment rates and add-on
payments"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1655:1672"
    node4 --> node7
    node6 --> node7
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "Processing RHC 0651 Revenue Code (2016)"
node4:::HeadingStyle
```

This section governs the validation and processing of healthcare billing claims for 2016, ensuring claims are handled according to business rules for unit thresholds and revenue codes.

| Rule ID | Category        | Rule Name                                   | Description                                                                                                                    | Implementation Details                                                                                                                                                   |
| ------- | --------------- | ------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Excessive service units validation          | If any service unit for a claim exceeds 1000, the claim is marked for special handling and processing stops for this claim.    | The threshold for service units is 1000. When exceeded, the claim is marked with an error code '10'.                                                                     |
| BR-002  | Calculation     | Aggregate payment rates and add-on payments | For claims not matching the above revenue codes, payment rates and add-on payments are aggregated according to business rules. | Payment rates and add-on payments are summed according to business rules. The output is a numeric total, formatted as a number with up to 6 digits and 2 decimal places. |
| BR-003  | Decision Making | RHC 0651 revenue code routing               | Claims with revenue code '0651' are processed using the RHC-specific routine for that code.                                    | Revenue code must be exactly '0651'. Processing is routed to the RHC-specific logic for this code.                                                                       |
| BR-004  | Decision Making | Other add-on revenue code routing           | Claims with revenue codes '0652', '0655', or '0656' are processed for add-on payments using a specific routine.                | Revenue code must be exactly '0652', '0655', or '0656'. Processing is routed to the add-on payment routine for these codes.                                              |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1622" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2016-V161-PROCESS-DATA`, the code immediately checks if any billing units (1-4) are over 1000. If so, it sets BILL-RTC to '10' and exits, acting as a hard stop for bad data before any billing logic runs.

```cobol
201100 2016-V161-PROCESS-DATA.
201200
201300
201700     IF BILL-UNITS1 > 1000 OR
201800        BILL-UNITS2 > 1000 OR
201900        BILL-UNITS3 > 1000 OR
202000        BILL-UNITS4 > 1000
202100        MOVE '10' TO BILL-RTC
202200        GO TO 2016-V161-PROCESS-EXIT
202300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1634" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks if BILL-REV1 is '0651'. If it is, it calls the RHC-specific routine for that code, making sure only the right billing logic runs for the present service type.

```cobol
202900     IF BILL-REV1 = '0651'
203000        PERFORM 2016-V161-RHC-0651
203100           THRU 2016-V161-RHC-0651-EXIT.
```

---

</SwmSnippet>

### Processing RHC 0651 Revenue Code (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing billing line item"] --> node2{"Are units present (BILL-UNITS1 > 0)?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1679:1681"
    node2 -->|"Yes"| node3{"Is service date valid
(BILL-LINE-ITEM-DOS1 >=
BILL-ADMISSION-DATE)?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1682:1684"
    node2 -->|"No"| node5["Do not process item"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1682:1684"
    node3 -->|"Yes"| node4["Calculate prior service days, evaluate
RHC days, calculate EOL SIA, sum RHC
rate"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1687:1689"
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1693:1704"
    node3 -->|"No"| node5
    node4 --> node6["End of processing"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1704:1704"
    node5 --> node6

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the eligibility and calculation flow for RHC 0651 billing line items in the 2016 version. It ensures only valid and relevant records are processed for rate calculation and related computations.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                  | Implementation Details                                                                                                                                                                                                                                          |
| ------- | --------------- | ------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Units required for processing   | A billing line item is only processed if it has a positive number of units. Items with zero or negative units are skipped from further processing.                           | The number of units is a numeric value. Only items with units > 0 are eligible for further processing in this section.                                                                                                                                          |
| BR-002  | Data validation | Service date after admission    | A billing line item is only processed if its service date is on or after the admission date. Items with a service date before admission are skipped from further processing. | Both service date and admission date are date values in the format CCYYMMDD. Only items where the service date is not before the admission date are eligible for further processing in this section.                                                            |
| BR-003  | Calculation     | Eligible item calculation chain | If a billing line item passes both the units and service date checks, it is processed for prior service days, RHC days, EOL SIA calculation, and RHC rate summing.           | The calculations performed include prior service days, RHC days, EOL SIA, and RHC rate summing. The output is the processed billing line item with updated calculated values. The specific formats of these calculated values are not detailed in this section. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1679" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2016-V161-RHC-0651`, the code first checks if there are any units to process. If not, it exits. This avoids running billing logic on empty or irrelevant records.

```cobol
208500 2016-V161-RHC-0651.
208600
208700
209300     IF BILL-UNITS1 NOT > 0
209400        GO TO 2016-V161-RHC-0651-EXIT
209500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1687" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units check, the code immediately skips any record where the service date is before admission. This double filter ensures only legit records move forward.

```cobol
210100     IF BILL-LINE-ITEM-DOS1 < BILL-ADMISSION-DATE
210200        GO TO 2016-V161-RHC-0651-EXIT
210300     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1693" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the checks, the code copies the service date for calculation, then chains through prior service days, RHC days evaluation, EOL SIA calculation, and finally sums up the rates for this billing line.

```cobol
211000     MOVE BILL-LINE-ITEM-DOS1 TO DATE-2-DOS.
211100     PERFORM V161-CALC-PRIOR-SVC-DAYS
211200        THRU V161-CALC-PRIOR-SVC-DAYS-EXIT.
211300
211400     PERFORM V161-EVAL-RHC-DAYS
211500        THRU V161-EVAL-RHC-DAYS-EXIT.
211600
211700     PERFORM V161-CALC-RHC-EOL-SIA
211800        THRU V161-CALC-RHC-EOL-SIA-EXIT.
211900
212000     PERFORM V161-SUM-RHC-0651-RATE
212100        THRU V161-SUM-RHC-0651-RATE-EXIT.
```

---

</SwmSnippet>

### Calculating Prior Service Days (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate days between admission date
and date of service"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:2096:2107"
    node1 --> node2{"Are add-on day units greater than 0?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:2110:2114"
    node2 -->|"Yes"| node3["Use add-on day units as prior benefit
days"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2111:2111"
    node2 -->|"No"| node4["Set prior benefit days to 0"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2113:2113"
    node3 --> node5["Calculate total prior service days (days
between dates + prior benefit days)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2117:2118"
    node4 --> node5
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the total prior service days for a billing record, which is a key input for subsequent rate calculations. It ensures that both the elapsed days and any additional qualifying days are included in the total.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                                                                                | Implementation Details                                                                                           |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Elapsed Days Calculation             | The number of days between the admission date and the date of service is calculated by converting both dates to integer values representing days since a base date, then subtracting the admission date value from the service date value. | Dates are in YYYYMMDD format. The result is a whole number representing the count of days between the two dates. |
| BR-002  | Calculation     | Total Prior Service Days Calculation | The total prior service days is calculated as the sum of the days between admission and service dates and the prior benefit days.                                                                                                          | The total is a whole number representing the sum of elapsed days and prior benefit days.                         |
| BR-003  | Calculation     | Date Conversion for Arithmetic       | Admission date and service date are converted from their original date format to integer values representing days since a base date, enabling accurate calculation of elapsed days.                                                        | Conversion uses an intrinsic function to produce integer values for date arithmetic.                             |
| BR-004  | Decision Making | Add-On Day Units Adjustment          | If the add-on day units value is greater than zero, the prior benefit days is set to the add-on day units value. If the add-on day units value is zero or less, the prior benefit days is set to zero.                                     | The threshold for applying add-on units is zero. Add-on day units are whole numbers.                             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2094" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V161-CALC-PRIOR-SVC-DAYS`, the code converts admission and service dates to integers, subtracts them to get the days between, and sets up the base for all the downstream rate logic.

```cobol
268900 V161-CALC-PRIOR-SVC-DAYS.
269100
269500     MOVE BILL-ADMISSION-DATE TO DATE-1-ADM.
269600
269700
270100     COMPUTE DATE-1-ADM-INTEGER =
270200             FUNCTION INTEGER-OF-DATE (DATE-1-ADM).
270300
270400     COMPUTE DATE-2-DOS-INTEGER =
270500             FUNCTION INTEGER-OF-DATE (DATE-2-DOS).
270600
270700
271100     COMPUTE DAYS-BETWEEN-DATES =
271200             DATE-2-DOS-INTEGER - DATE-1-ADM-INTEGER.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="2110" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After getting the days between, the code checks for any prior add-on units and adds them in. The final prior service days value is the sum, which feeds into the next rate logic.

```cobol
271800     IF BILL-NA-ADD-ON-DAY1-UNITS > ZEROES
271900         COMPUTE PRIOR-BENEFIT-DAYS = BILL-NA-ADD-ON-DAY1-UNITS
272100     ELSE
272200         MOVE ZERO        TO PRIOR-BENEFIT-DAYS
272300     END-IF.
272400
272500
272900     COMPUTE PRIOR-SVC-DAYS =
273000             DAYS-BETWEEN-DATES + PRIOR-BENEFIT-DAYS.
```

---

</SwmSnippet>

### Splitting RHC Days and Applying Rates (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Evaluate hospice claim days"] --> node2{"Prior service days >= 60?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1712:1714"
    node2 -->|"Yes (>= 60)"| node3["All bill units paid at low rate"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1714:1719"
    node3 --> node4["Calculate low-rate payment"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1715:1718"
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1753:1765"
    node4 --> node11["End"]
    node2 -->|"No (< 60)"| node5{"Bill units <= high-rate days left?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1722:1726"
    node5 -->|"Yes"| node6["All bill units paid at high rate"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1727:1730"
    node6 --> node7["Calculate high-rate payment"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1773:1786"
    node7 --> node11
    node5 -->|"No"| node8["Split: high-rate days left, rest low
rate"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1735:1742"
    node8 --> node9["Calculate high-rate payment (for
high-rate days left)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1773:1786"
    node9 --> node10["Calculate low-rate payment (for
remaining days)"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1753:1765"
    node10 --> node11["End"]
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines how hospice claim days are split between high-rate and low-rate buckets based on prior service days, and calculates payment amounts for each bucket using the appropriate rates and wage index.

| Rule ID | Category        | Rule Name               | Description                                                                                                                                                                                                      | Implementation Details                                                                                                                                                                                                                                                                                                                                          |
| ------- | --------------- | ----------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | QIP rate selection      | For both high-rate and low-rate buckets, payment is calculated using either the QIP or standard rate, multiplied by the wage index and units. The QIP indicator determines which rate set is used.               | If QIP indicator is '1', QIP rates are used; otherwise, standard rates are used. Payment is calculated as ((rate-labor-share \* wage index) + rate-non-labor-share) \* units. Output payment is a number rounded to two decimal places.                                                                                                                         |
| BR-002  | Decision Making | Low-rate threshold      | If prior service days are 60 or more, all bill units are categorized as low-rate days and paid at the low rate.                                                                                                  | The threshold value is 60. All bill units are assigned to the low-rate bucket. Payment is calculated using either the QIP or standard low-rate values, multiplied by the wage index and bill units. The output payment is a number rounded to two decimal places.                                                                                               |
| BR-003  | Decision Making | High-rate allocation    | If prior service days are less than 60 and all bill units fit within the remaining high-rate days, all units are categorized as high-rate days and paid at the high rate.                                        | The threshold value is 60. High-rate days left is calculated as 60 minus prior service days. Payment is calculated using either the QIP or standard high-rate values, multiplied by the wage index and bill units. The output payment is a number rounded to two decimal places.                                                                                |
| BR-004  | Decision Making | Split-rate allocation   | If prior service days are less than 60 and bill units exceed the remaining high-rate days, the units are split: high-rate days left are paid at the high rate, and the remaining units are paid at the low rate. | The threshold value is 60. High-rate days left is calculated as 60 minus prior service days. Bill units are split into two buckets: high-rate (up to high-rate days left) and low-rate (remaining units). Payments are calculated separately for each bucket using the respective rate formulas. The output payments are numbers rounded to two decimal places. |
| BR-005  | Writing Output  | Processed day indicator | After payment calculation, a flag is set to indicate whether a low-rate or high-rate day was processed for the claim.                                                                                            | The indicator is set to 'Y' for the respective bucket after payment calculation. This flag is used to mark that a day of the corresponding rate type was processed.                                                                                                                                                                                             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1712" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V161-EVAL-RHC-DAYS`, the code checks if prior service days are 60 or more. If so, all units are assigned to the low-rate bucket and the low rate is applied.

```cobol
213000 V161-EVAL-RHC-DAYS.
213200
213600     IF PRIOR-SVC-DAYS >= 60
213700        MOVE BILL-UNITS1 TO LR-BILL-UNITS1
213800        PERFORM V161-APPLY-LOW-RHC-RATE
213900           THRU V161-APPLY-LOW-RHC-RATE-EXIT
214000        GO TO V161-EVAL-RHC-DAYS-EXIT
214100     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1753" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`V161-APPLY-LOW-RHC-RATE` checks the QIP flag and picks either the Q or standard rates, then multiplies by the wage index and units to get the payment. It also flags that a low-rate day was processed.

```cobol
218700 V161-APPLY-LOW-RHC-RATE.
219200     IF BILL-QIP-IND = '1'
219300        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
219400           ((2016-V161-LOW-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
219500           + 2016-V161-LOW-RHC-NLS-RATE-Q) *  LR-BILL-UNITS1
219600
220000     ELSE
220100        COMPUTE LR-BILL-PAY-AMT1 ROUNDED =
220200           ((2016-V161-LOW-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
220300           + 2016-V161-LOW-RHC-NLS-RATE) *  LR-BILL-UNITS1
220400     END-IF.
220500
220600     MOVE 'Y' TO RHC-LOW-DAY-IND.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1722" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `V161-EVAL-RHC-DAYS`, if prior service days are under 60, the code figures out how many units get the high rate. If all units fit, it applies the high rate and exits. If not, it splits the units, applies the high rate to the first chunk, then the low rate to the rest.

```cobol
214700     IF PRIOR-SVC-DAYS < 60
214800        COMPUTE HIGH-RATE-DAYS-LEFT = 60 - PRIOR-SVC-DAYS
214900
215000
215400        IF BILL-UNITS1 <= HIGH-RATE-DAYS-LEFT
215500           MOVE BILL-UNITS1 TO HR-BILL-UNITS1
215600           PERFORM V161-APPLY-HIGH-RHC-RATE
215700              THRU V161-APPLY-HIGH-RHC-RATE-EXIT
215800           GO TO V161-EVAL-RHC-DAYS-EXIT
215900
216000
216400        ELSE
216500
216600           MOVE HIGH-RATE-DAYS-LEFT TO HR-BILL-UNITS1
216700           PERFORM V161-APPLY-HIGH-RHC-RATE
216800              THRU V161-APPLY-HIGH-RHC-RATE-EXIT
216900
217000           COMPUTE LR-BILL-UNITS1 =
217100                   BILL-UNITS1 - HR-BILL-UNITS1
217200           PERFORM V161-APPLY-LOW-RHC-RATE
217300              THRU V161-APPLY-LOW-RHC-RATE-EXIT
217400
217500        END-IF
217600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1773" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

`V161-APPLY-HIGH-RHC-RATE` checks the QIP flag and picks the right set of rates, multiplies by the wage index and units, and sets the high-day indicator. This marks that a high-rate day was processed.

```cobol
221700 V161-APPLY-HIGH-RHC-RATE.
221800
222200     IF BILL-QIP-IND = '1'
222300        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
222400           ((2016-V161-HIGH-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
222500           + 2016-V161-HIGH-RHC-NLS-RATE-Q) *  HR-BILL-UNITS1
222600
223000     ELSE
223100        COMPUTE HR-BILL-PAY-AMT1 ROUNDED =
223200           ((2016-V161-HIGH-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
223300           + 2016-V161-HIGH-RHC-NLS-RATE) *  HR-BILL-UNITS1
223400     END-IF.
223500
223600     MOVE 'Y' TO RHC-HIGH-DAY-IND.
```

---

</SwmSnippet>

### Calculating EOL SIA Payments (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are there any EOL add-on units for days
1-7?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1796:1802"
    node1 -->|"Yes"| node2["Mark SIA units as present"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1804:1804"
    node1 -->|"No"| node3["Mark SIA units as not present and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1806:1807"
    node2 --> node4{"Is QIP indicator '1'?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1813:1813"
    node4 -->|"Yes"| node5["Calculate SIA payment rate using QIP
formula"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1814:1816"
    node4 -->|"No"| node6["Calculate SIA payment rate using
standard formula"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1819:1821"
    node5 --> node7
    node6 --> node7
    
    subgraph loop1["For each EOL add-on day (1-7)"]
        node7 --> node8{"Are units present for this day?"}
        click node8 openCode "hospr210/HOSPR210-stripped.cbl:1826:1826"
        node8 -->|"Yes"| node9{"Are units >= 16?"}
        click node9 openCode "hospr210/HOSPR210-stripped.cbl:1829:1832"
        node8 -->|"No units for this day"| node7
        node9 -->|"Yes"| node10["Set hours to 4"]
        click node10 openCode "hospr210/HOSPR210-stripped.cbl:1830:1830"
        node9 -->|"No"| node11["Calculate hours as units/4"]
        click node11 openCode "hospr210/HOSPR210-stripped.cbl:1832:1832"
        node10 --> node12["Calculate payment for this day: hours *
SIA rate"]
        click node12 openCode "hospr210/HOSPR210-stripped.cbl:1835:1836"
        node11 --> node12
        node12 --> node7
    end
    node7 --> node13["Sum daily payments for total SIA payment"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:1925:1932"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines if a SIA payment is due for EOL days 1-7, calculates the appropriate SIA payment rate, computes daily SIA payments for each qualifying day, and sums them for a total weekly SIA payment.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                                                                      | Implementation Details                                                                                                                                                                                                                             |
| ------- | --------------- | -------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | SIA payment rate determination   | The SIA payment rate is determined by the QIP indicator: if the QIP indicator is '1', the QIP-specific rate is used; otherwise, the standard rate is used. The rate is calculated as ((base rate × wage index) + NLS rate) ÷ 24. | For QIP indicator '1': base rate is 636.39, NLS rate is 289.80. For other cases: base rate is 649.17, NLS rate is 295.62. Wage index is provided per beneficiary. The result is rounded and used as the SIA payment rate for all days in the week. |
| BR-002  | Calculation     | EOL units to hours conversion    | For each EOL add-on day (1-7) with units present, the units are converted to hours by dividing by 4 and rounding, with a maximum of 4 hours per day. If units are 16 or more, hours are set to 4.                                | Units are divided by 4 and rounded to determine hours, but capped at 4 hours per day. If units are 16 or more, hours are set to 4. This applies to each day individually.                                                                          |
| BR-003  | Calculation     | Daily SIA payment calculation    | For each EOL add-on day (1-7) with hours calculated, the daily SIA payment is the product of hours and the SIA payment rate. The result is rounded.                                                                              | Daily payment is calculated as hours × SIA payment rate, rounded. Applies to each day individually. Output is a number with two decimal places.                                                                                                    |
| BR-004  | Calculation     | Total SIA payment aggregation    | The total SIA payment for the week is the sum of the daily SIA payments for days 1-7.                                                                                                                                            | Total SIA payment is the sum of the seven daily SIA payments. Output is a number with two decimal places.                                                                                                                                          |
| BR-005  | Decision Making | No SIA payment when no EOL units | If there are no EOL add-on units for days 1-7, no SIA payment is calculated and the process exits for this claim.                                                                                                                | If all unit counts for days 1-7 are zero, the SIA payment calculation is skipped. No output is produced for SIA payment in this context.                                                                                                           |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1794" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V161-CALC-RHC-EOL-SIA`, the code checks all seven EOL add-on unit fields. If any are nonzero, SIA-UNITS-IND is set to 'Y' so the SIA logic runs. If all are zero, SIA-UNITS-IND is set to 'N' and the function exits—no SIA payment is needed.

```cobol
224700 V161-CALC-RHC-EOL-SIA.
224800
225300     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES OR
225400         BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES OR
225500         BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES OR
225600         BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES OR
225700         BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES OR
225800         BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES OR
225900         BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
226000
226100         MOVE 'Y' TO SIA-UNITS-IND
226200     ELSE
226300         MOVE 'N' TO SIA-UNITS-IND
226400         GO TO V161-CALC-RHC-EOL-SIA-EXIT
226500     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1813" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after checking for EOL units, the code figures out the SIA payment rate. It picks either the Q or standard rates based on the QIP flag, applies the wage index, adds the NLS rate, and divides by 24. This sets up the rate used for all daily SIA calculations.

```cobol
227700     IF  BILL-QIP-IND = '1'
227800         COMPUTE SIA-PYMT-RATE ROUNDED =
227900           (((2016-V161-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
228000                + 2016-V161-CHC-NLS-RATE-Q) / 24)
228100
228500     ELSE
228600         COMPUTE SIA-PYMT-RATE ROUNDED =
228700           (((2016-V161-CHC-LS-RATE * BILL-BENE-WAGE-INDEX)
228800                + 2016-V161-CHC-NLS-RATE) / 24)
228900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1826" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each day with EOL units, the code converts units to hours (divide by 4, max 4 hours), then multiplies by the SIA rate to get the day's payment. This repeats for all seven days.

```cobol
230100     IF  BILL-EOL-ADD-ON-DAY1-UNITS > ZEROES
230200         COMPUTE EOL-UNITS1 = BILL-EOL-ADD-ON-DAY1-UNITS
230400
230500         IF EOL-UNITS1 >= 16
230600             MOVE 4 TO EOL-HOURS1
230700         ELSE
230800             COMPUTE EOL-HOURS1 ROUNDED = (EOL-UNITS1 / 4)
230900         END-IF
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1835" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After figuring out the hours for day 1, the code multiplies by the SIA rate to get the payment for that day. Same pattern repeats for the other days.

```cobol
231100         COMPUTE BILL-EOL-ADD-ON-DAY1-PAY ROUNDED =
231200                 EOL-HOURS1 * SIA-PYMT-RATE
231300
231400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1841" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code repeats the same logic for day 2: convert units to hours, cap at 4, multiply by rate, and store the result. This ensures each day's SIA payment is handled individually.

```cobol
232000     IF  BILL-EOL-ADD-ON-DAY2-UNITS > ZEROES
232100         COMPUTE EOL-UNITS2 =  BILL-EOL-ADD-ON-DAY2-UNITS
232300
232400         IF EOL-UNITS2 >= 16
232500             MOVE 4 TO EOL-HOURS2
232600         ELSE
232700             COMPUTE EOL-HOURS2 ROUNDED = (EOL-UNITS2 / 4)
232800         END-IF
232900
233000         COMPUTE BILL-EOL-ADD-ON-DAY2-PAY  ROUNDED =
233100                 EOL-HOURS2 * SIA-PYMT-RATE
233200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1855" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 3 gets the same treatment: units are converted to hours, capped, and multiplied by the SIA rate for that day's payment.

```cobol
233800     IF  BILL-EOL-ADD-ON-DAY3-UNITS > ZEROES
234000         COMPUTE EOL-UNITS3 = BILL-EOL-ADD-ON-DAY3-UNITS
234100
234200         IF EOL-UNITS3 >= 16
234300             MOVE 4 TO EOL-HOURS3
234400         ELSE
234500             COMPUTE EOL-HOURS3 ROUNDED = (EOL-UNITS3 / 4)
234600         END-IF
234700
234800         COMPUTE BILL-EOL-ADD-ON-DAY3-PAY  ROUNDED =
234900                 EOL-HOURS3 * SIA-PYMT-RATE
235000     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1869" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For day 4, the code only runs the calculation if there are units. Otherwise, it skips to the next day.

```cobol
235600     IF  BILL-EOL-ADD-ON-DAY4-UNITS > ZEROES
235700         COMPUTE EOL-UNITS4 =  BILL-EOL-ADD-ON-DAY4-UNITS
235900
236000         IF EOL-UNITS4 >= 16
236100             MOVE 4 TO EOL-HOURS4
236200         ELSE
236300             COMPUTE EOL-HOURS4 ROUNDED = (EOL-UNITS4 / 4)
236400         END-IF
236500
236600         COMPUTE BILL-EOL-ADD-ON-DAY4-PAY ROUNDED =
236700                 EOL-HOURS4 * SIA-PYMT-RATE
236800     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1883" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 5 follows the same pattern: units are converted to hours (max 4), then multiplied by the rate for the day's payment.

```cobol
237400     IF  BILL-EOL-ADD-ON-DAY5-UNITS > ZEROES
237500         COMPUTE EOL-UNITS5 = BILL-EOL-ADD-ON-DAY5-UNITS
237700
237800         IF EOL-UNITS5 >= 16
237900             MOVE 4 TO EOL-HOURS5
238000         ELSE
238100             COMPUTE EOL-HOURS5 ROUNDED = (EOL-UNITS5 / 4)
238200         END-IF
238300
238400         COMPUTE BILL-EOL-ADD-ON-DAY5-PAY ROUNDED =
238500                 EOL-HOURS5 * SIA-PYMT-RATE
238600     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1897" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 6: if units are 16 or more, hours are set to 4; otherwise, units are divided by 4 and rounded. The payment is then calculated.

```cobol
239200     IF  BILL-EOL-ADD-ON-DAY6-UNITS > ZEROES
239300         COMPUTE EOL-UNITS6 =   BILL-EOL-ADD-ON-DAY6-UNITS
239500
239600         IF EOL-UNITS6 >= 16
239700             MOVE 4 TO EOL-HOURS6
239800         ELSE
239900             COMPUTE EOL-HOURS6 ROUNDED = (EOL-UNITS6 / 4)
240000         END-IF
240100
240200         COMPUTE BILL-EOL-ADD-ON-DAY6-PAY ROUNDED =
240300                 EOL-HOURS6 * SIA-PYMT-RATE
240400     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1911" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Day 7 uses the same logic: cap at 4 hours, multiply by the rate, and store the payment for that day.

```cobol
241000     IF  BILL-EOL-ADD-ON-DAY7-UNITS > ZEROES
241100         COMPUTE EOL-UNITS7 =  BILL-EOL-ADD-ON-DAY7-UNITS
241300
241400         IF EOL-UNITS7 >= 16
241500             MOVE 4 TO EOL-HOURS7
241600         ELSE
241700             COMPUTE EOL-HOURS7 ROUNDED = (EOL-UNITS7 / 4)
241800         END-IF
241900
242000         COMPUTE BILL-EOL-ADD-ON-DAY7-PAY ROUNDED =
242100                 EOL-HOURS7 * SIA-PYMT-RATE
242200     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1925" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code adds up all seven daily SIA payments to get the total SIA payment for the week.

```cobol
242800     COMPUTE SIA-PAY-AMT-TOTAL =
242900             BILL-EOL-ADD-ON-DAY1-PAY +
243000             BILL-EOL-ADD-ON-DAY2-PAY +
243100             BILL-EOL-ADD-ON-DAY3-PAY +
243200             BILL-EOL-ADD-ON-DAY4-PAY +
243300             BILL-EOL-ADD-ON-DAY5-PAY +
243400             BILL-EOL-ADD-ON-DAY6-PAY +
243500             BILL-EOL-ADD-ON-DAY7-PAY.
```

---

</SwmSnippet>

### Summing and Coding RHC 0651 Payments (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate total pay rate"] --> node2{"Is SIA unit?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1943:1944"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1948:1948"
    node2 -->|"SIA-UNITS-IND = 'Y'"| node3{"Is high day?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:2450:2450"
    node3 -->|"RHC-HIGH-DAY-IND = 'Y'"| node4["Assign rate code '77'"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:2451:2451"
    node3 -->|"RHC-HIGH-DAY-IND != 'Y'"| node5{"Is low day?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:2454:2454"
    node5 -->|"RHC-LOW-DAY-IND = 'Y'"| node6["Assign rate code '74'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:2455:2455"
    node2 -->|"SIA-UNITS-IND = 'N'"| node7{"Is high day?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:2493:2493"
    node7 -->|"RHC-HIGH-DAY-IND = 'Y'"| node8["Assign rate code '75'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:2494:2494"
    node7 -->|"RHC-HIGH-DAY-IND != 'Y'"| node9{"Is low day?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:2497:2497"
    node9 -->|"RHC-LOW-DAY-IND = 'Y'"| node10["Assign rate code '73'"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:2498:2498"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the total payment rate for RHC 0651 and assigns a billing rate code based on SIA and RHC day type flags.

| Rule ID | Category        | Rule Name                             | Description                                                                                                      | Implementation Details                                                                                                                                                            |
| ------- | --------------- | ------------------------------------- | ---------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Total payment rate calculation        | The total payment rate is calculated as the sum of the high-rate payment amount and the low-rate payment amount. | The total payment rate is a number with up to 6 digits before the decimal and 2 digits after the decimal. The sum is calculated using the high-rate and low-rate payment amounts. |
| BR-002  | Decision Making | SIA high day rate code assignment     | If the SIA unit indicator is 'Y' and the RHC high day indicator is 'Y', assign rate code '77' for billing.       | Rate code '77' is a string of two characters assigned for billing.                                                                                                                |
| BR-003  | Decision Making | SIA low day rate code assignment      | If the SIA unit indicator is 'Y' and the RHC low day indicator is 'Y', assign rate code '74' for billing.        | Rate code '74' is a string of two characters assigned for billing.                                                                                                                |
| BR-004  | Decision Making | Non-SIA high day rate code assignment | If the SIA unit indicator is 'N' and the RHC high day indicator is 'Y', assign rate code '75' for billing.       | Rate code '75' is a string of two characters assigned for billing.                                                                                                                |
| BR-005  | Decision Making | Non-SIA low day rate code assignment  | If the SIA unit indicator is 'N' and the RHC low day indicator is 'Y', assign rate code '73' for billing.        | Rate code '73' is a string of two characters assigned for billing.                                                                                                                |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1940" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `V161-SUM-RHC-0651-RATE`, the code adds up the high-rate and low-rate payments, then sets the BILL-RTC code based on which flags are set for SIA and RHC day type.

```cobol
244600 V161-SUM-RHC-0651-RATE.
244700
244800
245200     COMPUTE WRK-PAY-RATE1 =
245300             HR-BILL-PAY-AMT1 + LR-BILL-PAY-AMT1.
245400
245500
245900
246300     IF SIA-UNITS-IND = 'Y'
246400
246800        IF RHC-HIGH-DAY-IND = 'Y'
246900           MOVE '77' TO BILL-RTC
247000
247400        ELSE
247500           IF RHC-LOW-DAY-IND = 'Y'
247600              MOVE '74' TO BILL-RTC
247700           END-IF
247800        END-IF
247900     END-IF.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1961" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

The code finalizes the BILL-RTC value based on the SIA and RHC flags, so downstream systems know exactly which logic path was taken.

```cobol
248500     IF SIA-UNITS-IND = 'N'
248600
249000        IF RHC-HIGH-DAY-IND = 'Y'
249100           MOVE '75' TO BILL-RTC
249200
249600        ELSE
249700           IF RHC-LOW-DAY-IND = 'Y'
249800              MOVE '73' TO BILL-RTC
249900           END-IF
250000        END-IF
250100     END-IF.
```

---

</SwmSnippet>

### Branching to CHC, IRC, and GIC Billing Logic (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start billing data processing"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1640:1672"
    node1 --> node2{"Is revenue code 0652 present?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1640:1642"
    node2 -->|"Yes"| node3["Apply CHC-specific calculation"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1640:1642"
    node2 -->|"No"| node4
    node3 --> node4
    node4{"Is revenue code 0655 present?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1645:1647"
    node4 -->|"Yes"| node5["Apply IRC-specific calculation"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1645:1647"
    node4 -->|"No"| node6
    node5 --> node6
    node6{"Is revenue code 0656 present?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1650:1652"
    node6 -->|"Yes"| node7["Apply GIC-specific calculation"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1650:1652"
    node6 -->|"No"| node8["Aggregate payment amounts"]
    node7 --> node8
    node8["Aggregate payment amounts"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1655:1672"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which billing calculations to apply based on revenue codes and aggregates payment amounts for hospice billing.

| Rule ID | Category        | Rule Name                 | Description                                                                                                             | Implementation Details                                                                                                                                                                                                                                           |
| ------- | --------------- | ------------------------- | ----------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation     | Total payment aggregation | The total payment amount for the bill is calculated as the sum of all working payment rates and the SIA add-on payment. | Total payment is calculated as: WRK-PAY-RATE1 + WRK-PAY-RATE2 + WRK-PAY-RATE3 + WRK-PAY-RATE4 + SIA-PAY-AMT-TOTAL. SIA-PAY-AMT-TOTAL is the sum of BILL-EOL-ADD-ON-DAY1-PAY through BILL-EOL-ADD-ON-DAY7-PAY. Payment fields are numeric, formatted as 9(06)V99. |
| BR-002  | Decision Making | CHC payment inclusion     | When revenue code 0652 is present in the billing data, the bill includes CHC-specific payment calculation.              | Revenue code value: '0652'. Payment calculation is triggered for CHC services. Payment fields are numeric and formatted as 9(06)V99 (up to 6 digits before decimal, 2 after).                                                                                    |
| BR-003  | Decision Making | IRC payment inclusion     | When revenue code 0655 is present in the billing data, the bill includes IRC-specific payment calculation.              | Revenue code value: '0655'. Payment calculation is triggered for IRC services. Payment fields are numeric and formatted as 9(06)V99.                                                                                                                             |
| BR-004  | Decision Making | GIC payment inclusion     | When revenue code 0656 is present in the billing data, the bill includes GIC-specific payment calculation.              | Revenue code value: '0656'. Payment calculation is triggered for GIC services. Payment fields are numeric and formatted as 9(06)V99.                                                                                                                             |
| BR-005  | Writing Output  | Payment field mapping     | Each working payment rate is mapped to its corresponding billing payment field for output.                              | Payment fields: BILL-PAY-AMT1, BILL-PAY-AMT2, BILL-PAY-AMT3, BILL-PAY-AMT4. Each is numeric, formatted as 9(06)V99.                                                                                                                                              |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1640" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `2016-V161-PROCESS-DATA`, if BILL-REV2 is '0652', the code calls the CHC calculation routine from 2020. This reuses the logic for CHC payments when that service is present.

```cobol
203400     IF BILL-REV2 = '0652'
203500        PERFORM 2020-V200-CHC-0652
203600           THRU 2020-V200-CHC-0652-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1645" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `2016-V161-PROCESS-DATA`, if BILL-REV3 is '0655', the code calls the IRC calculation routine from 2020. This lets the bill include payments for inpatient respite care when needed.

```cobol
203900     IF BILL-REV3 = '0655'
204000        PERFORM 2020-V200-IRC-0655
204100           THRU 2020-V200-IRC-0655-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1650" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `2016-V161-PROCESS-DATA`, if BILL-REV4 is '0656', the code calls the GIC calculation routine from 2020. This lets the bill include payments for general inpatient care when needed.

```cobol
204400     IF BILL-REV4 = '0656'
204500        PERFORM 2020-V200-GIC-0656
204600           THRU 2020-V200-GIC-0656-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1655" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the calculations, the code sums up WRK-PAY-RATE1 to WRK-PAY-RATE4 and the SIA add-on for the total payment. Then it moves each working rate to its billing field and clears the working rates for the next run.

```cobol
205200     COMPUTE BILL-PAY-AMT-TOTAL =
205300             WRK-PAY-RATE1 +
205400             WRK-PAY-RATE2 +
205500             WRK-PAY-RATE3 +
205600             WRK-PAY-RATE4 +
205700             SIA-PAY-AMT-TOTAL.
205800
205900
206300     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
206400     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
206500     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
206600     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
206700
206800
207200     MOVE ZEROES               TO WRK-PAY-RATE1
207300                                  WRK-PAY-RATE2
207400                                  WRK-PAY-RATE3
207500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2016 General Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 20150930?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:227:227"
    node1 -->|"Yes"| node2["Process billing data using 2016 rules
(2016-PROCESS-DATA)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:228:229"
    node2 --> node3["End operation (GOBACK)"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:230:230"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether billing data should be processed using the 2016 rules based on the billing date. It acts as a gateway to the correct billing logic for the given year.

| Rule ID | Category        | Rule Name                    | Description                                                                                 | Implementation Details                                                                                                                                                         |
| ------- | --------------- | ---------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2016 billing logic branching | If the billing date is after September 30, 2015, process billing data using the 2016 rules. | The cutoff date is 20150930. The billing date is compared as a number. No specific output format is defined in this section; the action is to invoke the 2016 billing process. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="227" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in `PROCEDURE-DIVISION`, if the billing date is after 20150930, the code calls the 2016 general billing logic and then exits. This switches the flow to the right year’s rules.

```cobol
038700     IF BILL-FROM-DATE > 20150930
038800        PERFORM 2016-PROCESS-DATA
038900           THRU 2016-EXIT
039000        GOBACK.
```

---

</SwmSnippet>

## 2016 General Billing Routine Entry

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billing units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1498:1501"
    node1 -->|"Yes"| node2["Set result code to '10' and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1502:1503"
    node1 -->|"No"| node3{"Is bill QIP? (QIP = 1)"}
    
    node3 -->|"Yes"| node4["Calculating Standard Payment Rates (2016)"]
    
    node3 -->|"No"| node4

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node3 goToHeading "Calculating QIP-Adjusted Payment Rates (2016)"
node3:::HeadingStyle
click node4 goToHeading "Calculating Standard Payment Rates (2016)"
node4:::HeadingStyle
```

This section validates billing unit limits and determines the processing path for 2016 billing based on the QIP indicator. It ensures compliance with business rules before payment calculations are performed.

| Rule ID | Category        | Rule Name                      | Description                                                                                                    | Implementation Details                                                                                                                            |
| ------- | --------------- | ------------------------------ | -------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing unit maximum threshold | If any billing unit value is greater than 1000, set the result code to '10' and exit processing for this bill. | The maximum allowed value for each billing unit is 1000. If exceeded, the result code is set to '10'. No further processing occurs for this bill. |
| BR-002  | Decision Making | QIP-adjusted payment routing   | If the QIP indicator is set to '1', route the bill to the QIP-adjusted payment calculation routine for 2016.   | The QIP indicator is a single-character flag. When set to '1', the QIP-adjusted payment calculation routine is selected for this bill.            |
| BR-003  | Decision Making | Standard payment routing       | If the QIP indicator is not set to '1', route the bill to the standard payment calculation routine for 2016.   | The QIP indicator is a single-character flag. When not set to '1', the standard payment calculation routine is selected for this bill.            |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1496" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2016-PROCESS-DATA`, the code checks again if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits, acting as a final validation before any processing.

```cobol
184400 2016-PROCESS-DATA.
184500
184600     IF BILL-UNITS1 > 1000 OR
184700        BILL-UNITS2 > 1000 OR
184800        BILL-UNITS3 > 1000 OR
184900        BILL-UNITS4 > 1000
185000        MOVE '10'              TO BILL-RTC
185100        GO TO 2016-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1506" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks the QIP indicator. If it's set, it runs the QIP-specific routine; otherwise, it runs the standard path. This switches the logic to the right rate set for the billing scenario.

```cobol
185400     IF BILL-QIP-IND = '1'
185500        PERFORM 2016-APPLY-QIP
185600           THRU 2016-QIP-EXIT
185700     ELSE
185800        PERFORM 2016-APPLY-NO-QIP
185900           THRU 2016-NO-QIP-EXIT.
```

---

</SwmSnippet>

### Calculating QIP-Adjusted Payment Rates (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start QIP payment calculation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1578:1579"
    node1 --> node2{"Is service code 1 '0651'?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1582:1585"
    node2 -->|"Yes"| node3["Calculate RHC payment for line 1
(beneficiary wage index)"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1583:1585"
    node1 --> node4{"Is service code 2 '0652'?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1588:1597"
    node4 -->|"Yes"| node5{"Are units > 0 and < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1589:1590"
    node5 -->|"Yes"| node6["Calculate RHC payment for line 2
(beneficiary wage index)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1591:1593"
    node5 -->|"No"| node7["Calculate CHC payment for line 2
(beneficiary wage index, prorated)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1595:1597"
    node1 --> node8{"Is service code 3 '0655'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1601:1604"
    node8 -->|"Yes"| node9["Calculate IRC payment for line 3
(provider wage index)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1602:1604"
    node1 --> node10{"Is service code 4 '0656'?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1609:1612"
    node10 -->|"Yes"| node11["Calculate GIC payment for line 4
(provider wage index)"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:1610:1612"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the QIP-adjusted payment rates for hospice billing lines for the year 2016, using service codes, units, and wage indices as inputs. It applies specific rate formulas and proration logic based on the type of service and unit count.

| Rule ID | Category    | Rule Name                                         | Description                                                                                                                                                                                                                                                    | Implementation Details                                                                                                                                                                                                       |
| ------- | ----------- | ------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | RHC QIP Payment Calculation                       | When the first billing line's service code is '0651', the QIP-adjusted RHC payment rate is calculated using the beneficiary wage index and the 2016 RHC QIP rates.                                                                                             | The calculation uses: 2016-RHC-LS-RATE-Q = 109.04, 2016-RHC-NLS-RATE-Q = 49.66. The formula is: ((109.04 \* beneficiary wage index) + 49.66) \* units. The result is a number, rounded to two decimal places.                |
| BR-002  | Calculation | CHC QIP Payment Calculation (1-31 Units)          | When the second billing line's service code is '0652' and units are between 1 and 31, the QIP-adjusted RHC payment rate is calculated using the beneficiary wage index and the 2016 RHC QIP rates.                                                             | The calculation uses: 2016-RHC-LS-RATE-Q = 109.04, 2016-RHC-NLS-RATE-Q = 49.66. The formula is: ((109.04 \* beneficiary wage index) + 49.66) \* units. The result is a number, rounded to two decimal places.                |
| BR-003  | Calculation | CHC QIP Payment Calculation (Prorated, 32+ Units) | When the second billing line's service code is '0652' and units are 32 or more, the QIP-adjusted CHC payment rate is calculated using the beneficiary wage index and the 2016 CHC QIP rates, prorated by dividing by 24 and multiplying by units divided by 4. | The calculation uses: 2016-CHC-LS-RATE-Q = 636.39, 2016-CHC-NLS-RATE-Q = 289.80. The formula is: (((636.39 \* beneficiary wage index) + 289.80) / 24) \* (units / 4). The result is a number, rounded to two decimal places. |
| BR-004  | Calculation | IRC QIP Payment Calculation                       | When the third billing line's service code is '0655', the QIP-adjusted IRC payment rate is calculated using the provider wage index and the 2016 IRC QIP rates.                                                                                                | The calculation uses: 2016-IRC-LS-RATE-Q = 88.85, 2016-IRC-NLS-RATE-Q = 75.30. The formula is: ((88.85 \* provider wage index) + 75.30) \* units. The result is a number, rounded to two decimal places.                     |
| BR-005  | Calculation | GIC QIP Payment Calculation                       | When the fourth billing line's service code is '0656', the QIP-adjusted GIC payment rate is calculated using the provider wage index and the 2016 GIC QIP rates.                                                                                               | The calculation uses: 2016-GIC-LS-RATE-Q = 451.87, 2016-GIC-NLS-RATE-Q = 254.06. The formula is: ((451.87 \* provider wage index) + 254.06) \* units. The result is a number, rounded to two decimal places.                 |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1578" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2016-APPLY-QIP`, the code checks each billing revenue code and, if it matches '0651', computes WRK-PAY-RATE1 using the QIP-adjusted RHC rates and the beneficiary wage index. This is the start of the QIP-specific payment calculation for each billing group.

```cobol
194300 2016-APPLY-QIP.
194400
195100
195200
195300     IF BILL-REV1 = '0651'
195400        COMPUTE WRK-PAY-RATE1 ROUNDED =
195500            ((2016-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
195600                  + 2016-RHC-NLS-RATE-Q) *  BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1588" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code handles '0652' (CHC). If units are between 1 and 31, it uses the RHC QIP rates for the calculation. If units are 32 or more, it switches to a proration formula with CHC QIP rates. This chunk adapts the payment logic based on unit count.

```cobol
196200     IF BILL-REV2 = '0652'
196300        IF BILL-UNITS2 > 0
196400           IF BILL-UNITS2 < 32
196500             COMPUTE WRK-PAY-RATE2 ROUNDED =
196600              ((2016-RHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
196700                  + 2016-RHC-NLS-RATE-Q)
196800           ELSE
196900             COMPUTE WRK-PAY-RATE2 ROUNDED =
197000              (((2016-CHC-LS-RATE-Q * BILL-BENE-WAGE-INDEX)
197100                + 2016-CHC-NLS-RATE-Q) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1601" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if '0655' (IRC) is present, the code calculates WRK-PAY-RATE3 using the QIP IRC rates and the provider wage index. This follows the same pattern as before but uses provider-based adjustments.

```cobol
197800     IF BILL-REV3 = '0655'
197900        COMPUTE WRK-PAY-RATE3 ROUNDED =
198000            ((2016-IRC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
198100                  + 2016-IRC-NLS-RATE-Q) *  BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1609" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if '0656' (GIC) is present, the code computes WRK-PAY-RATE4 using the QIP GIC rates and the provider wage index. At this point, all QIP-adjusted payment rates for the year are calculated and ready for summing.

```cobol
198900     IF BILL-REV4 = '0656'
199000        COMPUTE WRK-PAY-RATE4 ROUNDED =
199100            ((2016-GIC-LS-RATE-Q * BILL-PROV-WAGE-INDEX)
199200                  + 2016-GIC-NLS-RATE-Q) *  BILL-UNITS4.
```

---

</SwmSnippet>

### Calculating Standard Payment Rates (2016)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Which hospice service is billed?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1539:1573"
    node1 -->|"Routine Home Care ('0651')"| node2["Set payment rate: (111.23 × beneficiary
wage index) + 50.66, × units"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1539:1542"
    node1 -->|"Continuous Home Care ('0652')"| node3{"Units > 0?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1546:1554"
    node3 -->|"Yes"| node4{"Units < 32?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1547:1552"
    node4 -->|"Yes"| node5["Set payment rate: (111.23 × beneficiary
wage index) + 50.66"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1549:1551"
    node4 -->|"No"| node6["Set payment rate: (649.17 × beneficiary
wage index + 295.62) ÷ 24 × (units ÷ 4)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1553:1555"
    node1 -->|"Inpatient Respite Care ('0655')"| node7["Set payment rate: (90.64 × provider wage
index) + 76.81, × units"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1561:1564"
    node1 -->|"General Inpatient Care ('0656')"| node8["Set payment rate: (460.94 × provider
wage index) + 259.17, × units"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1570:1573"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the standard payment rates for hospice services in 2016, applying specific formulas based on the type of service billed and the number of units. The calculated rates are used for further payment processing.

| Rule ID | Category    | Rule Name                               | Description                                                                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                                                                         |
| ------- | ----------- | --------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation | Routine Home Care Rate Calculation      | When the billed hospice service is Routine Home Care ('0651'), the payment rate is calculated as (111.23 × beneficiary wage index) + 50.66, multiplied by the number of units.                                                    | Constants: 111.23 (Routine Home Care labor share rate), 50.66 (Routine Home Care non-labor share rate). The beneficiary wage index is used. The result is multiplied by the number of units. Output is a number representing the payment rate for this service.                |
| BR-002  | Calculation | Continuous Home Care Low Units Rate     | When the billed hospice service is Continuous Home Care ('0652') and units are greater than 0 but less than 32, the payment rate is calculated as (111.23 × beneficiary wage index) + 50.66.                                      | Constants: 111.23 (Routine Home Care labor share rate), 50.66 (Routine Home Care non-labor share rate). The beneficiary wage index is used. Output is a number representing the payment rate for this service.                                                                 |
| BR-003  | Calculation | Continuous Home Care High Units Rate    | When the billed hospice service is Continuous Home Care ('0652') and units are 32 or more, the payment rate is calculated as ((649.17 × beneficiary wage index) + 295.62) divided by 24, then multiplied by (units divided by 4). | Constants: 649.17 (Continuous Home Care labor share rate), 295.62 (Continuous Home Care non-labor share rate). The beneficiary wage index is used. The formula divides by 24 and multiplies by (units / 4). Output is a number representing the payment rate for this service. |
| BR-004  | Calculation | Inpatient Respite Care Rate Calculation | When the billed hospice service is Inpatient Respite Care ('0655'), the payment rate is calculated as (90.64 × provider wage index) + 76.81, multiplied by the number of units.                                                   | Constants: 90.64 (Inpatient Respite Care labor share rate), 76.81 (Inpatient Respite Care non-labor share rate). The provider wage index is used. The result is multiplied by the number of units. Output is a number representing the payment rate for this service.          |
| BR-005  | Calculation | General Inpatient Care Rate Calculation | When the billed hospice service is General Inpatient Care ('0656'), the payment rate is calculated as (460.94 × provider wage index) + 259.17, multiplied by the number of units.                                                 | Constants: 460.94 (General Inpatient Care labor share rate), 259.17 (General Inpatient Care non-labor share rate). The provider wage index is used. The result is multiplied by the number of units. Output is a number representing the payment rate for this service.        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1533" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2016-APPLY-NO-QIP`, the code checks each billing revenue code and, if it matches '0651', computes WRK-PAY-RATE1 using the standard RHC rates and the beneficiary wage index. This is the start of the non-QIP payment calculation for each billing group.

```cobol
188100 2016-APPLY-NO-QIP.
188200
188300
188900
189300
189400
189500     IF BILL-REV1 = '0651'
189600        COMPUTE WRK-PAY-RATE1 ROUNDED =
189700     ((2016-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
189800        + 2016-RHC-NLS-RATE)  * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1546" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if '0652' (CHC) is present, the code checks the unit count. For less than 32 units, it uses the RHC rates; for 32 or more, it switches to a proration formula with CHC rates. This mirrors the QIP logic but uses the standard rates.

```cobol
190500     IF BILL-REV2 = '0652'
190600        IF BILL-UNITS2 > 0
190700           IF BILL-UNITS2 < 32
190800             COMPUTE WRK-PAY-RATE2 ROUNDED =
190900             ((2016-RHC-LS-RATE * BILL-BENE-WAGE-INDEX)
191000                  + 2016-RHC-NLS-RATE)
191100           ELSE
191200             COMPUTE WRK-PAY-RATE2 ROUNDED =
191300              (((2016-CHC-LS-RATE *  BILL-BENE-WAGE-INDEX)
191400                  + 2016-CHC-NLS-RATE) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1561" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if '0655' (IRC) is present, the code calculates WRK-PAY-RATE3 using the standard IRC rates and the provider wage index. This is the same structure as the QIP path, just with different constants.

```cobol
192300     IF BILL-REV3 = '0655'
192400        COMPUTE WRK-PAY-RATE3 ROUNDED =
192500            ((2016-IRC-LS-RATE * BILL-PROV-WAGE-INDEX)
192600                  + 2016-IRC-NLS-RATE) *  BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1570" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if '0656' (GIC) is present, the code computes WRK-PAY-RATE4 using the standard GIC rates and the provider wage index. At this point, all standard payment rates for the year are calculated and ready for summing.

```cobol
193500     IF BILL-REV4 = '0656'
193600        COMPUTE WRK-PAY-RATE4 ROUNDED =
193700            ((2016-GIC-LS-RATE * BILL-PROV-WAGE-INDEX)
193800                  + 2016-GIC-NLS-RATE) *  BILL-UNITS4.
```

---

</SwmSnippet>

### Summing and Finalizing 2016 Payment Amounts

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Sum four pay rates to get total bill
payment"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1513:1517"
    node1 --> node2["Assign each pay rate to its
corresponding bill payment field"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1520:1523"
    node2 --> node3["Reset pay rates to zero for next billing
cycle"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1526:1529"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes the payment calculation for a billing cycle by aggregating pay rates, assigning them to output fields, and resetting temporary values.

| Rule ID | Category       | Rule Name                      | Description                                                                                           | Implementation Details                                                                                                                                                                                       |
| ------- | -------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Calculation    | Total payment aggregation      | The total bill payment amount is calculated as the sum of four pay rates for the billing cycle.       | The total payment is the sum of four numeric values. The output field for the total payment is a number with up to 6 digits before the decimal and 2 digits after the decimal (as per the struct: 9(06)V99). |
| BR-002  | Writing Output | Individual payment assignment  | Each pay rate is assigned to its corresponding bill payment field for output.                         | Each pay rate is assigned to a separate output field. Each output field is a number with up to 6 digits before the decimal and 2 digits after the decimal (as per the struct: 9(06)V99).                     |
| BR-003  | Technical Step | Reset pay rates for next cycle | All working pay rate values are reset to zero after processing to prepare for the next billing cycle. | All four working pay rate values are set to zero (numeric zero).                                                                                                                                             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1513" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2016-PROCESS-DATA, the code sums up WRK-PAY-RATE1 through WRK-PAY-RATE4 to get the total payment, moves each working rate to its billing field, and then clears the working rates for the next calculation.

```cobol
186100     COMPUTE BILL-PAY-AMT-TOTAL =
186200             WRK-PAY-RATE1 +
186300             WRK-PAY-RATE2 +
186400             WRK-PAY-RATE3 +
186500             WRK-PAY-RATE4.
186600
186700
186800     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
186900     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
187000     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
187100     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
187200
187300
187400     MOVE ZEROES               TO WRK-PAY-RATE1
187500                                  WRK-PAY-RATE2
187600                                  WRK-PAY-RATE3
187700                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2015 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date (BILL-FROM-DATE) >
2014-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:234:237"
    node1 -->|"After 2014-09-30"| node2["Process billing data using 2015 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:235:236"
    node2 --> node3["Return and end process"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:237:237"
    node1 -->|"On or before 2014-09-30"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether billing data should be processed using 2015 rules based on the billing date.

| Rule ID | Category        | Rule Name                          | Description                                                                                                                     | Implementation Details                                                                                                              |
| ------- | --------------- | ---------------------------------- | ------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2015 billing logic trigger         | If the billing date is after September 30, 2014, process billing data using the 2015 rules.                                     | The cutoff date is September 30, 2014. The billing date is compared as a number in the format CCYYMMDD (century, year, month, day). |
| BR-002  | Decision Making | Pre-2015 billing logic termination | If the billing date is on or before September 30, 2014, do not process billing data using 2015 rules and terminate the process. | The cutoff date is September 30, 2014. The billing date is compared as a number in the format CCYYMMDD (century, year, month, day). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="234" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date falls in the 2015 range and, if so, calls 2015-PROCESS-DATA to apply the correct year's payment rules.

```cobol
039700     IF BILL-FROM-DATE > 20140930
039800        PERFORM 2015-PROCESS-DATA
039900           THRU 2015-EXIT
040000        GOBACK.
```

---

</SwmSnippet>

## Starting 2015 Billing Logic and Data Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billed units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1395:1398"
    node1 -->|"Yes"| node2["Flag claim for review"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1399:1400"
    node1 -->|"No"| node3{"Is quality indicator present ('1')?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1403:1408"
    node3 -->|"Yes"| node4["Calculating Standard Payment Rates (2015)"]
    
    node3 -->|"No"| node4["Calculating Standard Payment Rates (2015)"]
    

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node4 goToHeading "Calculating QIP-Adjusted Payment Rates (2015)"
node4:::HeadingStyle
click node4 goToHeading "Calculating Standard Payment Rates (2015)"
node4:::HeadingStyle
```

This section enforces data integrity for billed units and selects the correct payment calculation logic for 2015 claims based on the quality indicator.

| Rule ID | Category        | Rule Name                                       | Description                                                                                                                             | Implementation Details                                                                                                                                                                  |
| ------- | --------------- | ----------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billed units upper limit                        | If any of the four billed unit counts exceeds 1000, the claim is flagged for review and further processing is stopped for this claim.   | The upper limit for billed units is 1000. If this threshold is exceeded, the error code '10' is set for the claim. No further billing logic is executed for this claim in this context. |
| BR-002  | Decision Making | QIP indicator triggers QIP-adjusted calculation | If the quality indicator is present (set to '1'), the claim is processed using the QIP-adjusted payment calculation logic for 2015.     | The quality indicator is a single-character flag. When set to '1', the QIP-adjusted payment calculation routine is invoked for the claim.                                               |
| BR-003  | Decision Making | No QIP indicator triggers standard calculation  | If the quality indicator is not present (not set to '1'), the claim is processed using the standard payment calculation logic for 2015. | The quality indicator is a single-character flag. When not set to '1', the standard payment calculation routine is invoked for the claim.                                               |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1393" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2015-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits, acting as a hard stop for bad data before any billing logic runs.

```cobol
172700 2015-PROCESS-DATA.
172800
172900     IF BILL-UNITS1 > 1000 OR
173000        BILL-UNITS2 > 1000 OR
173100        BILL-UNITS3 > 1000 OR
173200        BILL-UNITS4 > 1000
173300        MOVE '10'              TO BILL-RTC
173400        GO TO 2015-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1403" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks the QIP indicator. If it's set, it runs the QIP-specific routine; otherwise, it runs the standard path. This switches the logic to the right rate set for the billing scenario.

```cobol
173700     IF BILL-QIP-IND = '1'
173800        PERFORM 2015-APPLY-QIP
173900           THRU 2015-QIP-EXIT
174000     ELSE
174100        PERFORM 2015-APPLY-NO-QIP
174200           THRU 2015-NO-QIP-EXIT.
```

---

</SwmSnippet>

### Calculating QIP-Adjusted Payment Rates (2015)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is billing line 0651 present?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1469:1471"
    node1 -->|"Yes"| node2["Calculate payment for 0651: (107.34 ×
beneficiary wage index + 48.88) × units1"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1470:1471"
    node1 -->|"No"| node3
    node2 --> node3
    node3{"Is billing line 0652 present?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1473:1481"
    node3 -->|"Yes"| node4{"Are units2 > 0?"}
    node3 -->|"No"| node7
    node4 -->|"Yes"| node5{"Are units2 < 32?"}
    node4 -->|"No"| node7
    node5 -->|"Yes"| node6["Calculate payment for 0652: (107.34 ×
beneficiary wage index + 48.88) × units2"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1476:1478"
    node5 -->|"No"| node8["Calculate payment for 0652: ((626.42 ×
beneficiary wage index + 285.27) ÷ 24) ×
(units2 ÷ 4)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1479:1481"
    node6 --> node7
    node8 --> node7
    node7{"Is billing line 0655 present?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1483:1485"
    node7 -->|"Yes"| node9["Calculate payment for 0655: (87.46 ×
provider wage index + 74.12) × units3"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1484:1485"
    node7 -->|"No"| node10
    node9 --> node10
    node10{"Is billing line 0656 present?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1487:1489"
    node10 -->|"Yes"| node11["Calculate payment for 0656: (444.79 ×
provider wage index + 250.09) × units4"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:1488:1489"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates QIP-adjusted payment rates for specific billing lines in hospice claims for 2015, using formulas that incorporate wage indices and fixed constants. The logic adapts based on the presence of billing lines and the number of units for each line.

| Rule ID | Category    | Rule Name                         | Description                                                                                                                                                                                    | Implementation Details                                                                                                                                                                                                          |
| ------- | ----------- | --------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | QIP payment for 0651              | When billing line 0651 is present, the payment rate is calculated as (107.34 × beneficiary wage index + 48.88) multiplied by the number of units for that line.                                | The formula uses the constants 107.34 and 48.88. The beneficiary wage index is used. The result is multiplied by the number of units for billing line 0651. The output is a number representing the payment rate for this line. |
| BR-002  | Calculation | QIP payment for 0652 (1-31 units) | When billing line 0652 is present and units are between 1 and 31, the payment rate is calculated as (107.34 × beneficiary wage index + 48.88) multiplied by the number of units for that line. | The formula uses the constants 107.34 and 48.88. The beneficiary wage index is used. The result is multiplied by the number of units for billing line 0652. The output is a number representing the payment rate for this line. |
| BR-003  | Calculation | QIP payment for 0652 (32+ units)  | When billing line 0652 is present and units are 32 or more, the payment rate is calculated as ((626.42 × beneficiary wage index + 285.27) ÷ 24) multiplied by (units ÷ 4).                     | The formula uses the constants 626.42 and 285.27, divides by 24, and multiplies by units divided by 4. The beneficiary wage index is used. The output is a number representing the payment rate for this line.                  |
| BR-004  | Calculation | QIP payment for 0655              | When billing line 0655 is present, the payment rate is calculated as (87.46 × provider wage index + 74.12) multiplied by the number of units for that line.                                    | The formula uses the constants 87.46 and 74.12. The provider wage index is used. The result is multiplied by the number of units for billing line 0655. The output is a number representing the payment rate for this line.     |
| BR-005  | Calculation | QIP payment for 0656              | When billing line 0656 is present, the payment rate is calculated as (444.79 × provider wage index + 250.09) multiplied by the number of units for that line.                                  | The formula uses the constants 444.79 and 250.09. The provider wage index is used. The result is multiplied by the number of units for billing line 0656. The output is a number representing the payment rate for this line.   |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1465" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2015-APPLY-QIP`, the code checks each billing revenue code and, if it matches '0651', computes WRK-PAY-RATE1 using the QIP-adjusted rates and the beneficiary wage index. This is the start of the QIP-specific payment calculation for each billing group.

```cobol
180400 2015-APPLY-QIP.
180500
180600
181200
181300     IF BILL-REV1 = '0651'
181400        COMPUTE WRK-PAY-RATE1 ROUNDED =
181500          ((107.34 * BILL-BENE-WAGE-INDEX) + 48.88) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1473" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code handles '0652' (CHC). If units are between 1 and 31, it uses the RHC QIP rates for the calculation. If units are 32 or more, it switches to a proration formula with CHC QIP rates. This chunk adapts the payment logic based on unit count.

```cobol
181700     IF BILL-REV2 = '0652'
181800        IF BILL-UNITS2 > 0
181900           IF BILL-UNITS2 < 32
182000             COMPUTE WRK-PAY-RATE2 ROUNDED =
182100               ((107.34 * BILL-BENE-WAGE-INDEX) + 48.88)
182200           ELSE
182300             COMPUTE WRK-PAY-RATE2 ROUNDED =
182400               (((626.42 * BILL-BENE-WAGE-INDEX)
182500                      + 285.27) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1483" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if '0655' (IRC) is present, the code calculates WRK-PAY-RATE3 using the QIP IRC rates and the provider wage index. This follows the same pattern as before but uses provider-based adjustments.

```cobol
182700     IF BILL-REV3 = '0655'
182800        COMPUTE WRK-PAY-RATE3 ROUNDED =
182900          ((87.46 * BILL-PROV-WAGE-INDEX) + 74.12) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1487" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if '0656' (GIC) is present, the code computes WRK-PAY-RATE4 using the QIP GIC rates and the provider wage index. At this point, all QIP-adjusted payment rates for the year are calculated and ready for summing.

```cobol
183100     IF BILL-REV4 = '0656'
183200        COMPUTE WRK-PAY-RATE4 ROUNDED =
183300        ((444.79 * BILL-PROV-WAGE-INDEX) + 250.09) * BILL-UNITS4.
```

---

</SwmSnippet>

### Calculating Standard Payment Rates (2015)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node0["Start: For each billing line, check
revenue code"]
    click node0 openCode "hospr210/HOSPR210-stripped.cbl:1430:1434"
    node0 --> node1{"Is revenue code 0651?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1434:1436"
    node1 -->|"Yes"| node2["Calculate: (109.48 × beneficiary wage
index + 49.86) × units1"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1435:1436"
    node0 --> node3{"Is revenue code 0652?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1439:1447"
    node3 -->|"Yes"| node4{"Are units2 > 0?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1440:1441"
    node4 -->|"Yes"| node5{"Are units2 < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1441:1446"
    node5 -->|"Yes"| node6["Calculate: (109.48 × beneficiary wage
index + 49.86) × units2"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1442:1443"
    node5 -->|"No"| node7["Calculate: ((638.94 × beneficiary wage
index + 290.97) ÷ 24) × (units2 ÷ 4)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1445:1447"
    node0 --> node8{"Is revenue code 0655?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1450:1452"
    node8 -->|"Yes"| node9["Calculate: (89.21 × provider wage index
+ 75.60) × units3"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1451:1452"
    node0 --> node10{"Is revenue code 0656?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1457:1459"
    node10 -->|"Yes"| node11["Calculate: (453.68 × provider wage index
+ 255.09) × units4"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:1458:1459"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the standard payment rates for hospice billing lines in 2015, based on revenue codes and wage indices. It applies distinct formulas for each code and unit scenario.

| Rule ID | Category    | Rule Name                                              | Description                                                                                                                                                                        | Implementation Details                                                                                                                                                                                  |
| ------- | ----------- | ------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Routine home care payment rate                         | When the billing line revenue code is '0651', the payment rate is calculated as (109.48 × beneficiary wage index + 49.86) × units1.                                                | The constants used are 109.48 and 49.86. The beneficiary wage index is a decimal number. The unit count is a whole number. The output is a rounded number representing the payment rate.                |
| BR-002  | Calculation | Routine home care payment rate (low units)             | When the billing line revenue code is '0652' and units2 are greater than 0 and less than 32, the payment rate is calculated as (109.48 × beneficiary wage index + 49.86) × units2. | The constants used are 109.48 and 49.86. The beneficiary wage index is a decimal number. The unit count is a whole number less than 32. The output is a rounded number representing the payment rate.   |
| BR-003  | Calculation | Routine home care payment rate (high units, proration) | When the billing line revenue code is '0652' and units2 are 32 or more, the payment rate is calculated as ((638.94 × beneficiary wage index + 290.97) ÷ 24) × (units2 ÷ 4).        | The constants used are 638.94 and 290.97. The beneficiary wage index is a decimal number. The unit count is a whole number 32 or greater. The output is a rounded number representing the payment rate. |
| BR-004  | Calculation | Inpatient respite care payment rate                    | When the billing line revenue code is '0655', the payment rate is calculated as (89.21 × provider wage index + 75.60) × units3.                                                    | The constants used are 89.21 and 75.60. The provider wage index is a decimal number. The unit count is a whole number. The output is a rounded number representing the payment rate.                    |
| BR-005  | Calculation | General inpatient care payment rate                    | When the billing line revenue code is '0656', the payment rate is calculated as (453.68 × provider wage index + 255.09) × units4.                                                  | The constants used are 453.68 and 255.09. The provider wage index is a decimal number. The unit count is a whole number. The output is a rounded number representing the payment rate.                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1430" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2015-APPLY-NO-QIP`, the code checks each billing revenue code and, if it matches '0651', computes WRK-PAY-RATE1 using the standard rates and the beneficiary wage index. This is the start of the non-QIP payment calculation for each billing group.

```cobol
176400 2015-APPLY-NO-QIP.
176500
177100
177200
177300     IF BILL-REV1 = '0651'
177400        COMPUTE WRK-PAY-RATE1 ROUNDED =
177500         ((109.48 * BILL-BENE-WAGE-INDEX) + 49.86) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1439" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if '0652' (CHC) is present, the code checks the unit count. For less than 32 units, it uses the RHC rates; for 32 or more, it switches to a proration formula with CHC rates. This mirrors the QIP logic but uses the standard rates.

```cobol
177800     IF BILL-REV2 = '0652'
177900        IF BILL-UNITS2 > 0
178000           IF BILL-UNITS2 < 32
178100             COMPUTE WRK-PAY-RATE2 ROUNDED =
178200               ((109.48 * BILL-BENE-WAGE-INDEX) + 49.86)
178300           ELSE
178400             COMPUTE WRK-PAY-RATE2 ROUNDED =
178500               (((638.94 * BILL-BENE-WAGE-INDEX)
178600                      + 290.97) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1450" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if '0655' (IRC) is present, the code calculates WRK-PAY-RATE3 using the standard IRC rates and the provider wage index. This is the same structure as the QIP path, just with different constants.

```cobol
178900     IF BILL-REV3 = '0655'
179000        COMPUTE WRK-PAY-RATE3 ROUNDED =
179100          ((89.21 * BILL-PROV-WAGE-INDEX) + 75.60) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1457" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if '0656' (GIC) is present, the code computes WRK-PAY-RATE4 using the standard GIC rates and the provider wage index. At this point, all standard payment rates for the year are calculated and ready for summing.

```cobol
179600     IF BILL-REV4 = '0656'
179700        COMPUTE WRK-PAY-RATE4 ROUNDED =
179800         ((453.68 * BILL-PROV-WAGE-INDEX) + 255.09) * BILL-UNITS4.
```

---

</SwmSnippet>

### Summing and Finalizing 2015 Payment Amounts

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate total bill payment amount by
summing pay rate 1, pay rate 2, pay rate
3, and pay rate 4"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1410:1414"
    node1 --> node2["Assign pay rate 1 to bill payment amount
1, pay rate 2 to bill payment amount 2,
pay rate 3 to bill payment amount 3, pay
rate 4 to bill payment amount 4"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1417:1420"
    node2 --> node3["Reset all pay rates to zero for next
calculation cycle"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1423:1426"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes the payment calculation for a billing cycle by summing pay rates, assigning them to output fields, and resetting the working values.

| Rule ID | Category       | Rule Name                      | Description                                                                                           | Implementation Details                                                                                                                                                                 |
| ------- | -------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | Total payment summing          | The total bill payment amount is calculated as the sum of four pay rate values for the billing cycle. | The total is the sum of four numbers. The output field for the total payment is not explicitly defined in the struct excerpt, but the calculation is performed on four working values. |
| BR-002  | Writing Output | Individual payment assignment  | Each pay rate value is assigned to its corresponding bill payment amount field for the billing cycle. | There are four output fields: BILL-PAY-AMT1, BILL-PAY-AMT2, BILL-PAY-AMT3, BILL-PAY-AMT4. Each is a number with 6 integer digits and 2 decimal digits (as per PIC 9(06)V99).           |
| BR-003  | Technical Step | Reset pay rates for next cycle | All pay rate values are reset to zero after the billing cycle's payment calculation is finalized.     | All four pay rate values are set to zero, preparing for the next calculation cycle.                                                                                                    |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1410" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2015-PROCESS-DATA, the code sums up WRK-PAY-RATE1 through WRK-PAY-RATE4 to get the total payment, moves each working rate to its billing field, and then clears the working rates for the next calculation.

```cobol
174400     COMPUTE BILL-PAY-AMT-TOTAL =
174500             WRK-PAY-RATE1 +
174600             WRK-PAY-RATE2 +
174700             WRK-PAY-RATE3 +
174800             WRK-PAY-RATE4.
174900
175000
175100     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
175200     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
175300     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
175400     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
175500
175600
175700     MOVE ZEROES               TO WRK-PAY-RATE1
175800                                  WRK-PAY-RATE2
175900                                  WRK-PAY-RATE3
176000                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2014 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill's from date after 2013-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:241:241"
    node1 -->|"Yes"| node2["Process billing data using 2014 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:242:243"
    node2 --> node3["End process"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:244:244"
    node1 -->|"No"| node3["End process"]
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a bill should be processed using the 2014 billing rules based on the bill's 'from date'. It acts as a gatekeeper, directing bills to the appropriate processing logic depending on the date.

| Rule ID | Category        | Rule Name                | Description                                                                                   | Implementation Details                                                                                                                                       |
| ------- | --------------- | ------------------------ | --------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2014 billing eligibility | Bills with a 'from date' after September 30, 2013 are processed using the 2014 billing rules. | The cutoff date is 20130930 (September 30, 2013). The 'from date' is treated as a numeric value for comparison. No other fields are considered in this rule. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="241" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date falls in the 2014 range and, if so, calls 2014-PROCESS-DATA to apply the correct year's payment rules.

```cobol
040700     IF BILL-FROM-DATE > 20130930
040800        PERFORM 2014-PROCESS-DATA
040900           THRU 2014-EXIT
041000        GOBACK.
```

---

</SwmSnippet>

## Starting 2014 Billing Logic and Data Validation

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billed units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1292:1295"
    node1 -->|"Yes"| node4["Set special return code and exit"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1296:1297"
    node1 -->|"No"| node2{"Is quality indicator present?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1300:1305"
    node2 -->|"Yes"| node5["Calculating QIP-Adjusted Payment Rates (2014)"]
    
    node2 -->|"No"| node6["Calculating Standard Payment Rates for 2014"]
    
    node5 --> node3["Calculate and reset payment"]
    node6 --> node3["Calculate and reset payment"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1307:1323"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
click node5 goToHeading "Calculating QIP-Adjusted Payment Rates (2014)"
node5:::HeadingStyle
click node6 goToHeading "Calculating Standard Payment Rates for 2014"
node6:::HeadingStyle
```

This section governs the initial validation and branching logic for 2014 billing data, ensuring data integrity and selecting the appropriate payment calculation method based on business rules.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                 | Implementation Details                                                                                                       |
| ------- | --------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billed Units Maximum Threshold | If any billed units for the four billing groups exceed 1000, set a special return code and halt further processing for this billing record. | The maximum allowed value for each billed unit count is 1000. If this threshold is exceeded, the return code is set to '10'. |
| BR-002  | Decision Making | QIP-Adjusted Payment Selection | If the quality indicator is present, use the QIP-adjusted payment calculation method for this billing record.                               | The quality indicator is a single-character flag. When set to '1', it triggers the QIP-adjusted payment calculation.         |
| BR-003  | Decision Making | Standard Payment Selection     | If the quality indicator is not present, use the standard payment calculation method for this billing record.                               | The quality indicator is a single-character flag. When not set to '1', the standard payment calculation is used.             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1290" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2014-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits, acting as a hard stop for bad data before any billing logic runs.

```cobol
161400 2014-PROCESS-DATA.
161500
161600     IF BILL-UNITS1 > 1000 OR
161700        BILL-UNITS2 > 1000 OR
161800        BILL-UNITS3 > 1000 OR
161900        BILL-UNITS4 > 1000
162000        MOVE '10'              TO BILL-RTC
162100        GO TO 2014-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1300" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code checks the QIP indicator. If it's set, it runs the QIP-specific routine; otherwise, it runs the standard path. This switches the logic to the right rate set for the billing scenario.

```cobol
162400     IF BILL-QIP-IND = '1'
162500        PERFORM 2014-APPLY-QIP
162600           THRU 2014-QIP-EXIT
162700     ELSE
162800        PERFORM 2014-APPLY-NO-QIP
162900           THRU 2014-NO-QIP-EXIT.
```

---

</SwmSnippet>

### Calculating QIP-Adjusted Payment Rates (2014)

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    start["Start: For each billing line, check
revenue code"]
    click start openCode "hospr210/HOSPR210-stripped.cbl:1365:1388"
    
    node1{"Is revenue code 1 '0651'?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1368:1370"
    node1 -->|"Yes"| node2["Compute payment for line 1: (105.12 ×
beneficiary wage index + 47.87) × units"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1369:1370"
    node1 -->|"No"| dummy1[ ]
    
    node3{"Is revenue code 2 '0652'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1372:1380"
    node3 -->|"Yes"| node4{"Are units for line 2 > 0?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1373:1374"
    node4 -->|"Yes"| node5{"Are units for line 2 < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1374:1377"
    node5 -->|"Yes"| node6["Compute payment for line 2: (105.12 ×
beneficiary wage index + 47.87) × units"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1375:1376"
    node5 -->|"No"| node7["Compute payment for line 2: ((613.49 ×
beneficiary wage index + 279.38) ÷ 24) ×
(units ÷ 4)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1378:1380"
    node4 -->|"No"| dummy2[ ]
    node3 -->|"No"| dummy2
    
    node8{"Is revenue code 3 '0655'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1382:1384"
    node8 -->|"Yes"| node9["Compute payment for line 3: (85.66 ×
provider wage index + 72.58) × units"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1383:1384"
    node8 -->|"No"| dummy3[ ]
    
    node10{"Is revenue code 4 '0656'?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1386:1388"
    node10 -->|"Yes"| node11["Compute payment for line 4: (435.61 ×
provider wage index + 244.93) × units"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:1387:1388"
    node10 -->|"No"| dummy4[ ]
    
    start --> node1
    start --> node3
    start --> node8
    start --> node10
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates QIP-adjusted payment rates for hospice billing lines in 2014, applying specific formulas based on revenue codes and unit counts. The main product role is to ensure accurate, rules-based payment rate calculation for each eligible billing line.

| Rule ID | Category    | Rule Name                                 | Description                                                                                                                                                                                                  | Implementation Details                                                                                                                                                                                                                                                                          |
| ------- | ----------- | ----------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | QIP Routine Home Care Payment             | If the first billing line has revenue code '0651', the payment rate is calculated as (105.12 × beneficiary wage index + 47.87) × units for that line.                                                        | The formula uses the constants 105.12 and 47.87. The beneficiary wage index is multiplied by 105.12, then 47.87 is added, and the result is multiplied by the number of units for the line. The output is a numeric payment rate, rounded as specified in the code.                             |
| BR-002  | Calculation | QIP Continuous Home Care Standard Payment | If the second billing line has revenue code '0652' and the number of units is between 1 and 31 inclusive, the payment rate is calculated as (105.12 × beneficiary wage index + 47.87) × units for that line. | The formula uses the constants 105.12 and 47.87. The beneficiary wage index is multiplied by 105.12, then 47.87 is added, and the result is multiplied by the number of units for the line. The output is a numeric payment rate, rounded as specified in the code.                             |
| BR-003  | Calculation | QIP Continuous Home Care Prorated Payment | If the second billing line has revenue code '0652' and the number of units is 32 or more, the payment rate is calculated as ((613.49 × beneficiary wage index + 279.38) ÷ 24) × (units ÷ 4) for that line.   | The formula uses the constants 613.49 and 279.38. The beneficiary wage index is multiplied by 613.49, then 279.38 is added, the sum is divided by 24, and the result is multiplied by the number of units divided by 4. The output is a numeric payment rate, rounded as specified in the code. |
| BR-004  | Calculation | QIP Inpatient Respite Care Payment        | If the third billing line has revenue code '0655', the payment rate is calculated as (85.66 × provider wage index + 72.58) × units for that line.                                                            | The formula uses the constants 85.66 and 72.58. The provider wage index is multiplied by 85.66, then 72.58 is added, and the result is multiplied by the number of units for the line. The output is a numeric payment rate, rounded as specified in the code.                                  |
| BR-005  | Calculation | QIP General Inpatient Care Payment        | If the fourth billing line has revenue code '0656', the payment rate is calculated as (435.61 × provider wage index + 244.93) × units for that line.                                                         | The formula uses the constants 435.61 and 244.93. The provider wage index is multiplied by 435.61, then 244.93 is added, and the result is multiplied by the number of units for the line. The output is a numeric payment rate, rounded as specified in the code.                              |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1365" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2014-APPLY-QIP`, the code checks each billing revenue code and, if it matches '0651', computes WRK-PAY-RATE1 using the QIP-adjusted rates and the beneficiary wage index. This is the start of the QIP-specific payment calculation for each billing group.

```cobol
169400 2014-APPLY-QIP.
169500
170100
170200     IF BILL-REV1 = '0651'
170300        COMPUTE WRK-PAY-RATE1 ROUNDED =
170400          ((105.12 * BILL-BENE-WAGE-INDEX) + 47.87) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1372" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, the code handles '0652' (CHC). If units are between 1 and 31, it uses the RHC QIP rates for the calculation. If units are 32 or more, it switches to a proration formula with CHC QIP rates. This chunk adapts the payment logic based on unit count.

```cobol
170600     IF BILL-REV2 = '0652'
170700        IF BILL-UNITS2 > 0
170800           IF BILL-UNITS2 < 32
170900             COMPUTE WRK-PAY-RATE2 ROUNDED =
171000               ((105.12 * BILL-BENE-WAGE-INDEX) + 47.87)
171100           ELSE
171200             COMPUTE WRK-PAY-RATE2 ROUNDED =
171300               (((613.49 * BILL-BENE-WAGE-INDEX)
171400                      + 279.38) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1382" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if '0655' (IRC) is present, the code calculates WRK-PAY-RATE3 using the QIP IRC rates and the provider wage index. This follows the same pattern as before but uses provider-based adjustments.

```cobol
171600     IF BILL-REV3 = '0655'
171700        COMPUTE WRK-PAY-RATE3 ROUNDED =
171800          ((85.66 * BILL-PROV-WAGE-INDEX) + 72.58) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1386" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if '0656' (GIC) is present, the code computes WRK-PAY-RATE4 using the QIP GIC rates and the provider wage index. At this point, all QIP-adjusted payment rates for the year are calculated and ready for summing.

```cobol
172000     IF BILL-REV4 = '0656'
172100        COMPUTE WRK-PAY-RATE4 ROUNDED =
172200         ((435.61 * BILL-PROV-WAGE-INDEX) + 244.93) * BILL-UNITS4.
```

---

</SwmSnippet>

### Calculating Standard Payment Rates for 2014

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment rate calculation"] --> node2{"Which billing code is present?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1327:1331"
    node2 -->|"'0651'"| node3["Calculate payment rate for '0651'
(formula: (107.23 * beneficiary wage
index + 48.83) * units)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1331:1333"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1331:1333"
    node2 -->|"'0652'"| node4{"Are units > 0 and < 32?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1339:1341"
    node4 -->|"Yes"| node5["Calculate payment rate for '0652' (<32
units) (formula: (107.23 * beneficiary
wage index + 48.83) * units)"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1341:1342"
    node4 -->|"No"| node6["Calculate payment rate for '0652' (>=32
units) (formula: ((625.80 * beneficiary
wage index + 284.98) / 24) * (units /
4))"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1343:1346"
    node2 -->|"'0655'"| node7["Calculate payment rate for '0655'
(formula: (87.38 * provider wage index +
74.04) * units)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1351:1352"
    node2 -->|"'0656'"| node8["Calculate payment rate for '0656'
(formula: (444.35 * provider wage index
+ 249.84) * units)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1358:1359"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates the standard payment rates for each billing group for the year 2014, applying specific formulas based on the billing code and unit count.

| Rule ID | Category    | Rule Name                                           | Description                                                                                                                                                                                                                          | Implementation Details                                                                                                |
| ------- | ----------- | --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation | Standard Payment Rate for 0651                      | When the billing code is '0651', the payment rate is calculated as ((107.23 \* beneficiary wage index) + 48.83) multiplied by the number of units. The result is rounded.                                                            | The constants used are 107.23 and 48.83. The output is a rounded number representing the payment rate for the group.  |
| BR-002  | Calculation | Standard Payment Rate for 0652 (Less Than 32 Units) | When the billing code is '0652' and the number of units is greater than 0 and less than 32, the payment rate is calculated as ((107.23 \* beneficiary wage index) + 48.83) multiplied by the number of units. The result is rounded. | The constants used are 107.23 and 48.83. The output is a rounded number representing the payment rate for the group.  |
| BR-003  | Calculation | Standard Payment Rate for 0652 (32 or More Units)   | When the billing code is '0652' and the number of units is 32 or more, the payment rate is calculated as (((625.80 \* beneficiary wage index) + 284.98) / 24) multiplied by (units / 4). The result is rounded.                      | The constants used are 625.80 and 284.98. The output is a rounded number representing the payment rate for the group. |
| BR-004  | Calculation | Standard Payment Rate for 0655                      | When the billing code is '0655', the payment rate is calculated as ((87.38 \* provider wage index) + 74.04) multiplied by the number of units. The result is rounded.                                                                | The constants used are 87.38 and 74.04. The output is a rounded number representing the payment rate for the group.   |
| BR-005  | Calculation | Standard Payment Rate for 0656                      | When the billing code is '0656', the payment rate is calculated as ((444.35 \* provider wage index) + 249.84) multiplied by the number of units. The result is rounded.                                                              | The constants used are 444.35 and 249.84. The output is a rounded number representing the payment rate for the group. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1327" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2014-APPLY-NO-QIP`, the code starts by checking if BILL-REV1 is '0651' and, if so, calculates WRK-PAY-RATE1 using the beneficiary wage index and a fixed formula. This is the first step in computing the standard (non-QIP) payment rates for each billing group, and sets up the rest of the rate calculations for this billing year.

```cobol
165100 2014-APPLY-NO-QIP.
165200
165800
165900
166000     IF BILL-REV1 = '0651'
166100        COMPUTE WRK-PAY-RATE1 ROUNDED =
166200         ((107.23 * BILL-BENE-WAGE-INDEX) + 48.83) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1338" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next the code checks if BILL-REV2 is '0652' and then branches based on the unit count. For less than 32 units, it uses the same style of formula as before. For 32 or more, it switches to a proration formula, so the payment rate reflects the higher volume. This keeps the calculation consistent with how bulk services are billed.

```cobol
166700     IF BILL-REV2 = '0652'
166800        IF BILL-UNITS2 > 0
166900           IF BILL-UNITS2 < 32
167000             COMPUTE WRK-PAY-RATE2 ROUNDED =
167100               ((107.23 * BILL-BENE-WAGE-INDEX) + 48.83)
167200           ELSE
167300             COMPUTE WRK-PAY-RATE2 ROUNDED =
167400               (((625.80 * BILL-BENE-WAGE-INDEX)
167500                      + 284.98) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1350" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here the code handles IRC billing (BILL-REV3 = '0655'). It calculates WRK-PAY-RATE3 using the provider wage index and the number of units, following the same pattern as the previous rate calculations but with provider-based adjustment.

```cobol
167900     IF BILL-REV3 = '0655'
168000        COMPUTE WRK-PAY-RATE3 ROUNDED =
168100         ((87.38 * BILL-PROV-WAGE-INDEX) + 74.04) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1357" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, if BILL-REV4 is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and the number of units. This wraps up the set of payment rate calculations for all possible billing groups in this year.

```cobol
168600     IF BILL-REV4 = '0656'
168700        COMPUTE WRK-PAY-RATE4 ROUNDED =
168800       ((444.35 * BILL-PROV-WAGE-INDEX) + 249.84) * BILL-UNITS4.
```

---

</SwmSnippet>

### Finalizing and Storing 2014 Payment Results

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Calculate BILL-PAY-AMT-TOTAL as sum of
WRK-PAY-RATE1 to WRK-PAY-RATE4"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1307:1311"
    node1 --> node2["Assign WRK-PAY-RATE1 to BILL-PAY-AMT1,
WRK-PAY-RATE2 to BILL-PAY-AMT2,
WRK-PAY-RATE3 to BILL-PAY-AMT3,
WRK-PAY-RATE4 to BILL-PAY-AMT4"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1314:1317"
    node2 --> node3["Reset WRK-PAY-RATE1 to WRK-PAY-RATE4 to
zero"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1320:1323"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section finalizes payment calculations for four services, stores the results in billing fields, and resets working values for future processing.

| Rule ID | Category       | Rule Name                     | Description                                                                                                                 | Implementation Details                                                                                                     |
| ------- | -------------- | ----------------------------- | --------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Calculation    | Total payment calculation     | The total payment amount is calculated as the sum of the four individual service payment rates.                             | The total payment is stored as a number. Each individual payment rate is summed to produce the total.                      |
| BR-002  | Writing Output | Individual payment assignment | Each individual service payment rate is assigned to its corresponding billing field for output.                             | Each billing field (BILL-PAY-AMT1 to BILL-PAY-AMT4) is formatted as a number with up to six digits and two decimal places. |
| BR-003  | Technical Step | Reset working payment rates   | After storing payment results, all working payment rates are reset to zero to prevent carryover into subsequent processing. | All working payment rates are set to zero. This prevents unintended accumulation in future runs.                           |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1307" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in 2014-PROCESS-DATA, the code sums up all four working pay rates to get the total payment, moves each rate into its own billing field, and then clears the working rates. This makes sure each service's payment is tracked separately and avoids leftover values in the next run.

```cobol
163100     COMPUTE BILL-PAY-AMT-TOTAL =
163200             WRK-PAY-RATE1 +
163300             WRK-PAY-RATE2 +
163400             WRK-PAY-RATE3 +
163500             WRK-PAY-RATE4.
163600
163700
163800     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
163900     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
164000     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
164100     MOVE WRK-PAY-RATE4        TO  BILL-PAY-AMT4.
164200
164300
164400     MOVE ZEROES               TO WRK-PAY-RATE1
164500                                  WRK-PAY-RATE2
164600                                  WRK-PAY-RATE3
164700                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2013 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date > 2012-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:247:247"
    node1 -->|"Yes"| node2["Process billing data with 2013 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:248:249"
    node2 --> node3["Finish billing process"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:250:250"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2013 billing rules based on the billing date, ensuring claims are processed with the correct logic for their period.

| Rule ID | Category        | Rule Name                | Description                                                                                               | Implementation Details                                                                                                               |
| ------- | --------------- | ------------------------ | --------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2013 Billing Rule Switch | If the billing date is after September 30, 2012, the 2013 billing rules are applied to process the claim. | The threshold date is 20120930, representing September 30, 2012. The billing date is compared as a numeric value in CCYYMMDD format. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="247" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2013 range and, if so, calls the 2013 billing logic. This ensures the right set of rules and rates are used for claims from that year.

```cobol
041600     IF BILL-FROM-DATE > 20120930
041700        PERFORM 2013-PROCESS-DATA
041800           THRU 2013-EXIT
041900        GOBACK.
```

---

</SwmSnippet>

## Calculating 2013 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any bill units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1240:1245"
    node1 -->|"Yes"| node2["Set special code and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1244:1245"
    node1 -->|"No"| node3{"Is revenue code 0652 and units > 0?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1252:1253"
    node3 -->|"No"| node4["Calculate payment for lines 1, 3, 4"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1248:1268"
    node3 -->|"Yes"| node5{"Are units < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1254:1255"
    node5 -->|"Yes"| node6["Calculate payment for line 2 (formula 1)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1255:1257"
    node5 -->|"No"| node7["Calculate payment for line 2 (formula 2)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1258:1260"
    node6 --> node8["Calculate total payment"]
    node7 --> node8
    node4 --> node8
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1270:1274"
    node8 --> node9["Store payment amounts and reset rates"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1276:1285"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates payment rates for hospice billing lines for 2013, applying specific formulas based on revenue code and unit count, and enforces validation for excessive units.

| Rule ID | Category        | Rule Name                                           | Description                                                                                                                                                                    | Implementation Details                                                                                                                                                                                                                            |
| ------- | --------------- | --------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Excessive units validation                          | If any billing line has more than 1000 units, set a special return code and skip payment calculation for this record.                                                          | The threshold for excessive units is 1000. The special return code is '10'. No payment calculation is performed if this rule is triggered.                                                                                                        |
| BR-002  | Calculation     | Routine home care payment calculation               | For revenue code 0651, calculate the payment amount using the beneficiary wage index and the formula: ((105.44 × wage index) + 48.01) × units.                                 | The formula uses constants 105.44 and 48.01. The wage index is the beneficiary wage index. The result is multiplied by the unit count for line 1. The output is a number representing the payment amount for this line.                           |
| BR-003  | Calculation     | Continuous home care payment calculation (standard) | For revenue code 0652 with units greater than 0 and less than 32, calculate payment using the beneficiary wage index and the formula: ((105.44 × wage index) + 48.01) × units. | The formula uses constants 105.44 and 48.01. The wage index is the beneficiary wage index. The result is multiplied by the unit count for line 2. The output is a number representing the payment amount for this line.                           |
| BR-004  | Calculation     | Continuous home care payment calculation (prorated) | For revenue code 0652 with units of 32 or more, calculate payment using the proration formula: (((615.34 × wage index) + 280.22) ÷ 24) × (units ÷ 4).                          | The formula uses constants 615.34 and 280.22, divides by 24, and multiplies by (units ÷ 4). The wage index is the beneficiary wage index. The output is a number representing the payment amount for this line.                                   |
| BR-005  | Calculation     | Inpatient respite care payment calculation          | For revenue code 0655, calculate the payment amount using the provider wage index and the formula: ((85.92 × wage index) + 72.80) × units.                                     | The formula uses constants 85.92 and 72.80. The wage index is the provider wage index. The result is multiplied by the unit count for line 3. The output is a number representing the payment amount for this line.                               |
| BR-006  | Calculation     | General inpatient care payment calculation          | For revenue code 0656, calculate the payment amount using the provider wage index and the formula: ((436.93 × wage index) + 245.66) × units.                                   | The formula uses constants 436.93 and 245.66. The wage index is the provider wage index. The result is multiplied by the unit count for line 4. The output is a number representing the payment amount for this line.                             |
| BR-007  | Calculation     | Total payment calculation                           | Sum the payment amounts for all four billing lines to determine the total payment amount for the record.                                                                       | The total payment is the sum of the four calculated payment amounts. The output is a number representing the total payment for the record.                                                                                                        |
| BR-008  | Writing Output  | Store and reset payment amounts                     | Store each calculated payment amount in its corresponding output field and reset all working payment rate fields to zero after processing.                                     | Each payment amount is stored in its respective output field for the billing line. All working payment rate fields are reset to zero to avoid carryover to subsequent records. The output fields are numeric and correspond to each billing line. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1239" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2013-PROCESS-DATA`, the function starts by checking if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
155800 2013-PROCESS-DATA.
155900     IF BILL-UNITS1 > 1000 OR
156000        BILL-UNITS2 > 1000 OR
156100        BILL-UNITS3 > 1000 OR
156200        BILL-UNITS4 > 1000
156300        MOVE '10' TO BILL-RTC
156400        GO TO 2013-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1248" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks if BILL-REV1 is '0651' and, if so, calculates WRK-PAY-RATE1 using the beneficiary wage index and the set constants for 2013. This is the main payment calculation for that revenue code.

```cobol
156900     IF BILL-REV1 = '0651'
157000        COMPUTE WRK-PAY-RATE1 ROUNDED =
157100          ((105.44 * BILL-BENE-WAGE-INDEX) + 48.01) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1252" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next the code checks if BILL-REV2 is '0652' and then branches based on the unit count. For less than 32 units, it uses the same formula as WRK-PAY-RATE1. For 32 or more, it switches to a proration formula, so the payment reflects the higher volume.

```cobol
157300     IF BILL-REV2 = '0652'
157400        IF BILL-UNITS2 > 0
157500           IF BILL-UNITS2 < 32
157600             COMPUTE WRK-PAY-RATE2 ROUNDED =
157700               ((105.44 * BILL-BENE-WAGE-INDEX) + 48.01)
157800           ELSE
157900             COMPUTE WRK-PAY-RATE2 ROUNDED =
158000               (((615.34 * BILL-BENE-WAGE-INDEX)
158100                      + 280.22) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1262" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then the code checks if BILL-REV3 is '0655' and, if so, calculates WRK-PAY-RATE3 using the provider wage index and the set constants. This covers the IRC payment for the billing line.

```cobol
158300     IF BILL-REV3 = '0655'
158400        COMPUTE WRK-PAY-RATE3 ROUNDED =
158500          ((85.92 * BILL-PROV-WAGE-INDEX) + 72.80) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1266" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After that, if BILL-REV4 is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and the set constants. This handles the GIC payment for the billing group.

```cobol
158700     IF BILL-REV4 = '0656'
158800        COMPUTE WRK-PAY-RATE4 ROUNDED =
158900         ((436.93 * BILL-PROV-WAGE-INDEX) + 245.66) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1270" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

At the end of 2013-PROCESS-DATA, the code sums up all four working pay rates for the total, moves each to its own billing field, and then clears the working rates. This keeps the breakdown by service and avoids leftover values in the next run.

```cobol
159100     COMPUTE BILL-PAY-AMT-TOTAL =
159200             WRK-PAY-RATE1 +
159300             WRK-PAY-RATE2 +
159400             WRK-PAY-RATE3 +
159500             WRK-PAY-RATE4.
159600
159700     MOVE WRK-PAY-RATE1        TO  BILL-PAY-AMT1.
159800     MOVE WRK-PAY-RATE2        TO  BILL-PAY-AMT2.
159900     MOVE WRK-PAY-RATE3        TO  BILL-PAY-AMT3.
160000     MOVE WRK-PAY-RATE4        TO BILL-PAY-AMT4.
160100
160200
160300     MOVE ZEROES               TO WRK-PAY-RATE1
160400                                  WRK-PAY-RATE2
160500                                  WRK-PAY-RATE3
160600                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2012 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill from date after 2011-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:253:253"
    node1 -->|"Yes"| node2["Process billing data using 2012 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:254:255"
    node2 --> node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:256:256"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether billing data should be processed using the 2012 billing rules based on the bill-from-date. It ensures that payment calculations are aligned with the correct year's rules.

| Rule ID | Category        | Rule Name                | Description                                                                                        | Implementation Details                                                                                                 |
| ------- | --------------- | ------------------------ | -------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2012 billing rule cutoff | If the bill-from-date is after September 30, 2011, billing data is processed using the 2012 rules. | The cutoff date is 20110930. The bill-from-date is a numeric value in the format CCYYMMDD (century, year, month, day). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="253" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2012 range and, if so, calls the 2012 billing logic. This keeps the payment calculations aligned with the right year's rules.

```cobol
042500     IF BILL-FROM-DATE  > 20110930
042600        PERFORM 2012-PROCESS-DATA
042700           THRU 2012-EXIT
042800        GOBACK.
```

---

</SwmSnippet>

## Calculating 2012 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"] --> node2{"Any billing units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1188:1188"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1189:1192"
    node2 -->|"Yes"| node3["Set special code and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1193:1194"
    node2 -->|"No"| node4["Check revenue codes and calculate
payments"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1197:1217"
    subgraph group2["Group 2 payment calculation"]
        node4 --> node5{"Is group 2 revenue code '0652'?"}
        click node5 openCode "hospr210/HOSPR210-stripped.cbl:1201:1202"
        node5 -->|"Yes"| node6{"Is group 2 units < 32?"}
        click node6 openCode "hospr210/HOSPR210-stripped.cbl:1203:1203"
        node6 -->|"Yes"| node7["Calculate payment for group 2 (low
units)"]
        click node7 openCode "hospr210/HOSPR210-stripped.cbl:1204:1205"
        node6 -->|"No"| node8["Calculate payment for group 2 (high
units)"]
        click node8 openCode "hospr210/HOSPR210-stripped.cbl:1207:1209"
    end
    node4 --> node9{"Is group 1 revenue code '0651'?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1197:1197"
    node9 -->|"Yes"| node10["Calculate payment for group 1"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1198:1199"
    node4 --> node11{"Is group 3 revenue code '0655'?"}
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:1211:1211"
    node11 -->|"Yes"| node12["Calculate payment for group 3"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:1212:1213"
    node4 --> node13{"Is group 4 revenue code '0656'?"}
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:1215:1215"
    node13 -->|"Yes"| node14["Calculate payment for group 4"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:1216:1217"
    node4 --> node15["Aggregate payment rates"]
    click node15 openCode "hospr210/HOSPR210-stripped.cbl:1219:1223"
    node15 --> node16["Assign payments to output fields"]
    click node16 openCode "hospr210/HOSPR210-stripped.cbl:1225:1228"
    node16 --> node17["Reset payment rates to zero"]
    click node17 openCode "hospr210/HOSPR210-stripped.cbl:1231:1234"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates hospice payment rates for 2012 based on billing units, revenue codes, and wage indices. It applies specific formulas for each group and handles records with excessive units by blocking payment calculation.

| Rule ID | Category        | Rule Name                       | Description                                                                                                                                                                                                                                                    | Implementation Details                                                                                                                                  |
| ------- | --------------- | ------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Excessive units block           | If any billing units for groups 1-4 exceed 1000, the record is flagged with a special return code and no payment calculation is performed.                                                                                                                     | The return code assigned is '10'. No payment amounts are calculated or assigned for records meeting this condition.                                     |
| BR-002  | Calculation     | Group 1 payment calculation     | For group 1, if the revenue code is '0651', payment is calculated as ((103.77 × beneficiary wage index) + 47.26) × billing units for group 1.                                                                                                                  | Constants used: 103.77 and 47.26. Output is a number assigned to the payment amount field for group 1.                                                  |
| BR-003  | Calculation     | Group 2 payment calculation     | For group 2, if the revenue code is '0652' and units are less than 32, payment is calculated as ((103.77 × beneficiary wage index) + 47.26). For 32 or more units, payment is calculated as (((605.65 × beneficiary wage index) + 275.81) / 24) × (units / 4). | Constants used: 103.77, 47.26, 605.65, 275.81, divisor 24, multiplier (units / 4). Output is a number assigned to the payment amount field for group 2. |
| BR-004  | Calculation     | Group 3 payment calculation     | For group 3, if the revenue code is '0655', payment is calculated as ((84.56 × provider wage index) + 71.66) × billing units for group 3.                                                                                                                      | Constants used: 84.56 and 71.66. Output is a number assigned to the payment amount field for group 3.                                                   |
| BR-005  | Calculation     | Group 4 payment calculation     | For group 4, if the revenue code is '0656', payment is calculated as ((430.04 × provider wage index) + 241.80) × billing units for group 4.                                                                                                                    | Constants used: 430.04 and 241.80. Output is a number assigned to the payment amount field for group 4.                                                 |
| BR-006  | Calculation     | Total payment aggregation       | The total payment amount is calculated as the sum of the payment rates for groups 1-4.                                                                                                                                                                         | Output is a number assigned to the total payment amount field. The sum includes all four group payment rates.                                           |
| BR-007  | Writing Output  | Assign group payments to output | Each group payment rate is assigned to its corresponding output field for reporting.                                                                                                                                                                           | Output fields are numeric and correspond to each group. Assignment is direct from working payment rates to output fields.                               |
| BR-008  | Technical Step  | Reset payment rates             | After payment calculation and assignment, all working payment rate variables are reset to zero to prevent carryover between records.                                                                                                                           | All working payment rate variables are set to zero. This prevents incorrect aggregation in subsequent records.                                          |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1188" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2012-PROCESS-DATA`, the function starts by checking if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
150200 2012-PROCESS-DATA.
150300     IF BILL-UNITS1 > 1000 OR
150400        BILL-UNITS2 > 1000 OR
150500        BILL-UNITS3 > 1000 OR
150600        BILL-UNITS4 > 1000
150700        MOVE '10' TO BILL-RTC
150800        GO TO 2012-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1197" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks if BILL-REV1 is '0651' and, if so, calculates WRK-PAY-RATE1 using the beneficiary wage index and the set constants for 2012. This is the main payment calculation for that revenue code.

```cobol
151300     IF BILL-REV1 = '0651'
151400        COMPUTE WRK-PAY-RATE1 ROUNDED =
151500         ((103.77 * BILL-BENE-WAGE-INDEX) + 47.26) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1201" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next the code checks if BILL-REV2 is '0652' and then branches based on the unit count. For less than 32 units, it uses the same formula as WRK-PAY-RATE1. For 32 or more, it switches to a proration formula, so the payment reflects the higher volume.

```cobol
151700     IF BILL-REV2 = '0652'
151800        IF BILL-UNITS2 > 0
151900           IF BILL-UNITS2 < 32
152000             COMPUTE WRK-PAY-RATE2 ROUNDED =
152100               ((103.77 * BILL-BENE-WAGE-INDEX) + 47.26)
152200           ELSE
152300             COMPUTE WRK-PAY-RATE2 ROUNDED =
152400               (((605.65 * BILL-BENE-WAGE-INDEX)
152500                      + 275.81) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1211" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then the code checks if BILL-REV3 is '0655' and, if so, calculates WRK-PAY-RATE3 using the provider wage index and the set constants. This covers the IRC payment for the billing line.

```cobol
152700     IF BILL-REV3 = '0655'
152800        COMPUTE WRK-PAY-RATE3 ROUNDED =
152900         ((84.56 * BILL-PROV-WAGE-INDEX) + 71.66) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1215" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After that, if BILL-REV4 is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and the set constants. This handles the GIC payment for the billing group.

```cobol
153100     IF BILL-REV4 = '0656'
153200        COMPUTE WRK-PAY-RATE4 ROUNDED =
153300         ((430.04 * BILL-PROV-WAGE-INDEX) + 241.80) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1219" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

At the end of 2012-PROCESS-DATA, the code sums up all four working pay rates for the total, moves each to its own billing field, and then clears the working rates. This keeps the breakdown by service and avoids leftover values in the next run.

```cobol
153500     COMPUTE BILL-PAY-AMT-TOTAL =
153600             WRK-PAY-RATE1 +
153700             WRK-PAY-RATE2 +
153800             WRK-PAY-RATE3 +
153900             WRK-PAY-RATE4.
154000
154100     MOVE WRK-PAY-RATE1        TO BILL-PAY-AMT1.
154200     MOVE WRK-PAY-RATE2        TO BILL-PAY-AMT2.
154300     MOVE WRK-PAY-RATE3        TO BILL-PAY-AMT3.
154400     MOVE WRK-PAY-RATE4        TO BILL-PAY-AMT4.
154500
154600
154700     MOVE ZEROES               TO WRK-PAY-RATE1
154800                                  WRK-PAY-RATE2
154900                                  WRK-PAY-RATE3
155000                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2011 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date > 20100930?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:259:259"
    node1 -->|"Yes"| node2["Process billing data using 2011 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:260:261"
    node2 --> node3["Complete operation"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:262:262"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether billing data should be processed using the 2011 billing rules based on the bill date.

| Rule ID | Category        | Rule Name           | Description                                                                                  | Implementation Details                                                                                                    |
| ------- | --------------- | ------------------- | -------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2011 billing cutoff | Billing data is processed using the 2011 rules if the bill date is after September 30, 2010. | The cutoff date is 20100930. The bill date is compared as a number. No specific output format is defined in this section. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="259" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2011 range and, if so, calls the 2011 billing logic. This keeps the payment calculations aligned with the right year's rules.

```cobol
043400     IF BILL-FROM-DATE  > 20100930
043500        PERFORM 2011-PROCESS-DATA
043600           THRU 2011-EXIT
043700        GOBACK.
```

---

</SwmSnippet>

## Calculating 2011 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billing units (1-4) > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1138:1141"
    node1 -->|"Yes"| node2["Set rejection code and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1142:1143"
    node1 -->|"No"| node3["Calculate payment for line 1 if revenue
code = '0651'"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1146:1148"
    node1 -->|"No"| node4["Calculate payment for line 2 if revenue
code = '0652' and units2 > 0"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1150:1152"
    node4 --> node5{"Units2 < 32?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:1152:1152"
    node5 -->|"Yes"| node6["Use formula 1 for line 2"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:1153:1155"
    node5 -->|"No"| node7["Use formula 2 for line 2"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:1156:1158"
    node1 -->|"No"| node8["Calculate payment for line 3 if revenue
code = '0655'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:1160:1162"
    node1 -->|"No"| node9["Calculate payment for line 4 if revenue
code = '0656'"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:1164:1166"
    node3 --> node10["Aggregate and assign payment amounts"]
    node6 --> node10
    node7 --> node10
    node8 --> node10
    node9 --> node10
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:1168:1183"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rates for hospice billing records for the year 2011, applying specific formulas and validation rules based on the revenue code and unit counts.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                                                                                                                                                                          | Implementation Details                                                                                                                                                                  |
| ------- | --------------- | ------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing unit upper limit       | If any billing unit count for lines 1-4 exceeds 1000, the record is rejected and no payment is calculated.                                                                                                                                                                                                           | The upper limit for billing units is 1000 for each line. If exceeded, a rejection code of '10' is set and no further processing occurs.                                                 |
| BR-002  | Calculation     | Routine home care payment      | If the revenue code for line 1 is '0651', the payment is calculated as ((100.75 × beneficiary wage index) + 45.88) × units for line 1.                                                                                                                                                                               | The formula uses constants 100.75 and 45.88, and multiplies by the beneficiary wage index and the unit count for line 1. The result is rounded.                                         |
| BR-003  | Calculation     | Continuous home care payment   | If the revenue code for line 2 is '0652' and units for line 2 are greater than 0, the payment is calculated using one of two formulas: for units less than 32, use ((100.75 × beneficiary wage index) + 45.88) × units; for units 32 or more, use (((588.01 × beneficiary wage index) + 267.78) / 24) × (units / 4). | For units < 32: constants 100.75 and 45.88 are used. For units >= 32: constants 588.01 and 267.78 are used, divided by 24, and multiplied by units divided by 4. The result is rounded. |
| BR-004  | Calculation     | Inpatient respite care payment | If the revenue code for line 3 is '0655', the payment is calculated as ((82.10 × provider wage index) + 69.57) × units for line 3.                                                                                                                                                                                   | The formula uses constants 82.10 and 69.57, and multiplies by the provider wage index and the unit count for line 3. The result is rounded.                                             |
| BR-005  | Calculation     | General inpatient care payment | If the revenue code for line 4 is '0656', the payment is calculated as ((417.52 × provider wage index) + 234.75) × units for line 4.                                                                                                                                                                                 | The formula uses constants 417.52 and 234.75, and multiplies by the provider wage index and the unit count for line 4. The result is rounded.                                           |
| BR-006  | Writing Output  | Aggregate and assign payments  | The total payment amount is calculated as the sum of the payment amounts for lines 1-4. Each line's payment is assigned to its respective output field, and the working payment rates are reset to zero after assignment.                                                                                            | The total payment is the sum of the four line payments. Each payment is output as a number with two decimal places. After assignment, the working payment rates are cleared to zero.    |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1137" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2011-PROCESS-DATA`, the function starts by checking if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
144600 2011-PROCESS-DATA.
144700     IF BILL-UNITS1 > 1000 OR
144800        BILL-UNITS2 > 1000 OR
144900        BILL-UNITS3 > 1000 OR
145000        BILL-UNITS4 > 1000
145100        MOVE '10' TO BILL-RTC
145200        GO TO 2011-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1146" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks if BILL-REV1 is '0651' and, if so, calculates WRK-PAY-RATE1 using the beneficiary wage index and the set constants for 2011. This is the main payment calculation for that revenue code.

```cobol
145700     IF BILL-REV1 = '0651'
145800        COMPUTE WRK-PAY-RATE1 ROUNDED =
145900         ((100.75 * BILL-BENE-WAGE-INDEX) + 45.88) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1150" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next the code checks if BILL-REV2 is '0652' and then branches based on the unit count. For less than 32 units, it uses the same formula as WRK-PAY-RATE1. For 32 or more, it switches to a proration formula, so the payment reflects the higher volume.

```cobol
146100     IF BILL-REV2 = '0652'
146200        IF BILL-UNITS2 > 0
146300           IF BILL-UNITS2 < 32
146400             COMPUTE WRK-PAY-RATE2 ROUNDED =
146500               ((100.75 * BILL-BENE-WAGE-INDEX) + 45.88)
146600           ELSE
146700             COMPUTE WRK-PAY-RATE2 ROUNDED =
146800               (((588.01 * BILL-BENE-WAGE-INDEX)
146900                      + 267.78) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1160" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then the code checks if BILL-REV3 is '0655' and, if so, calculates WRK-PAY-RATE3 using the provider wage index and the set constants. This covers the IRC payment for the billing line.

```cobol
147100     IF BILL-REV3 = '0655'
147200        COMPUTE WRK-PAY-RATE3 ROUNDED =
147300         ((82.10 * BILL-PROV-WAGE-INDEX) + 69.57) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1164" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After that, if BILL-REV4 is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and the set constants. This handles the GIC payment for the billing group.

```cobol
147500     IF BILL-REV4 = '0656'
147600        COMPUTE WRK-PAY-RATE4 ROUNDED =
147700         ((417.52 * BILL-PROV-WAGE-INDEX) + 234.75) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1168" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

At the end of 2011-PROCESS-DATA, the code sums up all four working pay rates for the total, moves each to its own billing field, and then clears the working rates. This keeps the breakdown by service and avoids leftover values in the next run.

```cobol
147900     COMPUTE BILL-PAY-AMT-TOTAL =
148000             WRK-PAY-RATE1 +
148100             WRK-PAY-RATE2 +
148200             WRK-PAY-RATE3 +
148300             WRK-PAY-RATE4.
148400
148500     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
148600     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
148700     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
148800     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
148900
149000
149100     MOVE ZEROES TO WRK-PAY-RATE1
149200                     WRK-PAY-RATE2
149300                     WRK-PAY-RATE3
149400                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2010 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE after 2009-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:265:265"
    node1 -->|"Yes"| node2["Process billing data using 2010 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:266:267"
    node2 --> node3["End program"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:268:268"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2010 billing rules based on the billing date. It ensures that billing calculations are aligned with the correct year's rules by invoking the appropriate processing logic.

| Rule ID | Category        | Rule Name                    | Description                                                                                                 | Implementation Details                                                                                                                                                     |
| ------- | --------------- | ---------------------------- | ----------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2010 billing rule cutoff     | If the billing date is after September 30, 2009, process the billing data using the 2010 billing rules.     | The cutoff date is 20090930. The billing date is an 8-digit number in the format CCYYMMDD. If the condition is met, the 2010 billing process is invoked.                   |
| BR-002  | Decision Making | Pre-2010 billing termination | If the billing date is not after September 30, 2009, do not process billing data and terminate the program. | The cutoff date is 20090930. The billing date is an 8-digit number in the format CCYYMMDD. If the condition is not met, the program terminates without further processing. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="265" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is in the 2010 range and, if so, calls the 2010 billing logic. This keeps the payment calculations aligned with the right year's rules.

```cobol
044300     IF BILL-FROM-DATE  > 20090930
044400        PERFORM 2010-PROCESS-DATA
044500           THRU 2010-EXIT
044600        GOBACK.
```

---

</SwmSnippet>

## Calculating 2010 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any BILL-UNITS1-4 > 1000?"}
    node1 -->|"Yes"| node2["Set special code and exit"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1088:1093"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1092:1093"
    node1 -->|"No"| node3["Calculate payments for lines 1-4 based
on revenue codes and units"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1096:1116"
    node3 --> node4["Aggregate payments and reset rates"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:1118:1133"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and calculation of 2010 payment rates for billing records, applying specific business formulas based on revenue codes and unit counts, and aggregating results for output.

| Rule ID | Category        | Rule Name                                  | Description                                                                                                                                                                                                                                                                                                                                      | Implementation Details                                                                                                                                                                                  |
| ------- | --------------- | ------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing unit upper limit validation        | If any billing unit count for lines 1-4 exceeds 1000, set a special return code ('10') and skip further processing for that record.                                                                                                                                                                                                              | The special return code is '10'. No payment calculations are performed if this rule is triggered.                                                                                                       |
| BR-002  | Calculation     | Routine home care payment calculation      | For billing line 1, if the revenue code is '0651', calculate the payment as ((98.19 × beneficiary wage index) + 44.72) × units for line 1, rounded to the nearest cent.                                                                                                                                                                          | The formula uses constants 98.19 and 44.72. The beneficiary wage index is applied. The result is rounded to the nearest cent and multiplied by the unit count for line 1.                               |
| BR-003  | Calculation     | Continuous home care payment calculation   | For billing line 2, if the revenue code is '0652' and units are greater than 0 but less than 32, calculate the payment as ((98.19 × beneficiary wage index) + 44.72), rounded to the nearest cent. If units are 32 or more, calculate payment as (((573.11 × beneficiary wage index) + 260.99) / 24) × (units / 4), rounded to the nearest cent. | For units < 32, use constants 98.19 and 44.72. For units ≥ 32, use constants 573.11 and 260.99, divide by 24, and multiply by (units / 4). All results are rounded to the nearest cent.                 |
| BR-004  | Calculation     | Inpatient respite care payment calculation | For billing line 3, if the revenue code is '0655', calculate the payment as ((80.02 × provider wage index) + 67.81) × units for line 3, rounded to the nearest cent.                                                                                                                                                                             | The formula uses constants 80.02 and 67.81. The provider wage index is applied. The result is rounded to the nearest cent and multiplied by the unit count for line 3.                                  |
| BR-005  | Calculation     | General inpatient care payment calculation | For billing line 4, if the revenue code is '0656', calculate the payment as ((406.94 × provider wage index) + 228.80) × units for line 4, rounded to the nearest cent.                                                                                                                                                                           | The formula uses constants 406.94 and 228.80. The provider wage index is applied. The result is rounded to the nearest cent and multiplied by the unit count for line 4.                                |
| BR-006  | Writing Output  | Total payment aggregation and output       | Aggregate the calculated payment rates for lines 1-4 to determine the total payment amount for the billing record. Each line's payment is also moved to its respective output field.                                                                                                                                                             | The total payment is the sum of the four calculated payment rates. Each payment rate is output as a separate field. The total and individual payments are formatted as numbers with two decimal places. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1087" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2010-PROCESS-DATA`, the function starts by checking if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
139100 2010-PROCESS-DATA.
139200     IF BILL-UNITS1 > 1000 OR
139300        BILL-UNITS2 > 1000 OR
139400        BILL-UNITS3 > 1000 OR
139500        BILL-UNITS4 > 1000
139600        MOVE '10' TO BILL-RTC
139700        GO TO 2010-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1096" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the validation, the code checks if BILL-REV1 is '0651' and, if so, calculates WRK-PAY-RATE1 using the beneficiary wage index and the set constants for 2010. This is the main payment calculation for that revenue code.

```cobol
140200     IF BILL-REV1 = '0651'
140300        COMPUTE WRK-PAY-RATE1 ROUNDED =
140400          ((98.19 * BILL-BENE-WAGE-INDEX) + 44.72) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1100" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next the code checks if BILL-REV2 is '0652' and then branches based on the unit count. For less than 32 units, it uses the same formula as WRK-PAY-RATE1. For 32 or more, it switches to a proration formula, so the payment reflects the higher volume.

```cobol
140600     IF BILL-REV2 = '0652'
140700        IF BILL-UNITS2 > 0
140800           IF BILL-UNITS2 < 32
140900             COMPUTE WRK-PAY-RATE2 ROUNDED =
141000               ((98.19 * BILL-BENE-WAGE-INDEX) + 44.72)
141100           ELSE
141200             COMPUTE WRK-PAY-RATE2 ROUNDED =
141300               (((573.11 * BILL-BENE-WAGE-INDEX)
141400                      + 260.99) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1110" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Here, if the third revenue code is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index and a fixed constant, then multiplies by the units. This plugs the IRC payment into the running total for this billing line before moving on to the next group.

```cobol
141600     IF BILL-REV3 = '0655'
141700        COMPUTE WRK-PAY-RATE3 ROUNDED =
141800         ((80.02 * BILL-PROV-WAGE-INDEX) + 67.81) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1114" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the fourth revenue code is '0656', the code calculates WRK-PAY-RATE4 using a formula with the provider wage index and a fixed constant, then multiplies by the units. This adds the GIC payment to the running total for this billing line.

```cobol
142000     IF BILL-REV4 = '0656'
142100        COMPUTE WRK-PAY-RATE4 ROUNDED =
142200         ((406.94 * BILL-PROV-WAGE-INDEX) + 228.80) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1118" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code sums up all four work pay rates for the total payment, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
142400     COMPUTE BILL-PAY-AMT-TOTAL =
142500             WRK-PAY-RATE1 +
142600             WRK-PAY-RATE2 +
142700             WRK-PAY-RATE3 +
142800             WRK-PAY-RATE4.
142900
143000     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
143100     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
143200     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
143300     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
143400
143500
143600     MOVE ZEROES TO WRK-PAY-RATE1
143700                     WRK-PAY-RATE2
143800                     WRK-PAY-RATE3
143900                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2009 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is the bill's from date
(BILL-FROM-DATE) after 2008-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:271:271"
    node1 -->|"Yes"| node2["Process billing data using 2009 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:272:273"
    node2 --> node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:274:274"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2009 billing rules based on the bill's from date. It ensures that billing data is processed according to the correct set of rules for the relevant time period.

| Rule ID | Category        | Rule Name                 | Description                                                                                                 | Implementation Details                                                                                                                                                                                 |
| ------- | --------------- | ------------------------- | ----------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2009 billing rules switch | If the bill's from date is after September 30, 2008, process the billing data using the 2009 billing rules. | The date threshold is 20080930, representing September 30, 2008. The date is compared as an 8-digit number in the format CCYYMMDD. No other date formats or thresholds are considered in this section. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="271" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after September 2008. If so, it calls the next year's processing routine to make sure the right payment formulas and rules are used for that time period.

```cobol
045200     IF BILL-FROM-DATE  > 20080930
045300        PERFORM 2009-PROCESS-DATA
045400           THRU 2009-EXIT
045500        GOBACK.
```

---

</SwmSnippet>

## Applying 2009 Payment Formulas

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billing units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:1038:1041"
    node1 -->|"Yes"| node2["Set special return code and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:1042:1043"
    node1 -->|"No"| node3["Calculate payment amounts for billing
lines"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:1046:1066"
    subgraph calc1["Calculate payments for each billing line"]
        node3 --> node4{"Is billing line 1 revenue code '0651'?"}
        click node4 openCode "hospr210/HOSPR210-stripped.cbl:1046:1048"
        node4 -->|"Yes"| node5["Calculate payment for line 1"]
        click node5 openCode "hospr210/HOSPR210-stripped.cbl:1047:1048"
        node3 --> node6{"Is billing line 2 revenue code '0652'?"}
        click node6 openCode "hospr210/HOSPR210-stripped.cbl:1050:1058"
        node6 -->|"Yes"| node7{"Is units2 < 32?"}
        click node7 openCode "hospr210/HOSPR210-stripped.cbl:1051:1052"
        node7 -->|"Yes"| node8["Calculate payment for line 2 (method 1)"]
        click node8 openCode "hospr210/HOSPR210-stripped.cbl:1053:1054"
        node7 -->|"No"| node9["Calculate payment for line 2 (method 2)"]
        click node9 openCode "hospr210/HOSPR210-stripped.cbl:1056:1058"
        node3 --> node10{"Is billing line 3 revenue code '0655'?"}
        click node10 openCode "hospr210/HOSPR210-stripped.cbl:1060:1062"
        node10 -->|"Yes"| node11["Calculate payment for line 3"]
        click node11 openCode "hospr210/HOSPR210-stripped.cbl:1061:1062"
        node3 --> node12{"Is billing line 4 revenue code '0656'?"}
        click node12 openCode "hospr210/HOSPR210-stripped.cbl:1064:1066"
        node12 -->|"Yes"| node13["Calculate payment for line 4"]
        click node13 openCode "hospr210/HOSPR210-stripped.cbl:1065:1066"
    end
    node3 --> node14["Aggregate payments, assign to output
fields, and reset intermediate rates"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:1068:1083"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates hospice payment amounts for billing lines using 2009 formulas, applying validation and tiered logic based on revenue codes and unit counts.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                                                                                                                                                          | Implementation Details                                                                                                                                                                                               |
| ------- | --------------- | ------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing unit limit validation                    | If any billing line units exceed 1000, the record is flagged with a special return code and no payment calculations are performed.                                                                                                                                                   | Return code is set to '10'. No payment fields are calculated or assigned. The output format for the return code is a string of length 2.                                                                             |
| BR-002  | Calculation     | Payment calculation for revenue code 0651        | If the first billing line's revenue code is '0651', payment is calculated as ((96.17 × beneficiary wage index) + 43.80) × units.                                                                                                                                                     | Constants used: 96.17 and 43.80. Output is a number rounded to two decimal places, assigned to the payment field for billing line 1.                                                                                 |
| BR-003  | Calculation     | Tiered payment calculation for revenue code 0652 | If the second billing line's revenue code is '0652' and units are present, payment is calculated using one of two formulas: under 32 units uses ((96.17 × beneficiary wage index) + 43.80), 32 or more units uses (((561.32 × beneficiary wage index) + 255.62) / 24) × (units / 4). | Constants used: 96.17, 43.80, 561.32, 255.62, 24. Output is a number rounded to two decimal places, assigned to the payment field for billing line 2.                                                                |
| BR-004  | Calculation     | Payment calculation for revenue code 0655        | If the third billing line's revenue code is '0655', payment is calculated as ((78.37 × provider wage index) + 66.42) × units.                                                                                                                                                        | Constants used: 78.37 and 66.42. Output is a number rounded to two decimal places, assigned to the payment field for billing line 3.                                                                                 |
| BR-005  | Calculation     | Payment calculation for revenue code 0656        | If the fourth billing line's revenue code is '0656', payment is calculated as ((398.56 × provider wage index) + 224.10) × units.                                                                                                                                                     | Constants used: 398.56 and 224.10. Output is a number rounded to two decimal places, assigned to the payment field for billing line 4.                                                                               |
| BR-006  | Writing Output  | Aggregate and assign payments                    | The total payment amount is calculated as the sum of all four billing line payments, and each payment is assigned to its respective output field. Intermediate calculation variables are reset to zero after assignment.                                                             | Output fields: total payment (number, rounded to two decimal places), individual payment fields for each billing line (number, rounded to two decimal places). Intermediate calculation variables are reset to zero. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1037" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2009-PROCESS-DATA`, the code starts by checking if any billing units are over 1000. If so, it flags the record and exits right away, blocking any further calculations for obviously bad data.

```cobol
133500 2009-PROCESS-DATA.
133600     IF BILL-UNITS1 > 1000 OR
133700        BILL-UNITS2 > 1000 OR
133800        BILL-UNITS3 > 1000 OR
133900        BILL-UNITS4 > 1000
134000        MOVE '10' TO BILL-RTC
134100        GO TO 2009-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1046" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the first revenue code is '0651', the code calculates WRK-PAY-RATE1 using the beneficiary wage index and a fixed constant, then multiplies by the units. This sets up the main payment for that billing group.

```cobol
134600     IF BILL-REV1 = '0651'
134700        COMPUTE WRK-PAY-RATE1 ROUNDED =
134800          ((96.17 * BILL-BENE-WAGE-INDEX) + 43.80) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1050" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After that, if the second revenue code is '0652' and there are units, the code picks the formula based on the unit count: under 32 uses the same style as the first group, 32 or more switches to a proration formula. This handles the tiered payment logic for CHC billing.

```cobol
135000     IF BILL-REV2 = '0652'
135100        IF BILL-UNITS2 > 0
135200           IF BILL-UNITS2 < 32
135300             COMPUTE WRK-PAY-RATE2 ROUNDED =
135400               ((96.17 * BILL-BENE-WAGE-INDEX) + 43.80)
135500           ELSE
135600             COMPUTE WRK-PAY-RATE2 ROUNDED =
135700               (((561.32 * BILL-BENE-WAGE-INDEX)
135800                      + 255.62) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1060" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if the third revenue code is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index and a fixed constant, then multiplies by the units. This adds the IRC payment to the running total.

```cobol
136000     IF BILL-REV3 = '0655'
136100        COMPUTE WRK-PAY-RATE3 ROUNDED =
136200         ((78.37 * BILL-PROV-WAGE-INDEX) + 66.42) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1064" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the fourth revenue code is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and a higher set of constants, then multiplies by the units. This covers the GIC payment for the billing line.

```cobol
136400     IF BILL-REV4 = '0656'
136500        COMPUTE WRK-PAY-RATE4 ROUNDED =
136600        ((398.56 * BILL-PROV-WAGE-INDEX) + 224.10) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1068" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code sums up all four work pay rates for the total payment, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
136800     COMPUTE BILL-PAY-AMT-TOTAL =
136900             WRK-PAY-RATE1 +
137000             WRK-PAY-RATE2 +
137100             WRK-PAY-RATE3 +
137200             WRK-PAY-RATE4.
137300
137400     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
137500     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
137600     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
137700     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
137800
137900
138000     MOVE ZEROES TO WRK-PAY-RATE1
138100                     WRK-PAY-RATE2
138200                     WRK-PAY-RATE3
138300                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2008 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date after September 30, 2007?"}
    node1 -->|"Yes"| node2["Process billing data using 2008 rules"]
    node2 --> node3["End operation"]
    node1 -->|"No"| node3["End operation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:277:277"
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:278:279"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:280:280"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2008 billing rules based on the billing date. It ensures that billing data is processed according to the correct set of rules for the relevant time period.

| Rule ID | Category        | Rule Name                 | Description                                                                                             | Implementation Details                                                                                           |
| ------- | --------------- | ------------------------- | ------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2008 Billing Rule Cutover | If the billing date is after September 30, 2007, process the billing data using the 2008 billing rules. | The cutoff date is 20070930 (September 30, 2007). The billing date is in the format CCYYMMDD as a numeric value. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="277" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after September 2007. If so, it calls the next year's processing routine to make sure the right payment formulas and rules are used for that time period.

```cobol
046100     IF BILL-FROM-DATE  > 20070930
046200        PERFORM 2008-PROCESS-DATA
046300           THRU 2008-EXIT
046400        GOBACK.
```

---

</SwmSnippet>

## Applying 2008 Payment Formulas

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node2{"Are any units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:988:991"
    node2 -->|"Yes"| node3["Flag excessive units and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:992:993"
    node2 -->|"No"| node4["Check and calculate payment for each
billing line"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:996:1016"
    
    subgraph lineChecks["For each billing line (1-4)"]
      node4 --> node5{"Service type for line 1 is '0651'?"}
      click node5 openCode "hospr210/HOSPR210-stripped.cbl:996:998"
      node5 -->|"Yes"| node6["Calculate payment for line 1 using wage
index"]
      click node6 openCode "hospr210/HOSPR210-stripped.cbl:997:998"
      node5 -->|"No"| node7["No payment calculation for line 1"]
      click node7 openCode "hospr210/HOSPR210-stripped.cbl:996:998"

      node4 --> node8{"Service type for line 2 is '0652'?"}
      click node8 openCode "hospr210/HOSPR210-stripped.cbl:1000:1008"
      node8 -->|"Yes"| node9{"Units for line 2 > 0?"}
      click node9 openCode "hospr210/HOSPR210-stripped.cbl:1001:1002"
      node9 -->|"Yes"| node10{"Units for line 2 < 32?"}
      click node10 openCode "hospr210/HOSPR210-stripped.cbl:1002:1003"
      node10 -->|"Yes"| node11["Calculate payment for line 2 (formula A)"]
      click node11 openCode "hospr210/HOSPR210-stripped.cbl:1003:1005"
      node10 -->|"No"| node12["Calculate payment for line 2 (formula B)"]
      click node12 openCode "hospr210/HOSPR210-stripped.cbl:1006:1008"
      node9 -->|"No"| node13["No payment calculation for line 2"]
      click node13 openCode "hospr210/HOSPR210-stripped.cbl:1001:1002"
      node8 -->|"No"| node14["No payment calculation for line 2"]
      click node14 openCode "hospr210/HOSPR210-stripped.cbl:1000:1008"

      node4 --> node15{"Service type for line 3 is '0655'?"}
      click node15 openCode "hospr210/HOSPR210-stripped.cbl:1010:1012"
      node15 -->|"Yes"| node16["Calculate payment for line 3"]
      click node16 openCode "hospr210/HOSPR210-stripped.cbl:1011:1012"
      node15 -->|"No"| node17["No payment calculation for line 3"]
      click node17 openCode "hospr210/HOSPR210-stripped.cbl:1010:1012"

      node4 --> node18{"Service type for line 4 is '0656'?"}
      click node18 openCode "hospr210/HOSPR210-stripped.cbl:1014:1016"
      node18 -->|"Yes"| node19["Calculate payment for line 4"]
      click node19 openCode "hospr210/HOSPR210-stripped.cbl:1015:1016"
      node18 -->|"No"| node20["No payment calculation for line 4"]
      click node20 openCode "hospr210/HOSPR210-stripped.cbl:1014:1016"
    end

    node6 --> node21["Sum payment amounts and assign to output
fields"]
    node11 --> node21
    node12 --> node21
    node16 --> node21
    node19 --> node21
    click node21 openCode "hospr210/HOSPR210-stripped.cbl:1018:1033"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section applies the 2008 payment formulas to hospice billing records, calculating payment amounts for each billing line based on revenue code, units, and wage index values. It enforces business rules for unit limits, applies tiered payment logic, and aggregates results for output.

| Rule ID | Category        | Rule Name                                        | Description                                                                                                                                                                                                                                           | Implementation Details                                                                                                                                                                                                                                                                                           |
| ------- | --------------- | ------------------------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Excessive units error                            | If any billing line has more than 1000 units, the record is flagged with an error code and no payment calculations are performed for that record.                                                                                                     | The error code assigned is '10'. No payment calculations are performed if this condition is met. The output field for the error code is a string of length 2.                                                                                                                                                    |
| BR-002  | Calculation     | Payment calculation for revenue code 0651        | If the first billing line's revenue code is '0651', calculate the payment amount using the beneficiary wage index and a fixed formula, then multiply by the unit count.                                                                               | Formula: ((92.83 × beneficiary wage index) + 42.28) × units. The result is rounded and assigned to the output payment amount field for line 1, which is a number with up to 6 digits and 2 decimal places.                                                                                                       |
| BR-003  | Calculation     | Tiered payment calculation for revenue code 0652 | If the second billing line's revenue code is '0652' and units are greater than zero, calculate the payment amount using one of two formulas: if units are less than 32, use the standard formula; if units are 32 or more, use the proration formula. | For units less than 32: ((92.83 × beneficiary wage index) + 42.28) × units. For units 32 or more: (((541.81 × beneficiary wage index) + 246.74) / 24) × (units / 4). Results are rounded and assigned to the output payment amount field for line 2, which is a number with up to 6 digits and 2 decimal places. |
| BR-004  | Calculation     | Payment calculation for revenue code 0655        | If the third billing line's revenue code is '0655', calculate the payment amount using the provider wage index and a fixed formula, then multiply by the unit count.                                                                                  | Formula: ((75.65 × provider wage index) + 64.11) × units. The result is rounded and assigned to the output payment amount field for line 3, which is a number with up to 6 digits and 2 decimal places.                                                                                                          |
| BR-005  | Calculation     | Payment calculation for revenue code 0656        | If the fourth billing line's revenue code is '0656', calculate the payment amount using the provider wage index and a fixed formula, then multiply by the unit count.                                                                                 | Formula: ((384.71 × provider wage index) + 216.31) × units. The result is rounded and assigned to the output payment amount field for line 4, which is a number with up to 6 digits and 2 decimal places.                                                                                                        |
| BR-006  | Writing Output  | Aggregate and assign payment amounts             | After all payment calculations, the total payment amount is calculated as the sum of the four line payment amounts, and each line's payment amount is assigned to its respective output field.                                                        | The total payment amount is the sum of the four calculated line payment amounts. Each line's payment amount is assigned to an output field with up to 6 digits and 2 decimal places. After assignment, the internal calculation fields are reset to zero.                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="987" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2008-PROCESS-DATA`, the code starts by checking if any billing units are over 1000. If so, it flags the record and exits right away, blocking any further calculations for obviously bad data.

```cobol
127900 2008-PROCESS-DATA.
128000     IF BILL-UNITS1 > 1000 OR
128100        BILL-UNITS2 > 1000 OR
128200        BILL-UNITS3 > 1000 OR
128300        BILL-UNITS4 > 1000
128400        MOVE '10' TO BILL-RTC
128500        GO TO 2008-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="996" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the first revenue code is '0651', the code calculates WRK-PAY-RATE1 using the beneficiary wage index and a fixed constant, then multiplies by the units. This sets up the main payment for that billing group.

```cobol
129000     IF BILL-REV1 = '0651'
129100        COMPUTE WRK-PAY-RATE1 ROUNDED =
129200         ((92.83 * BILL-BENE-WAGE-INDEX) + 42.28) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1000" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After that, if the second revenue code is '0652' and there are units, the code picks the formula based on the unit count: under 32 uses the same style as the first group, 32 or more switches to a proration formula. This handles the tiered payment logic for CHC billing.

```cobol
129400     IF BILL-REV2 = '0652'
129500        IF BILL-UNITS2 > 0
129600           IF BILL-UNITS2 < 32
129700             COMPUTE WRK-PAY-RATE2 ROUNDED =
129800               ((92.83 * BILL-BENE-WAGE-INDEX) + 42.28)
129900           ELSE
130000             COMPUTE WRK-PAY-RATE2 ROUNDED =
130100               (((541.81 * BILL-BENE-WAGE-INDEX)
130200                      + 246.74) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1010" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Then, if the third revenue code is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index and a fixed constant, then multiplies by the units. This adds the IRC payment to the running total.

```cobol
130400     IF BILL-REV3 = '0655'
130500        COMPUTE WRK-PAY-RATE3 ROUNDED =
130600          ((75.65 * BILL-PROV-WAGE-INDEX) + 64.11) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1014" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Next, if the fourth revenue code is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and a higher set of constants, then multiplies by the units. This covers the GIC payment for the billing line.

```cobol
130800     IF BILL-REV4 = '0656'
130900        COMPUTE WRK-PAY-RATE4 ROUNDED =
131000        ((384.71 * BILL-PROV-WAGE-INDEX) + 216.31) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="1018" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Finally, the code sums up all four work pay rates for the total payment, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
131200     COMPUTE BILL-PAY-AMT-TOTAL =
131300             WRK-PAY-RATE1 +
131400             WRK-PAY-RATE2 +
131500             WRK-PAY-RATE3 +
131600             WRK-PAY-RATE4.
131700
131800     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
131900     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
132000     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
132100     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
132200
132300
132400     MOVE ZEROES TO WRK-PAY-RATE1
132500                     WRK-PAY-RATE2
132600                     WRK-PAY-RATE3
132700                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2007-1 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is 'bill from date' after 2006-12-31?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:283:283"
    node1 -->|"Yes"| node2["Process billing data for 2007 and later"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:284:285"
    node2 --> node3["End process"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:286:286"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2007-1 billing rules based on the billing date, ensuring that the correct payment formulas are used for bills dated after December 31, 2006.

| Rule ID | Category        | Rule Name                       | Description                                                                                                 | Implementation Details                                                                     |
| ------- | --------------- | ------------------------------- | ----------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2007-1 billing rule cutoff      | When the billing date is after December 31, 2006, billing data is processed using the 2007-1 rules.         | The cutoff date is 20061231. The billing date is compared as an 8-digit number (CCYYMMDD). |
| BR-002  | Decision Making | Pre-2007 billing rule exclusion | When the billing date is not after December 31, 2006, billing data is not processed using the 2007-1 rules. | The cutoff date is 20061231. The billing date is compared as an 8-digit number (CCYYMMDD). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="283" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after December 2006. If so, it calls the next year's processing routine to make sure the right payment formulas and rules are used for that time period.

```cobol
047000     IF BILL-FROM-DATE  > 20061231
047100        PERFORM 2007-1-PROCESS-DATA
047200           THRU 2007-1-EXIT
047300        GOBACK.
```

---

</SwmSnippet>

## Applying 2007-1 Payment Formulas

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billed units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:938:941"
    node1 -->|"Yes"| node2["Set rejection code '10' and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:942:943"
    node1 -->|"No"| node3{"Line 1 revenue code = '0651'?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:946:946"
    node3 -->|"Yes"| node4["Calculate payment for line 1: ((89.87 ×
wage index) + 40.92) × units"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:947:948"
    node3 -->|"No"| node5
    node4 --> node5
    node5{"Line 2 revenue code = '0652'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:950:950"
    node5 -->|"Yes"| node6{"Line 2 units < 32?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:952:952"
    node6 -->|"Yes"| node7["Calculate payment for line 2: ((89.87 ×
wage index) + 40.92)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:953:954"
    node6 -->|"No"| node8["Calculate payment for line 2: (((524.50
× wage index) + 238.86) ÷ 24) × (units ÷
4)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:956:958"
    node7 --> node9
    node8 --> node9
    node5 -->|"No"| node9
    node9{"Line 3 revenue code = '0655'?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:960:960"
    node9 -->|"Yes"| node10["Calculate payment for line 3: ((73.24 ×
wage index) + 62.06) × units"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:961:962"
    node9 -->|"No"| node11
    node10 --> node11
    node11{"Line 4 revenue code = '0656'?"}
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:964:964"
    node11 -->|"Yes"| node12["Calculate payment for line 4: ((372.42 ×
wage index) + 209.40) × units"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:965:966"
    node11 -->|"No"| node13
    node12 --> node13
    node13["Sum all calculated payments and assign
to output fields"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:968:977"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines hospice payment amounts for each billing line using the 2007-1 formulas, applying specific constants and wage indices based on revenue codes and unit counts. It also handles rejection for invalid unit counts and aggregates the results for output.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                           | Implementation Details                                                                                                                                 |
| ------- | --------------- | ------------------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Unit count rejection           | If any billed units for lines 1-4 exceed 1000, the record is rejected and no payment calculation is performed.                                        | The rejection code assigned is '10'. No payment amounts are calculated or output if this rule triggers.                                                |
| BR-002  | Calculation     | REV1 payment formula           | For line 1 with revenue code '0651', payment is calculated as ((89.87 × beneficiary wage index) + 40.92) × units.                                     | Payment formula constants: 89.87 and 40.92. Wage index is the beneficiary wage index. Output is a number representing the payment amount for line 1.   |
| BR-003  | Calculation     | REV2 low unit payment formula  | For line 2 with revenue code '0652' and units less than 32, payment is calculated as ((89.87 × beneficiary wage index) + 40.92).                      | Payment formula constants: 89.87 and 40.92. Wage index is the beneficiary wage index. Output is a number representing the payment amount for line 2.   |
| BR-004  | Calculation     | REV2 high unit payment formula | For line 2 with revenue code '0652' and units 32 or more, payment is calculated as (((524.50 × beneficiary wage index) + 238.86) ÷ 24) × (units ÷ 4). | Payment formula constants: 524.50 and 238.86. Wage index is the beneficiary wage index. Output is a number representing the payment amount for line 2. |
| BR-005  | Calculation     | REV3 payment formula           | For line 3 with revenue code '0655', payment is calculated as ((73.24 × provider wage index) + 62.06) × units.                                        | Payment formula constants: 73.24 and 62.06. Wage index is the provider wage index. Output is a number representing the payment amount for line 3.      |
| BR-006  | Calculation     | REV4 payment formula           | For line 4 with revenue code '0656', payment is calculated as ((372.42 × provider wage index) + 209.40) × units.                                      | Payment formula constants: 372.42 and 209.40. Wage index is the provider wage index. Output is a number representing the payment amount for line 4.    |
| BR-007  | Calculation     | Total payment aggregation      | The total payment amount is calculated as the sum of all individual line payments and assigned to the output field.                                   | The total payment is a number representing the sum of payments for lines 1-4. Each individual payment is also assigned to its respective output field. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="937" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2007-1-PROCESS-DATA`, the code starts by checking if any billing units are over 1000. If so, it flags the record and exits right away, blocking any further calculations for obviously bad data.

```cobol
122300 2007-1-PROCESS-DATA.
122400     IF BILL-UNITS1 > 1000 OR
122500        BILL-UNITS2 > 1000 OR
122600        BILL-UNITS3 > 1000 OR
122700        BILL-UNITS4 > 1000
122800        MOVE '10' TO BILL-RTC
122900        GO TO 2007-1-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="946" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For each billing group, the code checks the revenue code and calculates the payment rate using the right wage index and formula. REV1 and REV2 use the beneficiary wage index, with REV2 switching formulas for high unit counts. REV3 and REV4 use the provider wage index.

```cobol
123400     IF BILL-REV1 = '0651'
123500        COMPUTE WRK-PAY-RATE1 ROUNDED =
123600         ((89.87 * BILL-BENE-WAGE-INDEX) + 40.92) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="950" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For REV2, if there are units, the code uses one formula for under 32 units and a different proration formula for 32 or more. This handles the tiered payment logic for CHC billing in this year.

```cobol
123800     IF BILL-REV2 = '0652'
123900        IF BILL-UNITS2 > 0
124000           IF BILL-UNITS2 < 32
124100             COMPUTE WRK-PAY-RATE2 ROUNDED =
124200               ((89.87 * BILL-BENE-WAGE-INDEX) + 40.92)
124300           ELSE
124400             COMPUTE WRK-PAY-RATE2 ROUNDED =
124500               (((524.50 * BILL-BENE-WAGE-INDEX)
124600                      + 238.86) / 24) * (BILL-UNITS2 / 4).
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="960" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For REV3, if the code matches '0655', it calculates WRK-PAY-RATE3 using the provider wage index and a fixed constant, then multiplies by the units. This adds the IRC payment to the running total.

```cobol
124800     IF BILL-REV3 = '0655'
124900        COMPUTE WRK-PAY-RATE3 ROUNDED =
125000         ((73.24 * BILL-PROV-WAGE-INDEX) + 62.06) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="964" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For REV4, if the code matches '0656', it calculates WRK-PAY-RATE4 using the provider wage index and a higher set of constants, then multiplies by the units. This covers the GIC payment for the billing line.

```cobol
125200     IF BILL-REV4 = '0656'
125300        COMPUTE WRK-PAY-RATE4 ROUNDED =
125400        ((372.42 * BILL-PROV-WAGE-INDEX) + 209.40) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="968" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
125600     COMPUTE BILL-PAY-AMT-TOTAL =
125700             WRK-PAY-RATE1 +
125800             WRK-PAY-RATE2 +
125900             WRK-PAY-RATE3 +
126000             WRK-PAY-RATE4.
126100
126200     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
126300     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
126400     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
126500     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
126600
126700
126800     MOVE ZEROES TO WRK-PAY-RATE1
126900                     WRK-PAY-RATE2
127000                     WRK-PAY-RATE3
127100                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Switching to 2007 Billing Rules

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date after September 30, 2006?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:289:292"
    node1 -->|"Yes"| node2["Process billing data using 2007 rules"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:290:291"
    node2 --> node3["End operation"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:292:292"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether the 2007 billing rules should be applied based on the billing date. It ensures that the correct set of rules is used for billing calculations depending on the date of service.

| Rule ID | Category        | Rule Name                | Description                                                                                             | Implementation Details                                                                                                                                         |
| ------- | --------------- | ------------------------ | ------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2007 billing rule cutoff | If the billing date is after September 30, 2006, process the billing data using the 2007 billing rules. | The cutoff date is September 30, 2006 (20060930). The billing date is compared as a numeric value in the format CCYYMMDD (e.g., 20061001 for October 1, 2006). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="289" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Back in PROCEDURE-DIVISION, the code checks if the billing date is after September 2006. If so, it calls the next year's processing routine to make sure the right payment formulas and rules are used for that time period.

```cobol
047900     IF BILL-FROM-DATE  > 20060930
048000        PERFORM 2007-PROCESS-DATA
048100           THRU 2007-EXIT
048200        GOBACK.
```

---

</SwmSnippet>

## Applying 2007 Payment Formulas

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing bill data"] --> node2{"Any BILL-UNITS1-4 > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:886:886"
    node2 -->|"Yes"| node3["Set return code '10' and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:887:892"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:891:892"
    node2 -->|"No"| node4{"Is BILL-REV2 '0652' and BILL-UNITS2 < 8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:894:897"
    node4 -->|"Yes"| node5["Set return code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:896:897"
    node4 -->|"No"| node6{"Is BILL-REV1 '0651'?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:900:902"
    node6 -->|"Yes"| node7["Calculate pay rate for line 1"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:901:902"
    node6 -->|"No"| node8{"Is BILL-REV2 '0652'?"}
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:904:907"
    node8 -->|"Yes"| node9["Calculate pay rate for line 2"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:905:907"
    node8 -->|"No"| node10{"Is BILL-REV3 '0655'?"}
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:909:911"
    node10 -->|"Yes"| node11["Calculate pay rate for line 3"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:910:911"
    node10 -->|"No"| node12{"Is BILL-REV4 '0656'?"}
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:913:915"
    node12 -->|"Yes"| node13["Calculate pay rate for line 4"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:914:915"
    node12 -->|"No"| node14["Compute total payment amount and store
results"]
    click node14 openCode "hospr210/HOSPR210-stripped.cbl:917:932"
    node7 --> node14
    node9 --> node14
    node11 --> node14
    node13 --> node14

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section applies the 2007 payment formulas to hospice billing records, determining if a record is eligible for payment and calculating the payment amounts for each billing line based on specific business rules.

| Rule ID | Category        | Rule Name                             | Description                                                                                                                                                                                                                            | Implementation Details                                                                                                                                                                                   |
| ------- | --------------- | ------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Unit count upper limit                | If any of the billing unit counts for lines 1 through 4 exceed 1000, the record is flagged with return code '10' and payment calculation is not performed.                                                                             | The upper limit for billing units is 1000 for each line. If exceeded, the return code is set to '10'. No payment amounts are calculated or output for the record.                                        |
| BR-002  | Data validation | CHC minimum unit threshold            | If the second revenue code is '0652' and its unit count is less than 8, the record is flagged with return code '20' and payment calculation is not performed.                                                                          | The minimum unit threshold for CHC (revenue code '0652') is 8. If not met, the return code is set to '20'. No payment amounts are calculated or output for the record.                                   |
| BR-003  | Calculation     | Routine home care payment calculation | If the first revenue code is '0651', the payment for line 1 is calculated as ((89.87 × beneficiary wage index) + 40.92) × units for line 1, rounded to the nearest cent.                                                               | The formula uses constants 89.87 and 40.92, the beneficiary wage index, and the unit count for line 1. The result is rounded to the nearest cent and stored as the payment amount for line 1.            |
| BR-004  | Calculation     | CHC payment calculation               | If the second revenue code is '0652', the payment for line 2 is calculated as (((524.50 × beneficiary wage index) + 238.86) ÷ 24) × units for line 2, rounded to the nearest cent.                                                     | The formula uses constants 524.50, 238.86, divisor 24, the beneficiary wage index, and the unit count for line 2. The result is rounded to the nearest cent and stored as the payment amount for line 2. |
| BR-005  | Calculation     | IRC payment calculation               | If the third revenue code is '0655', the payment for line 3 is calculated as ((73.24 × provider wage index) + 62.06) × units for line 3, rounded to the nearest cent.                                                                  | The formula uses constants 73.24 and 62.06, the provider wage index, and the unit count for line 3. The result is rounded to the nearest cent and stored as the payment amount for line 3.               |
| BR-006  | Calculation     | GIC payment calculation               | If the fourth revenue code is '0656', the payment for line 4 is calculated as ((372.42 × provider wage index) + 209.40) × units for line 4, rounded to the nearest cent.                                                               | The formula uses constants 372.42 and 209.40, the provider wage index, and the unit count for line 4. The result is rounded to the nearest cent and stored as the payment amount for line 4.             |
| BR-007  | Writing Output  | Total payment calculation and output  | The total payment amount is calculated as the sum of the payment amounts for lines 1 through 4. Each individual payment amount is stored in its respective output field, and the work variables are reset to zero for the next record. | The total payment is the sum of the four line payments. Each payment is stored as a number with up to 6 digits and 2 decimal places. Work variables are reset to zero after storing the results.         |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="886" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2007-PROCESS-DATA`, the code starts by checking if any billing units are over 1000. If so, it flags the record and exits right away, blocking any further calculations for obviously bad data.

```cobol
116700 2007-PROCESS-DATA.
116800     IF BILL-UNITS1 > 1000 OR
116900        BILL-UNITS2 > 1000 OR
117000        BILL-UNITS3 > 1000 OR
117100        BILL-UNITS4 > 1000
117200        MOVE '10' TO BILL-RTC
117300        GO TO 2007-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="894" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the second revenue code is '0652' and units are less than 8, the code sets a special return code and exits. This blocks payment for CHC claims that don't meet the minimum unit threshold.

```cobol
117500     IF BILL-REV2 = '0652'
117600        IF BILL-UNITS2 < 8
117700           MOVE '20' TO BILL-RTC
117800           GO TO 2007-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="900" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is '0651', the code calculates WRK-PAY-RATE1 using the beneficiary wage index and a fixed constant, then multiplies by the units. This sets up the main payment for that billing group.

```cobol
118300     IF BILL-REV1 = '0651'
118400        COMPUTE WRK-PAY-RATE1 ROUNDED =
118500         ((89.87 * BILL-BENE-WAGE-INDEX) + 40.92) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="904" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the second revenue code is '0652', the code calculates WRK-PAY-RATE2 using a CHC-specific formula with the beneficiary wage index, then multiplies by the units. This covers the CHC payment for the billing line.

```cobol
118700     IF BILL-REV2 = '0652'
118800        COMPUTE WRK-PAY-RATE2 ROUNDED =
118900         (((524.50 * BILL-BENE-WAGE-INDEX)
119000                                   + 238.86) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="909" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the third revenue code is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index and a fixed constant, then multiplies by the units. This adds the IRC payment to the running total.

```cobol
119200     IF BILL-REV3 = '0655'
119300        COMPUTE WRK-PAY-RATE3 ROUNDED =
119400         ((73.24 * BILL-PROV-WAGE-INDEX) + 62.06) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="913" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the fourth revenue code is '0656', the code calculates WRK-PAY-RATE4 using the provider wage index and a higher set of constants, then multiplies by the units. This covers the GIC payment for the billing line.

```cobol
119600     IF BILL-REV4 = '0656'
119700        COMPUTE WRK-PAY-RATE4 ROUNDED =
119800         ((372.42 * BILL-PROV-WAGE-INDEX) + 209.40) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="917" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
120000     COMPUTE BILL-PAY-AMT-TOTAL =
120100             WRK-PAY-RATE1 +
120200             WRK-PAY-RATE2 +
120300             WRK-PAY-RATE3 +
120400             WRK-PAY-RATE4.
120500
120600     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
120700     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
120800     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
120900     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
121000
121100
121200     MOVE ZEROES TO WRK-PAY-RATE1
121300                     WRK-PAY-RATE2
121400                     WRK-PAY-RATE3
121500                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2006 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill from date after 2005-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:295:295"
    node1 -->|"Yes"| node2["Process billing data using 2006 rules
and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:296:298"
    node1 -->|"No"| node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:295:298"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to process billing data using the 2006 rules based on the billing date. It ensures that claims with a billing date after September 30, 2005, are handled according to the updated logic.

| Rule ID | Category        | Rule Name                 | Description                                                                                                                                       | Implementation Details                                                                                                      |
| ------- | --------------- | ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2006 billing logic cutoff | If the billing date is after September 30, 2005, process the billing data using the 2006 rules. Otherwise, end processing for the current record. | The cutoff date is 20050930, representing September 30, 2005. The billing date is an 8-digit number in the format CCYYMMDD. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="295" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after September 2005. If it is, it calls the 2006 billing logic. This lets the program use the right payment formulas and rules for claims from that period, keeping the yearly logic separated and maintainable.

```cobol
048800     IF BILL-FROM-DATE  > 20050930
048900        PERFORM 2006-PROCESS-DATA
049000           THRU 2006-EXIT
049100        GOBACK.
```

---

</SwmSnippet>

## Calculating 2006 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Are any billing units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:836:841"
    node1 -->|"Yes"| node2["Set return code '10' and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:840:841"
    node1 -->|"No"| node3{"Is line item 2 code '0652' and units <
8?"}
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:843:846"
    node3 -->|"Yes"| node4["Set return code '20' and exit"]
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:845:846"
    node3 -->|"No"| node5{"Is line item 1 code '0651'?"}
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:849:851"
    node5 -->|"Yes"| node6["Calculate payment rate for line item 1"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:850:851"
    node5 -->|"No"| node7{"Is line item 2 code '0652'?"}
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:853:856"
    node7 -->|"Yes"| node8["Calculate payment rate for line item 2"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:854:856"
    node7 -->|"No"| node9{"Is line item 3 code '0655'?"}
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:858:860"
    node9 -->|"Yes"| node10["Calculate payment rate for line item 3"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:859:860"
    node9 -->|"No"| node11{"Is line item 4 code '0656'?"}
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:862:864"
    node11 -->|"Yes"| node12["Calculate payment rate for line item 4"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:863:864"
    node11 -->|"No"| node13["Aggregate payment rates and assign
amounts"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:866:881"
    node6 --> node13
    node8 --> node13
    node10 --> node13
    node12 --> node13
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and calculation of payment rates for hospice billing in 2006, applying specific business rules for each billing group and enforcing data integrity through early exits for invalid input.

| Rule ID | Category        | Rule Name                            | Description                                                                                                                                                                                                                                                                           | Implementation Details                                                                                                                                                                                                                                        |
| ------- | --------------- | ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum billing units validation     | If any billing units for the four line items exceed 1000, the process sets a return code of '10' and exits without further calculation.                                                                                                                                               | The maximum allowed units per line item is 1000. The return code '10' indicates this error condition.                                                                                                                                                         |
| BR-002  | Data validation | Minimum units for CHC billing        | If the second line item has revenue code '0652' and fewer than 8 units, the process sets a return code of '20' and exits.                                                                                                                                                             | The minimum allowed units for CHC billing (revenue code '0652') is 8. The return code '20' indicates this error condition.                                                                                                                                    |
| BR-003  | Calculation     | RHC payment rate calculation         | If the first line item has revenue code '0651', the payment rate for this group is calculated as ((86.91 × beneficiary wage index) + 39.58) × units for line item 1, rounded to the nearest cent.                                                                                     | The formula is: ((86.91 × beneficiary wage index) + 39.58) × units. The result is rounded to the nearest cent and assigned to the payment amount for group 1.                                                                                                 |
| BR-004  | Calculation     | CHC payment rate calculation         | If the second line item has revenue code '0652', the payment rate for this group is calculated as (((507.26 × beneficiary wage index) + 231.00) ÷ 24) × units for line item 2, rounded to the nearest cent.                                                                           | The formula is: (((507.26 × beneficiary wage index) + 231.00) ÷ 24) × units. The result is rounded to the nearest cent and assigned to the payment amount for group 2.                                                                                        |
| BR-005  | Calculation     | IRC payment rate calculation         | If the third line item has revenue code '0655', the payment rate for this group is calculated as ((70.83 × provider wage index) + 60.02) × units for line item 3, rounded to the nearest cent.                                                                                        | The formula is: ((70.83 × provider wage index) + 60.02) × units. The result is rounded to the nearest cent and assigned to the payment amount for group 3.                                                                                                    |
| BR-006  | Calculation     | GIC payment rate calculation         | If the fourth line item has revenue code '0656', the payment rate for this group is calculated as ((360.18 × provider wage index) + 202.51) × units for line item 4, rounded to the nearest cent.                                                                                     | The formula is: ((360.18 × provider wage index) + 202.51) × units. The result is rounded to the nearest cent and assigned to the payment amount for group 4.                                                                                                  |
| BR-007  | Calculation     | Aggregate and assign payment amounts | After calculating payment rates for each applicable group, the total payment amount is determined by summing the payment rates for all four groups. Each group's payment amount is assigned to its respective output field, and the working payment rate variables are reset to zero. | The total payment is the sum of the four group payment rates. Each payment amount is output as a number with up to six digits and two decimal places. Working payment rate variables are reset to zero after assignment to prevent carryover between records. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="835" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2006-PROCESS-DATA`, the first thing the code does is check if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits right away. This is a hard stop for obviously bad or out-of-bounds data.

```cobol
111100 2006-PROCESS-DATA.
111200     IF BILL-UNITS1 > 1000 OR
111300        BILL-UNITS2 > 1000 OR
111400        BILL-UNITS3 > 1000 OR
111500        BILL-UNITS4 > 1000
111600        MOVE '10' TO BILL-RTC
111700        GO TO 2006-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="843" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units > 1000 check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
111900     IF BILL-REV2 = '0652'
112000        IF BILL-UNITS2 < 8
112100           MOVE '20' TO BILL-RTC
112200           GO TO 2006-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="849" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After the early exits, the code starts calculating pay rates for each billing group. If the revenue code matches, it uses a formula with the right wage index and constants to compute the payment for that group. Each group gets its own calculation.

```cobol
112700     IF BILL-REV1 = '0651'
112800        COMPUTE WRK-PAY-RATE1 ROUNDED =
112900         ((86.91 * BILL-BENE-WAGE-INDEX) + 39.58) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="853" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This normalizes the rate for CHC services, which are billed differently than RHC.

```cobol
113100     IF BILL-REV2 = '0652'
113200        COMPUTE WRK-PAY-RATE2 ROUNDED =
113300         (((507.26 * BILL-BENE-WAGE-INDEX)
113400                                   + 231.00) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="858" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code uses the provider wage index in the formula. This ties the payment to the provider's cost structure, not the beneficiary's.

```cobol
113600     IF BILL-REV3 = '0655'
113700        COMPUTE WRK-PAY-RATE3 ROUNDED =
113800         ((70.83 * BILL-PROV-WAGE-INDEX) + 60.02) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="862" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses a formula with higher constants and the provider wage index. This reflects the higher cost and payment rate for general inpatient care.

```cobol
114000     IF BILL-REV4 = '0656'
114100        COMPUTE WRK-PAY-RATE4 ROUNDED =
114200         ((360.18 * BILL-PROV-WAGE-INDEX) + 202.51) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="866" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
114400     COMPUTE BILL-PAY-AMT-TOTAL =
114500             WRK-PAY-RATE1 +
114600             WRK-PAY-RATE2 +
114700             WRK-PAY-RATE3 +
114800             WRK-PAY-RATE4.
114900
115000     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
115100     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
115200     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
115300     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
115400
115500
115600     MOVE ZEROES TO WRK-PAY-RATE1
115700                     WRK-PAY-RATE2
115800                     WRK-PAY-RATE3
115900                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2005 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date > September 30, 2004?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:301:301"
    node1 -->|"Yes"| node2["Process billing data (2005-PROCESS-DATA)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:302:303"
    node2 --> node3["End"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:304:304"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2005 billing rules to a claim based on the billing date. It ensures that claims with dates after September 30, 2004, are processed using the correct yearly logic.

| Rule ID | Category        | Rule Name                 | Description                                                                                      | Implementation Details                                                                                                                     |
| ------- | --------------- | ------------------------- | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2005 billing logic cutoff | If the billing date is after September 30, 2004, the 2005 billing logic is applied to the claim. | The cutoff date is September 30, 2004, represented as 20040930 in CCYYMMDD numeric format. The billing date is compared as a whole number. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="301" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after September 2004. If it is, it calls the 2005 billing logic. This keeps the yearly payment rules separated and ensures the right formulas are used for the claim's date.

```cobol
049700     IF BILL-FROM-DATE  > 20040930
049800        PERFORM 2005-PROCESS-DATA
049900           THRU 2005-EXIT
050000        GOBACK.
```

---

</SwmSnippet>

## Calculating 2005 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:784:784"
    node1 --> node2{"Any billing units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:785:788"
    node2 -->|"Yes"| node3["Set rejection code '10', exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:789:790"
    node2 -->|"No"| node4{"BILL-REV2 = '0652' and BILL-UNITS2 <
8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:792:794"
    node4 -->|"Yes"| node5["Set rejection code '20', exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:794:795"
    node4 -->|"No"| node6["Calculate payment rate 1 if BILL-REV1 =
'0651'"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:798:800"
    node6 --> node7["Calculate payment rate 2 if BILL-REV2 =
'0652'"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:802:805"
    node7 --> node8["Calculate payment rate 3 if BILL-REV3 =
'0655'"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:807:809"
    node8 --> node9["Calculate payment rate 4 if BILL-REV4 =
'0656'"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:811:813"
    node9 --> node10["Sum payment rates and assign to output
fields"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:815:824"
    node10 --> node11["Reset working payment rates"]
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:827:830"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates billing data and calculates payment rates for hospice claims based on 2005 rules. It enforces limits and applies specific formulas for each type of service, then aggregates the results for output.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                                       | Implementation Details                                                                                                                                                                                                                      |
| ------- | --------------- | ----------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Billing units upper limit     | If any billing units for the four billing groups exceed 1000, the record is rejected with code '10' and no further processing occurs.                                                                             | The rejection code '10' is assigned to the output field for rejection codes. No payment calculation is performed if this rule is triggered.                                                                                                 |
| BR-002  | Data validation | CHC minimum units enforcement | If the second revenue code is '0652' and its billing units are less than 8, the record is rejected with code '20' and no further processing occurs.                                                               | The rejection code '20' is assigned to the output field for rejection codes. No payment calculation is performed if this rule is triggered.                                                                                                 |
| BR-003  | Calculation     | RHC payment calculation       | If the first revenue code is '0651', the payment rate is calculated as ((83.81 × beneficiary wage index) + 38.17) × billing units 1, rounded, and assigned to the first working payment rate.                     | The formula is: ((83.81 × beneficiary wage index) + 38.17) × billing units 1. The result is rounded and stored as a number with up to 6 digits and 2 decimal places.                                                                        |
| BR-004  | Calculation     | CHC payment calculation       | If the second revenue code is '0652', the payment rate is calculated as (((489.16 × beneficiary wage index) + 222.76) ÷ 24) × billing units 2, rounded, and assigned to the second working payment rate.          | The formula is: (((489.16 × beneficiary wage index) + 222.76) ÷ 24) × billing units 2. The result is rounded and stored as a number with up to 6 digits and 2 decimal places.                                                               |
| BR-005  | Calculation     | IRC payment calculation       | If the third revenue code is '0655', the payment rate is calculated as ((68.30 × provider wage index) + 57.88) × billing units 3, rounded, and assigned to the third working payment rate.                        | The formula is: ((68.30 × provider wage index) + 57.88) × billing units 3. The result is rounded and stored as a number with up to 6 digits and 2 decimal places.                                                                           |
| BR-006  | Calculation     | GIC payment calculation       | If the fourth revenue code is '0656', the payment rate is calculated as ((347.32 × provider wage index) + 195.29) × billing units 4, rounded, and assigned to the fourth working payment rate.                    | The formula is: ((347.32 × provider wage index) + 195.29) × billing units 4. The result is rounded and stored as a number with up to 6 digits and 2 decimal places.                                                                         |
| BR-007  | Writing Output  | Aggregate payment assignment  | The total payment amount is calculated as the sum of all four working payment rates and assigned to the total payment output field. Each individual payment rate is also assigned to its respective output field. | The total payment amount is the sum of the four working payment rates. Each payment amount is stored as a number with up to 6 digits and 2 decimal places. The total and individual amounts are assigned to their respective output fields. |
| BR-008  | Technical Step  | Reset working payment rates   | After payment calculations and assignments, all working payment rate variables are reset to zero to prepare for the next record.                                                                                  | All working payment rate variables are set to zero. This prevents data from previous records from affecting subsequent calculations.                                                                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="784" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2005-PROCESS-DATA`, the first thing the code does is check if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits. This blocks obviously bad or out-of-bounds data from being processed.

```cobol
105500 2005-PROCESS-DATA.
105600     IF BILL-UNITS1 > 1000 OR
105700        BILL-UNITS2 > 1000 OR
105800        BILL-UNITS3 > 1000 OR
105900        BILL-UNITS4 > 1000
106000        MOVE '10' TO BILL-RTC
106100        GO TO 2005-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="792" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units > 1000 check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
106300     IF BILL-REV2 = '0652'
106400        IF BILL-UNITS2 < 8
106500           MOVE '20' TO BILL-RTC
106600           GO TO 2005-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="798" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is '0651', the code calculates the pay rate using the beneficiary wage index and set constants, then multiplies by the units. The result goes into WRK-PAY-RATE1.

```cobol
107100     IF BILL-REV1 = '0651'
107200        COMPUTE WRK-PAY-RATE1 ROUNDED =
107300         ((83.81 * BILL-BENE-WAGE-INDEX) + 38.17) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="802" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This normalizes the rate for CHC services, which are billed differently than RHC.

```cobol
107500     IF BILL-REV2 = '0652'
107600        COMPUTE WRK-PAY-RATE2 ROUNDED =
107700         (((489.16 * BILL-BENE-WAGE-INDEX)
107800                                   + 222.76) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="807" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code uses the provider wage index in the formula. This ties the payment to the provider's cost structure, not the beneficiary's.

```cobol
108000     IF BILL-REV3 = '0655'
108100        COMPUTE WRK-PAY-RATE3 ROUNDED =
108200         ((68.30 * BILL-PROV-WAGE-INDEX) + 57.88) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="811" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses a formula with higher constants and the provider wage index. This reflects the higher cost and payment rate for general inpatient care.

```cobol
108400     IF BILL-REV4 = '0656'
108500        COMPUTE WRK-PAY-RATE4 ROUNDED =
108600         ((347.32 * BILL-PROV-WAGE-INDEX) + 195.29) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="815" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
108800     COMPUTE BILL-PAY-AMT-TOTAL =
108900             WRK-PAY-RATE1 +
109000             WRK-PAY-RATE2 +
109100             WRK-PAY-RATE3 +
109200             WRK-PAY-RATE4.
109300
109400     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
109500     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
109600     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
109700     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
109800
109900
110000     MOVE ZEROES TO WRK-PAY-RATE1
110100                     WRK-PAY-RATE2
110200                     WRK-PAY-RATE3
110300                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2004 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date after September 30, 2003?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:307:310"
    node1 -->|"Yes"| node2["Process billing data for post-2003 bills"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:308:309"
    node2 --> node3["Return to caller"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:310:310"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether a bill should be processed using the 2004 billing logic based on its date. It ensures that claims are routed to the correct processing logic according to business rules for different time periods.

| Rule ID | Category        | Rule Name                 | Description                                                                                   | Implementation Details                                                                                                |
| ------- | --------------- | ------------------------- | --------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2004 billing logic cutoff | Bills with a 'from' date after September 30, 2003 are processed using the 2004 billing logic. | The cutoff date is September 30, 2003. The date is compared as an 8-digit number in CCYYMMDD format (e.g., 20030930). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="307" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after September 2003. If it is, it calls the 2004 billing logic. This keeps the yearly payment rules separated and ensures the right formulas are used for the claim's date.

```cobol
050600     IF BILL-FROM-DATE  > 20030930
050700        PERFORM 2004-PROCESS-DATA
050800           THRU 2004-EXIT
050900        GOBACK.
```

---

</SwmSnippet>

## Calculating 2004 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment calculation"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:733:734"
    node1 --> node2{"Any billing units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:734:737"
    node2 -->|"Yes"| node3["Set return code '10' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:738:739"
    node2 -->|"No"| node4{"Is BILL-REV2 = '0652' and BILL-UNITS2 <
8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:741:744"
    node4 -->|"Yes"| node5["Set return code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:743:744"
    node4 -->|"No"| node6["Calculate payment rates for each billing
line"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:747:762"
    node6 --> node7["Sum payment rates for total amount"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:764:768"
    node7 --> node8["Assign payment rates to output fields
and reset"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:770:779"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section governs the validation and calculation of hospice payment rates for 2004, ensuring that billing data meets business requirements and that payment amounts are calculated according to CMS rules for each revenue code.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                          |
| ------- | --------------- | -------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum billing units validation | If any billing line has more than 1000 units, the process is halted and a return code of '10' is set to indicate invalid input.                                                   | The maximum allowed units per billing line is 1000. If this is exceeded, no payment calculation occurs and the return code is set to '10'.                                      |
| BR-002  | Data validation | Minimum units for CHC billing    | If the second billing line has revenue code '0652' and fewer than 8 units, the process is halted and a return code of '20' is set to indicate insufficient units for CHC billing. | For revenue code '0652', a minimum of 8 units is required. If not met, the return code is set to '20'.                                                                          |
| BR-003  | Calculation     | RHC payment calculation          | For RHC billing (revenue code '0651'), the payment amount is calculated as ((81.13 × beneficiary wage index) + 36.95) × units, rounded to the nearest cent.                       | Formula: ((81.13 × beneficiary wage index) + 36.95) × units. The result is rounded to the nearest cent and assigned to the first billing line's payment amount field.           |
| BR-004  | Calculation     | CHC payment calculation          | For CHC billing (revenue code '0652'), the payment amount is calculated as (((473.54 × beneficiary wage index) + 215.64) ÷ 24) × units, rounded to the nearest cent.              | Formula: (((473.54 × beneficiary wage index) + 215.64) ÷ 24) × units. The result is rounded to the nearest cent and assigned to the second billing line's payment amount field. |
| BR-005  | Calculation     | IRC payment calculation          | For IRC billing (revenue code '0655'), the payment amount is calculated as ((66.12 × provider wage index) + 56.03) × units, rounded to the nearest cent.                          | Formula: ((66.12 × provider wage index) + 56.03) × units. The result is rounded to the nearest cent and assigned to the third billing line's payment amount field.              |
| BR-006  | Calculation     | GIC payment calculation          | For GIC billing (revenue code '0656'), the payment amount is calculated as ((336.23 × provider wage index) + 189.05) × units, rounded to the nearest cent.                        | Formula: ((336.23 × provider wage index) + 189.05) × units. The result is rounded to the nearest cent and assigned to the fourth billing line's payment amount field.           |
| BR-007  | Calculation     | Total payment calculation        | The total payment amount is calculated as the sum of the payment amounts for all four billing lines.                                                                              | The total is the sum of the four payment amounts. The result is assigned to the total payment amount field.                                                                     |
| BR-008  | Writing Output  | Assign payment amounts to output | Each calculated payment amount is assigned to its corresponding output field for the billing line.                                                                                | Each payment amount is assigned to its respective output field. Output fields are formatted as numbers with up to six digits and two decimal places.                            |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="733" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2004-PROCESS-DATA`, the first thing the code does is check if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits. This blocks obviously bad or out-of-bounds data from being processed.

```cobol
099900 2004-PROCESS-DATA.
100000     IF BILL-UNITS1 > 1000 OR
100100        BILL-UNITS2 > 1000 OR
100200        BILL-UNITS3 > 1000 OR
100300        BILL-UNITS4 > 1000
100400        MOVE '10' TO BILL-RTC
100500        GO TO 2004-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="741" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units > 1000 check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
100700     IF BILL-REV2 = '0652'
100800        IF BILL-UNITS2 < 8
100900           MOVE '20' TO BILL-RTC
101000           GO TO 2004-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="747" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is '0651', the code calculates the pay rate using the beneficiary wage index and set constants, then multiplies by the units. The result goes into WRK-PAY-RATE1.

```cobol
101500     IF BILL-REV1 = '0651'
101600        COMPUTE WRK-PAY-RATE1 ROUNDED =
101700         ((81.13 * BILL-BENE-WAGE-INDEX) + 36.95) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="751" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This normalizes the rate for CHC services, which are billed differently than RHC.

```cobol
101900     IF BILL-REV2 = '0652'
102000        COMPUTE WRK-PAY-RATE2 ROUNDED =
102100         (((473.54 * BILL-BENE-WAGE-INDEX)
102200                                   + 215.64) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="756" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code uses the provider wage index in the formula. This ties the payment to the provider's cost structure, not the beneficiary's.

```cobol
102400     IF BILL-REV3 = '0655'
102500        COMPUTE WRK-PAY-RATE3 ROUNDED =
102600         ((66.12 * BILL-PROV-WAGE-INDEX) + 56.03) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="760" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses a formula with higher constants and the provider wage index. This reflects the higher cost and payment rate for general inpatient care.

```cobol
102800     IF BILL-REV4 = '0656'
102900        COMPUTE WRK-PAY-RATE4 ROUNDED =
103000         ((336.23 * BILL-PROV-WAGE-INDEX) + 189.05) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="764" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
103200     COMPUTE BILL-PAY-AMT-TOTAL =
103300             WRK-PAY-RATE1 +
103400             WRK-PAY-RATE2 +
103500             WRK-PAY-RATE3 +
103600             WRK-PAY-RATE4.
103700
103800     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
103900     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
104000     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
104100     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
104200
104300
104400     MOVE ZEROES TO WRK-PAY-RATE1
104500                     WRK-PAY-RATE2
104600                     WRK-PAY-RATE3
104700                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2003 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 20020930?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:313:313"
    node1 -->|"Yes"| node2["Process billing data for post-2002
records"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:314:315"
    node2 --> node3["Exit function"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:316:316"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which billing logic should be applied to a claim based on its billing-from-date, ensuring that claims are processed under the correct business rules for their date.

| Rule ID | Category        | Rule Name                         | Description                                                                                                        | Implementation Details                                                                                                                                           |
| ------- | --------------- | --------------------------------- | ------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | Post-2002 billing logic selection | If the billing-from-date is after September 30, 2002, the system applies the post-2002 billing logic to the claim. | The threshold date is 20020930, representing September 30, 2002, in CCYYMMDD format. The billing-from-date is expected to be a numeric value in the same format. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="313" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after September 2002. If it is, it calls the 2003 billing logic. This keeps the yearly payment rules separated and ensures the right formulas are used for the claim's date.

```cobol
051500     IF BILL-FROM-DATE  > 20020930
051600        PERFORM 2003-PROCESS-DATA
051700           THRU 2003-EXIT
051800        GOBACK.
```

---

</SwmSnippet>

## Calculating 2003 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start payment processing"] --> node2{"Any billing units > 1000?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:682:683"
    node2 -->|"Yes"| node3["Set outcome code '10' and exit"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:683:687"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:687:688"
    node2 -->|"No"| node4{"Is BILL-REV2 '0652' and units < 8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:690:692"
    node4 -->|"Yes"| node5["Set outcome code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:692:693"
    node4 -->|"No"| node6["Calculate payment for each billing line
item matching special code"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:696:711"
    node6 --> node7["Aggregate payment amounts"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:713:717"
    node7 --> node8["Assign payment amounts to billing lines"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:719:722"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment amounts for hospice billing lines for 2003, applying business rules for data validation and payment calculation based on revenue codes and wage indices.

| Rule ID | Category        | Rule Name                               | Description                                                                                                                                                                | Implementation Details                                                                                                                                                                   |
| ------- | --------------- | --------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum units per billing line          | If any billing line has more than 1000 units, set the outcome code to '10' and stop further processing for this record.                                                    | The maximum allowed units per billing line is 1000. The outcome code is set to '10' (string, 2 characters).                                                                              |
| BR-002  | Data validation | Minimum units for CHC billing           | If the second billing line has revenue code '0652' and fewer than 8 units, set the outcome code to '20' and stop further processing for this record.                       | The minimum allowed units for CHC billing is 8. The outcome code is set to '20' (string, 2 characters).                                                                                  |
| BR-003  | Calculation     | RHC payment calculation                 | For the first billing line with revenue code '0651', calculate the payment as ((78.47 × beneficiary wage index) + 35.73) × units, rounded to two decimal places.           | Formula: ((78.47 × beneficiary wage index) + 35.73) × units. The result is a number with up to 6 digits before the decimal and 2 after (as per output field format).                     |
| BR-004  | Calculation     | CHC payment calculation                 | For the second billing line with revenue code '0652', calculate the payment as (((457.97 × beneficiary wage index) + 208.55) ÷ 24) × units, rounded to two decimal places. | Formula: (((457.97 × beneficiary wage index) + 208.55) ÷ 24) × units. The result is a number with up to 6 digits before the decimal and 2 after (as per output field format).            |
| BR-005  | Calculation     | IRC payment calculation                 | For the third billing line with revenue code '0655', calculate the payment as ((63.94 × provider wage index) + 54.19) × units, rounded to two decimal places.              | Formula: ((63.94 × provider wage index) + 54.19) × units. The result is a number with up to 6 digits before the decimal and 2 after (as per output field format).                        |
| BR-006  | Calculation     | GIC payment calculation                 | For the fourth billing line with revenue code '0656', calculate the payment as ((325.18 × provider wage index) + 182.83) × units, rounded to two decimal places.           | Formula: ((325.18 × provider wage index) + 182.83) × units. The result is a number with up to 6 digits before the decimal and 2 after (as per output field format).                      |
| BR-007  | Calculation     | Total payment aggregation               | Sum the calculated payment amounts for all billing lines to determine the total payment amount for the record.                                                             | The total payment amount is the sum of up to four payment amounts. The result is a number with up to 6 digits before the decimal and 2 after (as per output field format).               |
| BR-008  | Writing Output  | Assign payment amounts to billing lines | Assign each calculated payment amount to its corresponding billing line output field.                                                                                      | Each payment amount is assigned to a specific output field for its billing line. Each field is a number with up to 6 digits before the decimal and 2 after (as per output field format). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="682" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2003-PROCESS-DATA`, the first thing the code does is check if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits. This blocks obviously bad or out-of-bounds data from being processed.

```cobol
094300 2003-PROCESS-DATA.
094400     IF BILL-UNITS1 > 1000 OR
094500        BILL-UNITS2 > 1000 OR
094600        BILL-UNITS3 > 1000 OR
094700        BILL-UNITS4 > 1000
094800        MOVE '10' TO BILL-RTC
094900        GO TO 2003-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="690" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the units > 1000 check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
095100     IF BILL-REV2 = '0652'
095200        IF BILL-UNITS2 < 8
095300           MOVE '20' TO BILL-RTC
095400           GO TO 2003-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="696" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is '0651', the code calculates the pay rate using the beneficiary wage index and set constants, then multiplies by the units. The result goes into WRK-PAY-RATE1.

```cobol
095900     IF BILL-REV1 = '0651'
096000        COMPUTE WRK-PAY-RATE1 ROUNDED =
096100         ((78.47 * BILL-BENE-WAGE-INDEX) + 35.73) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="700" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This normalizes the rate for CHC services, which are billed differently than RHC.

```cobol
096300     IF BILL-REV2 = '0652'
096400        COMPUTE WRK-PAY-RATE2 ROUNDED =
096500         (((457.97 * BILL-BENE-WAGE-INDEX)
096600                                   + 208.55) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="705" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code uses the provider wage index in the formula. This ties the payment to the provider's cost structure, not the beneficiary's.

```cobol
096800     IF BILL-REV3 = '0655'
096900        COMPUTE WRK-PAY-RATE3 ROUNDED =
097000         ((63.94 * BILL-PROV-WAGE-INDEX) + 54.19) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="709" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses a formula with higher constants and the provider wage index. This reflects the higher cost and payment rate for general inpatient care.

```cobol
097200     IF BILL-REV4 = '0656'
097300        COMPUTE WRK-PAY-RATE4 ROUNDED =
097400         ((325.18 * BILL-PROV-WAGE-INDEX) + 182.83) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="713" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
097600     COMPUTE BILL-PAY-AMT-TOTAL =
097700             WRK-PAY-RATE1 +
097800             WRK-PAY-RATE2 +
097900             WRK-PAY-RATE3 +
098000             WRK-PAY-RATE4.
098100
098200     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
098300     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
098400     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
098500     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
098600
098700
098800     MOVE ZEROES TO WRK-PAY-RATE1
098900                     WRK-PAY-RATE2
099000                     WRK-PAY-RATE3
099100                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2002 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE after Sep 30, 2001?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:319:319"
    node1 -->|"Yes"| node2["Process billing data and end"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:320:322"
    node1 -->|"No"| node3["End process"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:322:322"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2002 billing logic to a claim based on its billing-from-date. It ensures that claims from different periods are processed using the correct business rules.

| Rule ID | Category        | Rule Name                    | Description                                                                                                                                     | Implementation Details                                                                                                                                       |
| ------- | --------------- | ---------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2002 billing logic branching | If the billing-from-date is after September 30, 2001, the 2002 billing logic is applied to the claim. Otherwise, processing ends for the claim. | The cutoff date is September 30, 2001, represented as 20010930. The billing-from-date is a numeric value in the format CCYYMMDD (century, year, month, day). |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="319" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after 20010930. If it is, it calls the 2002 payment logic to make sure the right formulas and rules are used for claims from that period. This keeps the yearly logic separated and maintainable.

```cobol
052400     IF BILL-FROM-DATE  > 20010930
052500        PERFORM 2002-PROCESS-DATA
052600           THRU 2002-EXIT
052700        GOBACK.
```

---

</SwmSnippet>

## Calculating 2002 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
  node1["Start processing billing data"]
  click node1 openCode "hospr210/HOSPR210-stripped.cbl:631:631"
  node1 --> node2{"Any billing units (1-4) > 1000?"}
  click node2 openCode "hospr210/HOSPR210-stripped.cbl:632:635"
  node2 -->|"Yes"| node3["Set rejection code '10' and exit"]
  click node3 openCode "hospr210/HOSPR210-stripped.cbl:636:637"
  node2 -->|"No"| node4{"Is BILL-REV2 '0652' and units < 8?"}
  click node4 openCode "hospr210/HOSPR210-stripped.cbl:639:642"
  node4 -->|"Yes"| node5["Set rejection code '20' and exit"]
  click node5 openCode "hospr210/HOSPR210-stripped.cbl:641:642"
  node4 -->|"No"| node6a{"Is BILL-REV1 '0651'?"}
  click node6a openCode "hospr210/HOSPR210-stripped.cbl:645:645"
  node6a -->|"Yes"| node6b["Calculate payment for line 1 using
beneficiary wage index"]
  click node6b openCode "hospr210/HOSPR210-stripped.cbl:646:647"
  node6a -->|"No"| node7a{"Is BILL-REV2 '0652'?"}
  click node7a openCode "hospr210/HOSPR210-stripped.cbl:649:649"
  node7a -->|"Yes"| node7b["Calculate payment for line 2 using
beneficiary wage index"]
  click node7b openCode "hospr210/HOSPR210-stripped.cbl:650:652"
  node7a -->|"No"| node8a{"Is BILL-REV3 '0655'?"}
  click node8a openCode "hospr210/HOSPR210-stripped.cbl:654:654"
  node8a -->|"Yes"| node8b["Calculate payment for line 3 using
provider wage index"]
  click node8b openCode "hospr210/HOSPR210-stripped.cbl:655:656"
  node8a -->|"No"| node9a{"Is BILL-REV4 '0656'?"}
  click node9a openCode "hospr210/HOSPR210-stripped.cbl:658:658"
  node9a -->|"Yes"| node9b["Calculate payment for line 4 using
provider wage index"]
  click node9b openCode "hospr210/HOSPR210-stripped.cbl:659:660"
  node9a -->|"No"| node10["Sum payment rates for total"]
  click node10 openCode "hospr210/HOSPR210-stripped.cbl:662:666"
  node9b --> node10
  node8b --> node10
  node7b --> node10
  node6b --> node10
  node10 --> node11["Store payment rates and reset work
variables"]
  click node11 openCode "hospr210/HOSPR210-stripped.cbl:668:677"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section enforces business rules for 2002 payment rate calculations, including validation of billing data, application of payment formulas for each billing group, and aggregation of results. It ensures that only valid records are processed and that payment calculations follow regulatory formulas.

| Rule ID | Category        | Rule Name                                    | Description                                                                                                                                                                       | Implementation Details                                                                                                                                                                                    |
| ------- | --------------- | -------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum units per billing group              | If any billing group has more than 1000 units, the record is rejected and a rejection code of '10' is set. No further processing occurs for this record.                          | The rejection code '10' is used to indicate this error. No payment calculations are performed if this rule is triggered.                                                                                  |
| BR-002  | Data validation | Minimum units for CHC billing                | If the second billing group is CHC ('0652') and has fewer than 8 units, the record is rejected and a rejection code of '20' is set. No further processing occurs for this record. | The rejection code '20' is used to indicate this error. No payment calculations are performed if this rule is triggered.                                                                                  |
| BR-003  | Calculation     | RHC payment calculation                      | If the first billing group is RHC ('0651'), its payment is calculated as ((75.87 × beneficiary wage index) + 34.55) × units, rounded to the nearest cent.                         | The formula uses constants 75.87 and 34.55. The result is rounded and multiplied by the number of units. The output is a number representing the payment amount for this billing group.                   |
| BR-004  | Calculation     | CHC payment calculation                      | If the second billing group is CHC ('0652'), its payment is calculated as (((442.80 × beneficiary wage index) + 201.65) ÷ 24) × units, rounded to the nearest cent.               | The formula uses constants 442.80, 201.65, and divides by 24. The result is rounded and multiplied by the number of units. The output is a number representing the payment amount for this billing group. |
| BR-005  | Calculation     | IRC payment calculation                      | If the third billing group is IRC ('0655'), its payment is calculated as ((61.83 × provider wage index) + 52.39) × units, rounded to the nearest cent.                            | The formula uses constants 61.83 and 52.39. The result is rounded and multiplied by the number of units. The output is a number representing the payment amount for this billing group.                   |
| BR-006  | Calculation     | GIC payment calculation                      | If the fourth billing group is GIC ('0656'), its payment is calculated as ((314.41 × provider wage index) + 176.78) × units, rounded to the nearest cent.                         | The formula uses constants 314.41 and 176.78. The result is rounded and multiplied by the number of units. The output is a number representing the payment amount for this billing group.                 |
| BR-007  | Calculation     | Total payment calculation                    | The total payment amount is calculated as the sum of the payment rates for all four billing groups.                                                                               | The total is the sum of the four payment amounts. The output is a number representing the total payment for the record.                                                                                   |
| BR-008  | Writing Output  | Store payment rates and reset work variables | After calculation, each payment rate is stored in its corresponding output field, and the work variables are reset to zero to prepare for the next record.                        | Each payment rate is stored as a number in its respective output field. Work variables are reset to zero to avoid carryover between records.                                                              |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="631" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2002-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
088700 2002-PROCESS-DATA.
088800     IF BILL-UNITS1 > 1000 OR
088900        BILL-UNITS2 > 1000 OR
089000        BILL-UNITS3 > 1000 OR
089100        BILL-UNITS4 > 1000
089200        MOVE '10' TO BILL-RTC
089300        GO TO 2002-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="639" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the bogus data check, the code looks for CHC billing with less than 8 units. If that's true, it sets a different return code and exits. This enforces a minimum units rule for CHC billing.

```cobol
089500     IF BILL-REV2 = '0652'
089600        IF BILL-UNITS2 < 8
089700           MOVE '20' TO BILL-RTC
089800           GO TO 2002-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="645" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Now the code calculates the payment rate for the first billing group if it's RHC ('0651'), using the beneficiary wage index and a set formula. This value is stored for later summing.

```cobol
090300     IF BILL-REV1 = '0651'
090400        COMPUTE WRK-PAY-RATE1 ROUNDED =
090500         ((75.87 * BILL-BENE-WAGE-INDEX) + 34.55) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="649" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the second revenue code is CHC ('0652'), the code uses a different formula that divides by 24 before multiplying by units. This handles the CHC payment calculation for this billing group.

```cobol
090700     IF BILL-REV2 = '0652'
090800        COMPUTE WRK-PAY-RATE2 ROUNDED =
090900         (((442.80 * BILL-BENE-WAGE-INDEX)
091000                                   + 201.65) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="654" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code calculates the payment using the provider wage index and a set formula, then multiplies by the units. This plugs the IRC payment into the running total for this billing line.

```cobol
091200     IF BILL-REV3 = '0655'
091300        COMPUTE WRK-PAY-RATE3 ROUNDED =
091400         ((61.83 * BILL-PROV-WAGE-INDEX) + 52.39) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="658" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses the provider wage index and a higher set of constants to calculate the payment, then multiplies by the units. This covers the GIC payment for the billing group.

```cobol
091600     IF BILL-REV4 = '0656'
091700        COMPUTE WRK-PAY-RATE4 ROUNDED =
091800         ((314.41 * BILL-PROV-WAGE-INDEX) + 176.78) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="662" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
092000     COMPUTE BILL-PAY-AMT-TOTAL =
092100             WRK-PAY-RATE1 +
092200             WRK-PAY-RATE2 +
092300             WRK-PAY-RATE3 +
092400             WRK-PAY-RATE4.
092500
092600     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
092700     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
092800     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
092900     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
093000
093100
093200     MOVE ZEROES TO WRK-PAY-RATE1
093300                     WRK-PAY-RATE2
093400                     WRK-PAY-RATE3
093500                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2001A Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is BILL-FROM-DATE > 20010331?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:325:325"
    node1 -->|"Yes"| node2["Process billing data
(2001A-PROCESS-DATA)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:326:327"
    node2 --> node3["GOBACK"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:328:328"
    node1 -->|"No"| node3

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which billing logic to apply based on the billing date, ensuring that claims are processed according to the correct set of business rules for their period.

| Rule ID | Category        | Rule Name                     | Description                                                                                           | Implementation Details                                                                                                           |
| ------- | --------------- | ----------------------------- | ----------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2001A Billing Logic Selection | If the billing date is after March 31, 2001, the 2001A billing logic is applied to process the claim. | The threshold date is 20010331, representing March 31, 2001. The billing date is compared as a numeric value in CCYYMMDD format. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="325" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. The code checks if the billing date is after 20010331. If so, it calls the 2001A payment logic to use the right formulas for claims from that period. This keeps the yearly rules separated and accurate.

```cobol
053300     IF BILL-FROM-DATE  > 20010331
053400        PERFORM 2001A-PROCESS-DATA
053500           THRU 2001A-EXIT
053600        GOBACK.
```

---

</SwmSnippet>

## Calculating 2001A Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing billing data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:580:580"
    node1 --> node2{"Are any billing units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:581:586"
    node2 -->|"Yes"| node3["Set rejection code '10' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:585:586"
    node2 -->|"No"| node4{"Is second billing line '0652' and units
< 8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:588:591"
    node4 -->|"Yes"| node5["Set rejection code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:590:591"
    node4 -->|"No"| node6["Calculate payment for each billing line
if revenue code matches"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:594:609"
    node6 --> node7["Sum payments and assign to total"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:611:615"
    node7 --> node8["Assign payments to output fields"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:617:620"
    node8 --> node9["Reset working payment rates"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:623:626"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates billing data and calculates payment rates for four billing lines, enforcing business rules for unit limits and minimums, and applying specific formulas for each billing type.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                    | Implementation Details                                                                                                                                         |
| ------- | --------------- | ----------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum units rejection       | If any billing line has more than 1000 units, the record is rejected and a rejection code '10' is assigned.                                    | The maximum allowed units per billing line is 1000. The rejection code assigned is '10'.                                                                       |
| BR-002  | Data validation | Minimum CHC units enforcement | If the second billing line is CHC ('0652') and has fewer than 8 units, the record is rejected and a rejection code '20' is assigned.           | The minimum allowed units for CHC billing ('0652') is 8. The rejection code assigned is '20'.                                                                  |
| BR-003  | Calculation     | RHC payment calculation       | For RHC billing ('0651'), payment is calculated as ((73.47 × beneficiary wage index) + 33.46) × units, rounded to two decimal places.          | Formula: ((73.47 × beneficiary wage index) + 33.46) × units. Payment is rounded to two decimal places. Output format: number with two decimal places.          |
| BR-004  | Calculation     | CHC payment calculation       | For CHC billing ('0652'), payment is calculated as (((428.84 × beneficiary wage index) + 195.29) ÷ 24) × units, rounded to two decimal places. | Formula: (((428.84 × beneficiary wage index) + 195.29) ÷ 24) × units. Payment is rounded to two decimal places. Output format: number with two decimal places. |
| BR-005  | Calculation     | IRC payment calculation       | For IRC billing ('0655'), payment is calculated as ((59.88 × provider wage index) + 50.74) × units, rounded to two decimal places.             | Formula: ((59.88 × provider wage index) + 50.74) × units. Payment is rounded to two decimal places. Output format: number with two decimal places.             |
| BR-006  | Calculation     | GIC payment calculation       | For GIC billing ('0656'), payment is calculated as ((304.49 × provider wage index) + 171.20) × units, rounded to two decimal places.           | Formula: ((304.49 × provider wage index) + 171.20) × units. Payment is rounded to two decimal places. Output format: number with two decimal places.           |
| BR-007  | Calculation     | Total payment summing         | The total payment amount is calculated as the sum of all individual billing line payments.                                                     | The total payment is the sum of up to four billing line payments. Output format: number with two decimal places.                                               |
| BR-008  | Writing Output  | Assign payment to output      | Each calculated payment amount is assigned to its corresponding output field for the billing line.                                             | Each output field receives the calculated payment for its billing line. Output format: number with two decimal places.                                         |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="580" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2001A-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
083100 2001A-PROCESS-DATA.
083200     IF BILL-UNITS1 > 1000 OR
083300        BILL-UNITS2 > 1000 OR
083400        BILL-UNITS3 > 1000 OR
083500        BILL-UNITS4 > 1000
083600        MOVE '10' TO BILL-RTC
083700        GO TO 2001A-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="588" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the bogus data check, the code looks for CHC billing with less than 8 units. If that's true, it sets a different return code and exits. This enforces a minimum units rule for CHC billing.

```cobol
083900     IF BILL-REV2 = '0652'
084000        IF BILL-UNITS2 < 8
084100           MOVE '20' TO BILL-RTC
084200           GO TO 2001A-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="594" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is RHC ('0651'), the code calculates the payment using the beneficiary wage index and a set formula, then multiplies by the units. The result is stored for later summing.

```cobol
084700     IF BILL-REV1 = '0651'
084800        COMPUTE WRK-PAY-RATE1 ROUNDED =
084900         ((73.47 * BILL-BENE-WAGE-INDEX) + 33.46) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="598" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This handles the CHC payment calculation for this billing group.

```cobol
085100     IF BILL-REV2 = '0652'
085200        COMPUTE WRK-PAY-RATE2 ROUNDED =
085300         (((428.84 * BILL-BENE-WAGE-INDEX)
085400                                   + 195.29) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="603" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code calculates the payment using the provider wage index and a set formula, then multiplies by the units. This plugs the IRC payment into the running total for this billing line.

```cobol
085600     IF BILL-REV3 = '0655'
085700        COMPUTE WRK-PAY-RATE3 ROUNDED =
085800         ((59.88 * BILL-PROV-WAGE-INDEX) + 50.74) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="607" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses the provider wage index and a higher set of constants to calculate the payment, then multiplies by the units. This covers the GIC payment for the billing group.

```cobol
086000     IF BILL-REV4 = '0656'
086100        COMPUTE WRK-PAY-RATE4 ROUNDED =
086200         ((304.49 * BILL-PROV-WAGE-INDEX) + 171.20) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="611" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
086400     COMPUTE BILL-PAY-AMT-TOTAL =
086500             WRK-PAY-RATE1 +
086600             WRK-PAY-RATE2 +
086700             WRK-PAY-RATE3 +
086800             WRK-PAY-RATE4.
086900
087000     MOVE WRK-PAY-RATE1       TO  BILL-PAY-AMT1.
087100     MOVE WRK-PAY-RATE2       TO  BILL-PAY-AMT2.
087200     MOVE WRK-PAY-RATE3       TO  BILL-PAY-AMT3.
087300     MOVE WRK-PAY-RATE4       TO  BILL-PAY-AMT4.
087400
087500
087600     MOVE ZEROES TO WRK-PAY-RATE1
087700                     WRK-PAY-RATE2
087800                     WRK-PAY-RATE3
087900                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2001 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
  node1{"Is bill from date > 2000-09-30?"}
  click node1 openCode "hospr210/HOSPR210-stripped.cbl:331:331"
  node1 -->|"Yes"| node2["Process billing data (for bills after
2000-09-30)"]
  click node2 openCode "hospr210/HOSPR210-stripped.cbl:332:333"
  node2 --> node3["End"]
  click node3 openCode "hospr210/HOSPR210-stripped.cbl:334:334"
  node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines whether to apply the 2001 billing logic to a claim based on the bill's 'from date'. It ensures that claims from after September 30, 2000, are processed using updated business rules.

| Rule ID | Category        | Rule Name                 | Description                                                                                          | Implementation Details                                                                                                             |
| ------- | --------------- | ------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 2001 billing logic cutoff | Claims with a bill 'from date' after September 30, 2000, are processed using the 2001 billing logic. | The cutoff date is 20000930 (YYYYMMDD format). Only claims with a 'from date' after this value are processed using the 2001 logic. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="331" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. The code checks if the billing date is after 20000930. If so, it calls the 2001 payment logic to use the right formulas for claims from that period. This keeps the yearly rules separated and accurate.

```cobol
054200     IF BILL-FROM-DATE  > 20000930
054300        PERFORM 2001-PROCESS-DATA
054400           THRU 2001-EXIT
054500        GOBACK.
```

---

</SwmSnippet>

## Calculating 2001 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing bill"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:529:529"
    node1 --> node2{"Any bill units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:530:533"
    node2 -->|"Yes"| node3["Set rejection code '10' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:534:535"
    node2 -->|"No"| node4{"Is BILL-REV2 '0652' and units < 8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:537:538"
    node4 -->|"Yes"| node5["Set rejection code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:539:540"
    node4 -->|"No"| node6["Calculate payment rates for lines with
matching codes"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:543:558"
    node6 --> node7["Sum payment rates and assign to output
fields"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:560:569"
    node7 --> node8["Reset working payment rates"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:572:575"

    %% Parallel conditional calculations for payment rates
    subgraph calc1["Calculate payment rates"]
      node6 --> node9{"BILL-REV1 = '0651'?"}
      click node9 openCode "hospr210/HOSPR210-stripped.cbl:543:543"
      node9 -->|"Yes"| node10["Payment rate 1: (69.97 × wage index +
31.87) × units1"]
      click node10 openCode "hospr210/HOSPR210-stripped.cbl:544:545"
      node9 -->|"No"| node11["Skip"]
      node6 --> node12{"BILL-REV2 = '0652'?"}
      click node12 openCode "hospr210/HOSPR210-stripped.cbl:547:547"
      node12 -->|"Yes"| node13["Payment rate 2: ((408.42 × wage index +
185.99) ÷ 24) × units2"]
      click node13 openCode "hospr210/HOSPR210-stripped.cbl:548:550"
      node12 -->|"No"| node14["Skip"]
      node6 --> node15{"BILL-REV3 = '0655'?"}
      click node15 openCode "hospr210/HOSPR210-stripped.cbl:552:552"
      node15 -->|"Yes"| node16["Payment rate 3: (57.03 × wage index +
48.32) × units3"]
      click node16 openCode "hospr210/HOSPR210-stripped.cbl:553:554"
      node15 -->|"No"| node17["Skip"]
      node6 --> node18{"BILL-REV4 = '0656'?"}
      click node18 openCode "hospr210/HOSPR210-stripped.cbl:556:556"
      node18 -->|"Yes"| node19["Payment rate 4: (289.99 × wage index +
163.05) × units4"]
      click node19 openCode "hospr210/HOSPR210-stripped.cbl:557:558"
      node18 -->|"No"| node20["Skip"]
    end

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section enforces business rules for 2001 payment rate calculations, including validation of billing units and computation of payment amounts for specific revenue codes using defined formulas.

| Rule ID | Category        | Rule Name                      | Description                                                                                                                                                         | Implementation Details                                                                                                                                                     |
| ------- | --------------- | ------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum billing units limit    | If any billing units for the four billing lines exceed 1000, the record is rejected and a rejection code of '10' is set.                                            | The maximum allowed units per billing line is 1000. The rejection code is '10', which is a two-character string.                                                           |
| BR-002  | Data validation | Minimum CHC units requirement  | If the second billing line's revenue code is '0652' and its units are less than 8, the record is rejected and a rejection code of '20' is set.                      | The minimum allowed units for CHC billing (revenue code '0652') is 8. The rejection code is '20', which is a two-character string.                                         |
| BR-003  | Calculation     | RHC payment calculation        | If the first billing line's revenue code is '0651', the payment amount for that line is calculated as ((69.97 × beneficiary wage index) + 31.87) × units.           | The formula is: ((69.97 × wage index) + 31.87) × units. The wage index is a decimal number. The result is rounded and stored as a number with two decimal places.          |
| BR-004  | Calculation     | CHC payment calculation        | If the second billing line's revenue code is '0652', the payment amount for that line is calculated as (((408.42 × beneficiary wage index) + 185.99) ÷ 24) × units. | The formula is: (((408.42 × wage index) + 185.99) ÷ 24) × units. The wage index is a decimal number. The result is rounded and stored as a number with two decimal places. |
| BR-005  | Calculation     | IRC payment calculation        | If the third billing line's revenue code is '0655', the payment amount for that line is calculated as ((57.03 × provider wage index) + 48.32) × units.              | The formula is: ((57.03 × wage index) + 48.32) × units. The wage index is a decimal number. The result is rounded and stored as a number with two decimal places.          |
| BR-006  | Calculation     | GIC payment calculation        | If the fourth billing line's revenue code is '0656', the payment amount for that line is calculated as ((289.99 × provider wage index) + 163.05) × units.           | The formula is: ((289.99 × wage index) + 163.05) × units. The wage index is a decimal number. The result is rounded and stored as a number with two decimal places.        |
| BR-007  | Calculation     | Total payment calculation      | The total payment amount is calculated as the sum of the four individual payment rates.                                                                             | The total is the sum of the four payment rates. The result is stored as a number with two decimal places.                                                                  |
| BR-008  | Writing Output  | Assign payment rates to output | Each calculated payment rate is assigned to its corresponding output field for the billing record.                                                                  | Each payment rate is stored as a number with two decimal places in its respective output field.                                                                            |
| BR-009  | Technical Step  | Reset payment rate variables   | After processing a record, all working payment rate variables are reset to zero to prepare for the next record.                                                     | All working payment rate variables are set to zero.                                                                                                                        |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="529" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2001-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
077500 2001-PROCESS-DATA.
077600     IF BILL-UNITS1 > 1000 OR
077700        BILL-UNITS2 > 1000 OR
077800        BILL-UNITS3 > 1000 OR
077900        BILL-UNITS4 > 1000
078000        MOVE '10' TO BILL-RTC
078100        GO TO 2001-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="537" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the bogus data check, the code looks for CHC billing with less than 8 units. If that's true, it sets a different return code and exits. This enforces a minimum units rule for CHC billing.

```cobol
078300     IF BILL-REV2 = '0652'
078400        IF BILL-UNITS2 < 8
078500           MOVE '20' TO BILL-RTC
078600           GO TO 2001-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="543" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is RHC ('0651'), the code calculates the payment using the beneficiary wage index and a set formula, then multiplies by the units. The result is stored for later summing.

```cobol
079100     IF BILL-REV1 = '0651'
079200        COMPUTE WRK-PAY-RATE1 ROUNDED =
079300         ((69.97 * BILL-BENE-WAGE-INDEX) + 31.87) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="547" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This handles the CHC payment calculation for this billing group.

```cobol
079500     IF BILL-REV2 = '0652'
079600        COMPUTE WRK-PAY-RATE2 ROUNDED =
079700         (((408.42 * BILL-BENE-WAGE-INDEX)
079800                                   + 185.99) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="552" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code calculates the payment using the provider wage index and a set formula, then multiplies by the units. This plugs the IRC payment into the running total for this billing line.

```cobol
080000     IF BILL-REV3 = '0655'
080100        COMPUTE WRK-PAY-RATE3 ROUNDED =
080200         ((57.03 * BILL-PROV-WAGE-INDEX) + 48.32) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="556" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses the provider wage index and a higher set of constants to calculate the payment, then multiplies by the units. This covers the GIC payment for the billing group.

```cobol
080400     IF BILL-REV4 = '0656'
080500        COMPUTE WRK-PAY-RATE4 ROUNDED =
080600         ((289.99 * BILL-PROV-WAGE-INDEX) + 163.05) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="560" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
080800     COMPUTE BILL-PAY-AMT-TOTAL =
080900             WRK-PAY-RATE1 +
081000             WRK-PAY-RATE2 +
081100             WRK-PAY-RATE3 +
081200             WRK-PAY-RATE4.
081300
081400     MOVE WRK-PAY-RATE1 TO  BILL-PAY-AMT1.
081500     MOVE WRK-PAY-RATE2 TO  BILL-PAY-AMT2.
081600     MOVE WRK-PAY-RATE3 TO  BILL-PAY-AMT3.
081700     MOVE WRK-PAY-RATE4 TO  BILL-PAY-AMT4.
081800
081900
082000     MOVE ZEROES TO WRK-PAY-RATE1
082100                     WRK-PAY-RATE2
082200                     WRK-PAY-RATE3
082300                     WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Branching to 2000 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date (BILL-FROM-DATE) after
1999-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:337:337"
    node1 -->|"Yes"| node2["Process billing data (2000-PROCESS-DATA)"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:338:339"
    node2 --> node3["End program (GOBACK)"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:340:340"
    node1 -->|"No"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which billing logic to apply based on the billing date, ensuring that claims are processed according to the correct set of business rules for their period.

| Rule ID | Category        | Rule Name                    | Description                                                                                                                                      | Implementation Details                                                                     |
| ------- | --------------- | ---------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | 2000 billing logic selection | If the billing date is after September 30, 1999, the program applies the 2000 billing logic to process the claim.                                | The cutoff date is September 30, 1999, represented as 19990930 in CCYYMMDD numeric format. |
| BR-002  | Decision Making | Pre-2000 billing exclusion   | If the billing date is on or before September 30, 1999, the program does not process the claim with the 2000 billing logic and ends the program. | The cutoff date is September 30, 1999, represented as 19990930 in CCYYMMDD numeric format. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="337" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. The code checks if the billing date is after 19990930. If so, it calls the 2000 payment logic to use the right formulas for claims from that period. This keeps the yearly rules separated and accurate.

```cobol
055100     IF BILL-FROM-DATE  > 19990930
055200        PERFORM 2000-PROCESS-DATA
055300           THRU 2000-EXIT
055400        GOBACK.
```

---

</SwmSnippet>

## Calculating 2000 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing billing data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:478:478"
    node1 --> node2{"Are any units > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:479:482"
    node2 -->|"Yes"| node3["Reject claim: Excessive units"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:483:484"
    node2 -->|"No"| node4{"Is service code '0652' with units < 8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:486:487"
    node4 -->|"Yes"| node5["Reject claim: Insufficient units for
'0652'"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:488:489"
    node4 -->|"No"| node6{"Are service codes present?"}
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:492:505"
    node6 -->|"0651"| node7["Calculate payment for '0651'
(beneficiary wage index)"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:493:494"
    node6 -->|"0652"| node8["Calculate payment for '0652'
(beneficiary wage index)"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:497:499"
    node6 -->|"0655"| node9["Calculate payment for '0655' (provider
wage index)"]
    click node9 openCode "hospr210/HOSPR210-stripped.cbl:502:503"
    node6 -->|"0656"| node10["Calculate payment for '0656' (provider
wage index)"]
    click node10 openCode "hospr210/HOSPR210-stripped.cbl:506:507"
    node7 --> node11["Sum payments for total amount"]
    node8 --> node11
    node9 --> node11
    node10 --> node11
    click node11 openCode "hospr210/HOSPR210-stripped.cbl:509:513"
    node11 --> node12["Store payment results"]
    click node12 openCode "hospr210/HOSPR210-stripped.cbl:515:518"
    node12 --> node13["Reset intermediate payment values"]
    click node13 openCode "hospr210/HOSPR210-stripped.cbl:521:524"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section validates billing data and calculates payment amounts for claims based on revenue codes and unit counts, enforcing business rules for claim acceptance and payment computation.

| Rule ID | Category        | Rule Name                         | Description                                                                                                                                                                                               | Implementation Details                                                                                                                                                   |
| ------- | --------------- | --------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Data validation | Excessive units rejection         | Claims with any billing group having more than 1000 units are rejected as excessive and not processed further.                                                                                            | The maximum allowed units per billing group is 1000. If exceeded, the claim is rejected and a rejection code '10' is set. No payment calculation occurs for such claims. |
| BR-002  | Data validation | Minimum units for CHC rejection   | Claims with CHC billing (service code '0652') and fewer than 8 units are rejected as insufficient and not processed further.                                                                              | The minimum allowed units for CHC billing is 8. If fewer, the claim is rejected and a rejection code '20' is set. No payment calculation occurs for such claims.         |
| BR-003  | Calculation     | RHC payment calculation           | For RHC billing (service code '0651'), payment is calculated using the formula: ((68.00 × beneficiary wage index) + 30.96) × units. The result is rounded and stored for later summing.                   | Payment formula: ((68.00 × beneficiary wage index) + 30.96) × units. Result is rounded and stored as a number with up to 6 digits and 2 decimal places.                  |
| BR-004  | Calculation     | CHC payment calculation           | For CHC billing (service code '0652'), payment is calculated using the formula: (((396.86 × beneficiary wage index) + 180.73) / 24) × units. The result is rounded and stored for later summing.          | Payment formula: (((396.86 × beneficiary wage index) + 180.73) / 24) × units. Result is rounded and stored as a number with up to 6 digits and 2 decimal places.         |
| BR-005  | Calculation     | IRC payment calculation           | For IRC billing (service code '0655'), payment is calculated using the formula: ((55.41 × provider wage index) + 46.96) × units. The result is rounded and stored for later summing.                      | Payment formula: ((55.41 × provider wage index) + 46.96) × units. Result is rounded and stored as a number with up to 6 digits and 2 decimal places.                     |
| BR-006  | Calculation     | GIC payment calculation           | For GIC billing (service code '0656'), payment is calculated using the formula: ((281.78 × provider wage index) + 158.44) × units. The result is rounded and stored for later summing.                    | Payment formula: ((281.78 × provider wage index) + 158.44) × units. Result is rounded and stored as a number with up to 6 digits and 2 decimal places.                   |
| BR-007  | Writing Output  | Total payment summing and storing | The total payment amount is calculated as the sum of all individual payment amounts for the billing groups. Each payment amount is stored in its designated field, and the total is stored for the claim. | Total payment is the sum of up to four payment amounts. Each payment amount and the total are stored as numbers with up to 6 digits and 2 decimal places.                |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="478" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `2000-PROCESS-DATA`, the code immediately checks if any billing units are over 1000. If so, it sets a return code and exits, blocking any further processing for records that look bogus.

```cobol
071900 2000-PROCESS-DATA.
072000     IF BILL-UNITS1 > 1000 OR
072100        BILL-UNITS2 > 1000 OR
072200        BILL-UNITS3 > 1000 OR
072300        BILL-UNITS4 > 1000
072400        MOVE '10'              TO BILL-RTC
072500        GO TO 2000-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="486" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the bogus data check, the code looks for CHC billing with less than 8 units. If that's true, it sets a different return code and exits. This enforces a minimum units rule for CHC billing.

```cobol
072700     IF BILL-REV2 = '0652'
072800        IF BILL-UNITS2 < 8
072900           MOVE '20'           TO BILL-RTC
073000           GO TO 2000-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="492" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If the first revenue code is RHC ('0651'), the code calculates the payment using the beneficiary wage index and a set formula, then multiplies by the units. The result is stored for later summing.

```cobol
073500     IF BILL-REV1 = '0651'
073600        COMPUTE WRK-PAY-RATE1 ROUNDED =
073700         ((68.00 * BILL-BENE-WAGE-INDEX) + 30.96) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="496" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For CHC billing ('0652'), the code uses a formula that divides by 24 before multiplying by units. This handles the CHC payment calculation for this billing group.

```cobol
073900     IF BILL-REV2 = '0652'
074000        COMPUTE WRK-PAY-RATE2 ROUNDED =
074100         (((396.86 * BILL-BENE-WAGE-INDEX)
074200                                   + 180.73) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="501" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For IRC billing ('0655'), the code calculates the payment using the provider wage index and a set formula, then multiplies by the units. This plugs the IRC payment into the running total for this billing line.

```cobol
074400     IF BILL-REV3 = '0655'
074500        COMPUTE WRK-PAY-RATE3 ROUNDED =
074600         ((55.41 * BILL-PROV-WAGE-INDEX) + 46.96) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="505" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

For GIC billing ('0656'), the code uses the provider wage index and a higher set of constants to calculate the payment, then multiplies by the units. This covers the GIC payment for the billing group.

```cobol
074800     IF BILL-REV4 = '0656'
074900        COMPUTE WRK-PAY-RATE4 ROUNDED =
075000         ((281.78 * BILL-PROV-WAGE-INDEX) + 158.44) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="509" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the payment rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This wraps up the calculation for the current record and preps for the next one.

```cobol
075200     COMPUTE BILL-PAY-AMT-TOTAL =
075300             WRK-PAY-RATE1 +
075400             WRK-PAY-RATE2 +
075500             WRK-PAY-RATE3 +
075600             WRK-PAY-RATE4.
075700
075800     MOVE WRK-PAY-RATE1        TO BILL-PAY-AMT1.
075900     MOVE WRK-PAY-RATE2        TO BILL-PAY-AMT2.
076000     MOVE WRK-PAY-RATE3        TO BILL-PAY-AMT3.
076100     MOVE WRK-PAY-RATE4        TO BILL-PAY-AMT4.
076200
076300
076400     MOVE ZEROES               TO WRK-PAY-RATE1
076500                                  WRK-PAY-RATE2
076600                                  WRK-PAY-RATE3
076700                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Dispatching to 1999 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1{"Is bill date (BILL-FROM-DATE) after
1998-09-30?"}
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:343:346"
    node1 -->|"After 1998-09-30"| node2["Process billing data using 1999 logic"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:344:345"
    node2 --> node3["Finish operation"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:346:346"
    node1 -->|"On or before 1998-09-30"| node3
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines which billing logic to apply based on the bill date, ensuring claims are processed according to the correct year's rules.

| Rule ID | Category        | Rule Name                   | Description                                                                                          | Implementation Details                                                                                                                         |
| ------- | --------------- | --------------------------- | ---------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Decision Making | 1999 billing logic dispatch | If the bill date is after September 30, 1998, process the billing data using the 1999 billing logic. | The bill date is compared as a numeric value in the format CCYYMMDD. The cutoff date is 19980930. No other fields are considered in this rule. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="343" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. Here, the code checks if the billing date is after September 1998. If so, it calls the 1999 billing logic. This is the next step in the date-based dispatch chain, making sure the correct year's rules are applied for the claim.

```cobol
056000     IF BILL-FROM-DATE  > 19980930
056100        PERFORM 1999-PROCESS-DATA
056200           THRU 1999-EXIT
056300        GOBACK.
```

---

</SwmSnippet>

## Calculating 1999 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing billing data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:427:427"
    node1 --> node2{"Any line item quantity > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:428:431"
    node2 -->|"Yes"| node3["Set outcome code '10' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:432:433"
    node2 -->|"No"| node4{"Is BILL-REV2 = '0652' and BILL-UNITS2 <
8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:435:436"
    node4 -->|"Yes"| node5["Set outcome code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:437:438"
    node4 -->|"No"| node6["Compute payment rates for qualifying
lines"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:441:456"
    node6 --> node7["Compute total payment and move rates to
fields"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:458:467"
    node7 --> node8["Reset computed rates"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:470:473"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section calculates 1999 payment rates for billing lines, enforcing validation and applying specific formulas for each billing type. It ensures only valid data is processed and produces payment amounts for each line and a total.

| Rule ID | Category        | Rule Name                             | Description                                                                                                                                                        | Implementation Details                                                                                                                         |
| ------- | --------------- | ------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Quantity limit validation             | If any billing line item quantity exceeds 1000, the outcome code is set to '10' and processing stops for this record.                                              | The outcome code '10' is used to indicate invalid quantity. The outcome code is a string value assigned to the result field.                   |
| BR-002  | Data validation | Minimum units for CHC billing         | If the second billing line has revenue code '0652' and quantity less than 8, the outcome code is set to '20' and processing stops for this record.                 | The outcome code '20' is used to indicate insufficient units for CHC billing. The outcome code is a string value assigned to the result field. |
| BR-003  | Calculation     | RHC payment rate calculation          | For RHC billing lines with revenue code '0651', the payment rate is calculated as (wage index × 66.72 + 30.39) × quantity, rounded to the nearest cent.            | The formula uses constants 66.72 and 30.39. The result is rounded and stored as a number with two decimal places.                              |
| BR-004  | Calculation     | CHC payment rate calculation          | For CHC billing lines with revenue code '0652', the payment rate is calculated as ((wage index × 389.46 + 177.36) ÷ 24) × quantity, rounded to the nearest cent.   | The formula uses constants 389.46, 177.36, and 24. The result is rounded and stored as a number with two decimal places.                       |
| BR-005  | Calculation     | IRC payment rate calculation          | For IRC billing lines with revenue code '0655', the payment rate is calculated as (provider wage index × 54.38 + 46.08) × quantity, rounded to the nearest cent.   | The formula uses constants 54.38 and 46.08. The result is rounded and stored as a number with two decimal places.                              |
| BR-006  | Calculation     | GIC payment rate calculation          | For GIC billing lines with revenue code '0656', the payment rate is calculated as (provider wage index × 276.53 + 155.48) × quantity, rounded to the nearest cent. | The formula uses constants 276.53 and 155.48. The result is rounded and stored as a number with two decimal places.                            |
| BR-007  | Calculation     | Total payment calculation             | The total payment amount is calculated as the sum of all computed payment rates for qualifying billing lines.                                                      | The total payment is a number with two decimal places, representing the sum of individual payment rates.                                       |
| BR-008  | Writing Output  | Assign payment rates to output fields | Each computed payment rate is moved to its corresponding billing field for output.                                                                                 | Each payment rate is stored as a number with two decimal places in its respective output field.                                                |
| BR-009  | Technical Step  | Reset intermediate payment rates      | After payment rates are assigned, all intermediate payment rate fields are reset to zero to avoid carryover between records.                                       | Intermediate payment rate fields are set to zero after assignment.                                                                             |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="427" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `1999-PROCESS-DATA`, the first thing the code does is check if any billing units are over 1000. If so, it sets BILL-RTC to '10' and exits. This is a hard stop for obviously bad or out-of-bounds data.

```cobol
066300 1999-PROCESS-DATA.
066400     IF BILL-UNITS1 > 1000 OR
066500        BILL-UNITS2 > 1000 OR
066600        BILL-UNITS3 > 1000 OR
066700        BILL-UNITS4 > 1000
066800        MOVE '10'              TO BILL-RTC
066900        GO TO 1999-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="435" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the >1000 units check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
067100     IF BILL-REV2 = '0652'
067200        IF BILL-UNITS2 < 8
067300           MOVE '20'           TO BILL-RTC
067400           GO TO 1999-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="441" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV1 is '0651', the code calculates WRK-PAY-RATE1 using the 1999 RHC formula: wage index times 66.72, plus 30.39, then multiplied by units. The result is rounded for payment.

```cobol
067900     IF BILL-REV1 = '0651'
068000        COMPUTE WRK-PAY-RATE1 ROUNDED =
068100         ((66.72 * BILL-BENE-WAGE-INDEX) + 30.39) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="445" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV2 is '0652', the code computes WRK-PAY-RATE2 using the CHC formula: wage index times 389.46, plus 177.36, divided by 24, then multiplied by units. This normalizes the rate for CHC billing.

```cobol
068300     IF BILL-REV2 = '0652'
068400        COMPUTE WRK-PAY-RATE2 ROUNDED =
068500         (((389.46 * BILL-BENE-WAGE-INDEX)
068600                                   + 177.36) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="450" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV3 is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index: 54.38 times wage index, plus 46.08, then multiplied by units. This is for IRC billing.

```cobol
068800     IF BILL-REV3 = '0655'
068900        COMPUTE WRK-PAY-RATE3 ROUNDED =
069000         ((54.38 * BILL-PROV-WAGE-INDEX) + 46.08) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="454" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV4 is '0656', the code computes WRK-PAY-RATE4 using the provider wage index: 276.53 times wage index, plus 155.48, then multiplied by units. This covers GIC billing.

```cobol
069200     IF BILL-REV4 = '0656'
069300        COMPUTE WRK-PAY-RATE4 ROUNDED =
069400         ((276.53 * BILL-PROV-WAGE-INDEX) + 155.48) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="458" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
069600     COMPUTE BILL-PAY-AMT-TOTAL =
069700             WRK-PAY-RATE1 +
069800             WRK-PAY-RATE2 +
069900             WRK-PAY-RATE3 +
070000             WRK-PAY-RATE4.
070100
070200     MOVE WRK-PAY-RATE1        TO BILL-PAY-AMT1.
070300     MOVE WRK-PAY-RATE2        TO BILL-PAY-AMT2.
070400     MOVE WRK-PAY-RATE3        TO BILL-PAY-AMT3.
070500     MOVE WRK-PAY-RATE4        TO BILL-PAY-AMT4.
070600
070700
070800     MOVE ZEROES               TO WRK-PAY-RATE1
070900                                  WRK-PAY-RATE2
071000                                  WRK-PAY-RATE3
071100                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

## Dispatching to 1998 Billing Logic

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start main processing"] --> node2["Process billing/claim data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:349:349"
    node2 --> node3["Complete program"]
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:349:350"
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:352:352"

classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section ensures that billing and claim data with dates not matching newer cutoffs are processed using the 1998 billing logic, maintaining support for legacy claims.

| Rule ID | Category        | Rule Name                     | Description                                                                                                                                                                                   | Implementation Details                                                                                                                                                                                             |
| ------- | --------------- | ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| BR-001  | Decision Making | Legacy billing logic fallback | When billing or claim data does not match newer cutoff dates, processing is dispatched to the 1998 billing logic to ensure legacy claims are handled according to established business rules. | This rule ensures that legacy claims are processed using the 1998 billing logic. No specific output format or constants are defined in this section; the format and calculations are handled by the invoked logic. |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="349" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

We're back in PROCEDURE-DIVISION. If the billing date doesn't match any of the newer cutoffs, the code calls the 1998 billing logic. This is the final fallback, making sure even the oldest supported claims get processed with the right rules.

```cobol
056900     PERFORM 1998-PROCESS-DATA
057000        THRU 1998-EXIT
057100
057200     GOBACK.
```

---

</SwmSnippet>

# Calculating 1998 Payment Rates

```mermaid
%%{init: {"flowchart": {"defaultRenderer": "elk"}} }%%
flowchart TD
    node1["Start processing bill data"]
    click node1 openCode "hospr210/HOSPR210-stripped.cbl:376:376"
    node1 --> node2{"Are any BILL-UNITS1-4 > 1000?"}
    click node2 openCode "hospr210/HOSPR210-stripped.cbl:378:381"
    node2 -->|"Yes"| node3["Set return code '10' and exit"]
    click node3 openCode "hospr210/HOSPR210-stripped.cbl:382:383"
    node2 -->|"No"| node4{"Is BILL-REV2 = '0652' and BILL-UNITS2 <
8?"}
    click node4 openCode "hospr210/HOSPR210-stripped.cbl:385:386"
    node4 -->|"Yes"| node5["Set return code '20' and exit"]
    click node5 openCode "hospr210/HOSPR210-stripped.cbl:387:388"
    node4 -->|"No"| node6["Calculate payment rates for each present
service code (0651, 0652, 0655, 0656)"]
    click node6 openCode "hospr210/HOSPR210-stripped.cbl:391:406"
    node6 --> node7["Sum payment rates for total payment
amount"]
    click node7 openCode "hospr210/HOSPR210-stripped.cbl:408:412"
    node7 --> node8["Store payment rates in bill and reset
working variables"]
    click node8 openCode "hospr210/HOSPR210-stripped.cbl:414:422"
classDef HeadingStyle fill:#777777,stroke:#333,stroke-width:2px;
```

This section determines the payment rates for hospice billing records for the year 1998, applying specific validation and calculation rules based on the input data. It ensures that only valid records are processed for payment and that each service code is paid according to its designated formula.

| Rule ID | Category        | Rule Name                        | Description                                                                                                                                                                                          | Implementation Details                                                                                                                                    |
| ------- | --------------- | -------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR-001  | Data validation | Maximum billing units validation | If any of the four billing unit counts exceeds 1000, the record is rejected and a return code of '10' is set.                                                                                        | The maximum allowed units per group is 1000. If exceeded, the process stops and a return code of '10' is set. No payment calculation occurs.              |
| BR-002  | Data validation | Minimum units for CHC billing    | If the second revenue code is '0652' and its unit count is less than 8, the record is rejected and a return code of '20' is set.                                                                     | For revenue code '0652', a minimum of 8 units is required. If not met, the process stops and a return code of '20' is set. No payment calculation occurs. |
| BR-003  | Calculation     | Service code payment calculation | For each present service code, the payment amount is calculated using a specific formula based on the code and wage index, then multiplied by the number of units and rounded to two decimal places. | \- For '0651': (65.80 × beneficiary wage index + 29.97) × units                                                                                           |

- For '0652': ((384.08 × beneficiary wage index + 174.91) ÷ 24) × units
- For '0655': (53.63 × provider wage index + 45.44) × units
- For '0656': (272.71 × provider wage index + 153.34) × units All results are rounded to two decimal places. | | BR-004  | Calculation     | Total payment calculation              | The total payment amount is the sum of the payment amounts for all present service codes.                                                                                                            | The total payment is a numeric value with two decimal places, equal to the sum of the individual payment amounts for the four service codes.                                                                                                                                                                    | | BR-005  | Writing Output  | Store payment and reset working values | After calculation, each payment amount is stored in its respective billing field, and the working payment rate variables are reset to zero to ensure data integrity for subsequent records.          | Each payment amount is stored as a numeric value with two decimal places in its respective field. Working payment rate values are reset to zero after storing.                                                                                                                                                  |

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="376" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

In `1998-PROCESS-DATA`, the code starts with a hard check for any billing units over 1000. If any group is over, it sets BILL-RTC to '10' and exits. This blocks obviously bad data before any payment logic runs.

```cobol
060700 1998-PROCESS-DATA.
060800
060900     IF BILL-UNITS1 > 1000 OR
061000        BILL-UNITS2 > 1000 OR
061100        BILL-UNITS3 > 1000 OR
061200        BILL-UNITS4 > 1000
061300        MOVE '10'              TO BILL-RTC
061400        GO TO 1998-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="385" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

Right after the >1000 units check, the code looks for revenue code '0652' with less than 8 units. If that's true, it sets BILL-RTC to '20' and exits. This enforces a minimum units rule for CHC billing.

```cobol
061600     IF BILL-REV2 = '0652'
061700        IF BILL-UNITS2 < 8
061800           MOVE '20'           TO BILL-RTC
061900           GO TO 1998-EXIT.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="391" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV1 is '0651', the code calculates WRK-PAY-RATE1 using the 1998 RHC formula: wage index times 65.80, plus 29.97, then multiplied by units. The result is rounded for payment.

```cobol
062400     IF BILL-REV1 = '0651'
062500        COMPUTE WRK-PAY-RATE1 ROUNDED =
062600         ((65.80 * BILL-BENE-WAGE-INDEX) + 29.97) * BILL-UNITS1.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="395" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV2 is '0652', the code computes WRK-PAY-RATE2 using the CHC formula: wage index times 384.08, plus 174.91, divided by 24, then multiplied by units. This normalizes the rate for CHC billing.

```cobol
062800     IF BILL-REV2 = '0652'
062900        COMPUTE WRK-PAY-RATE2 ROUNDED =
063000         (((384.08 * BILL-BENE-WAGE-INDEX)
063100                                   + 174.91) / 24) * BILL-UNITS2.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="400" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV3 is '0655', the code calculates WRK-PAY-RATE3 using the provider wage index: 53.63 times wage index, plus 45.44, then multiplied by units. This is for IRC billing.

```cobol
063300     IF BILL-REV3 = '0655'
063400        COMPUTE WRK-PAY-RATE3 ROUNDED =
063500         ((53.63 * BILL-PROV-WAGE-INDEX) + 45.44) * BILL-UNITS3.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="404" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

If BILL-REV4 is '0656', the code computes WRK-PAY-RATE4 using the provider wage index: 272.71 times wage index, plus 153.34, then multiplied by units. This covers GIC billing.

```cobol
063700     IF BILL-REV4 = '0656'
063800        COMPUTE WRK-PAY-RATE4 ROUNDED =
063900         ((272.71 * BILL-PROV-WAGE-INDEX) + 153.34) * BILL-UNITS4.
```

---

</SwmSnippet>

<SwmSnippet path="/hospr210/HOSPR210-stripped.cbl" line="408" repo-id="Z2l0aHViJTNBJTNBY29ib2wtYnJlLXNvdXJjZSUzQSUzQXN3aW1taW8=">

---

After all the pay rates are calculated, the code sums them for the total, moves each to its own billing field, and then resets the work pay rate variables to zero. This keeps each record's calculation clean and avoids carryover.

```cobol
064100     COMPUTE BILL-PAY-AMT-TOTAL =
064200             WRK-PAY-RATE1 +
064300             WRK-PAY-RATE2 +
064400             WRK-PAY-RATE3 +
064500             WRK-PAY-RATE4.
064600
064700     MOVE WRK-PAY-RATE1        TO BILL-PAY-AMT1.
064800     MOVE WRK-PAY-RATE2        TO BILL-PAY-AMT2.
064900     MOVE WRK-PAY-RATE3        TO BILL-PAY-AMT3.
065000     MOVE WRK-PAY-RATE4        TO BILL-PAY-AMT4.
065100
065200     MOVE ZEROES               TO WRK-PAY-RATE1
065300                                  WRK-PAY-RATE2
065400                                  WRK-PAY-RATE3
065500                                  WRK-PAY-RATE4.
```

---

</SwmSnippet>

&nbsp;

*This is an auto-generated document by Swimm 🌊 and has not yet been verified by a human*

<SwmMeta version="3.0.0"><sup>Powered by [Swimm](https://staging.swimm.cloud/)</sup></SwmMeta>
