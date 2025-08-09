This report presents a formally verified control system for a modest 
electric campervan, implemented in SPARK/Ada. The system enforces four 
safety invariants: maintaining cabin temperature between 10 °C and 19 °C in 
camping mode; permitting fridge and oven use only when the leisure battery is 
sufficiently charged; allowing driving only when all seats are upright; and cap
ping vehicle speed to the current road limit while draining the driving battery 
appropriately. I extend the base scenario with a two-battery model (driving vs. 
leisure), annotate every operation with Ada 2012 Pre/Post contracts under 
pragma SPARK_Mode(On), and discharge all proof obligations at the Gold level 
using GNATprove. Finally, I construct a Goal Structuring Notation (GSN) safety 
case, perform a focused hazard & risk analysis on two requirements, carry out a 
three-item failure analysis, and excerpt a Safety Manual to complete the assur
ance package.

[FASE_Report.pdf](https://github.com/user-attachments/files/21699587/FASE_Report.pdf)
