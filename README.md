# Supply Chain Analysis

## Project Overview

This project analyzes supply chain operations to understand business performance across product categories, suppliers, inspection quality, and logistics. The analysis focuses on identifying performance patterns, evaluating operational metrics, and highlighting areas that may require management attention.

The project uses SQL for data analysis and Microsoft Power BI for interactive dashboard development and visualization.

## Project Objectives

- Analyze overall supply chain and revenue performance.
- Compare revenue and product sales across product categories.
- Evaluate supplier performance using revenue, lead time, and quality metrics.
- Analyze inspection outcomes and pending inspection rates.
- Compare shipping performance across transportation modes and carriers.
- Identify operational patterns and areas for improvement.

## Tools and Technologies

- **SQL / MySQL** – Data exploration, validation, querying, and analysis.
- **Microsoft Power BI** – Dashboard development and data visualization.
- **DAX** – KPI calculations and measures.
- **Power Query** – Data preparation and type validation.
- **Microsoft PowerPoint** – Project presentation and reporting.

## Dataset Overview

The primary dataset, `supply_chain_data`, contains:

- **Total Records:** 100
- **Total Columns:** 24
- **Unique SKUs:** 100

The dataset includes information about:

- Product type and SKU
- Supplier and location
- Revenue and product sales
- Order quantities and production volumes
- Inventory and availability
- Manufacturing and shipping information
- Inspection results and defect rates
- Transportation modes and carriers
- Customer demographics

The dataset reporting period and currency/unit definitions were not specified. Therefore, monetary and operational values are reported in the dataset's original units.

## Data Validation and Quality Checks

The following validation checks were performed:

- Checked for missing SQL NULL values.
- Checked for blank text fields.
- Checked for duplicate SKUs and duplicate records.
- Reviewed category distributions and inspection statuses.
- Verified data types in Power Query.
- Retained `Unknown` as an explicit customer demographic category rather than treating it as missing.

**Validation Results:**

| Check | Result |
|---|---:|
| Total records | 100 |
| Unique SKUs | 100 |
| SQL NULL values | 0 |
| Blank text fields | 0 |
| Duplicate SKUs | 0 |
| Duplicate full records | 0 |
| Unknown customer demographics | 31 |

No cleaning transformations were required for the checks performed. This does not establish that every possible data-quality issue is absent.

## Key Performance Indicators

The following KPIs were calculated:

| KPI | Value |
|---|---:|
| Total Revenue | 577,604.82 |
| Average Revenue | 5,776.05 |
| Products Sold | 46,099 |
| Total Order Quantity | 4,922 |
| Average Lead Times | 15.96 |
| Average Shipping Time | 5.75 |
| Average Shipping Cost | 5.55 |
| Average Defect-Rate Value | 2.28 |
| Completed Inspection Failure Rate | 61.02% |

**Inspection Failure Rate Methodology:**

Completed inspection failures are calculated as:

`Fail / (Pass + Fail) × 100`

Pending inspections are excluded from the denominator.

## Key Business Insights

### 1. Product Performance

- Skincare generated the highest revenue of 241,628.16, contributing approximately 41.83% of total revenue.
- Haircare contributed 30.20% of revenue.
- Cosmetics contributed 27.96% of revenue.
- Cosmetics had the highest average product price among the three categories.

### 2. Supplier Performance

- Supplier 1 generated the highest revenue of 157,529.
- Supplier 1 also had the lowest average defect-rate value of 1.80.
- Supplier 4 recorded a 100% completed inspection failure rate (12 failures out of 12 completed inspections).
- Supplier 3 had the highest pending inspection count proportion, with 10 of 15 inspections pending.

These results indicate areas that may deserve further supplier-quality investigation. Small sample sizes should be considered when interpreting supplier-level percentages.

### 3. Logistics Performance

- Rail transportation generated the highest revenue of 164,990.42.
- Road transportation had the lowest average shipping time of 4.72.
- Sea transportation had the highest average shipping time of 7.12.
- Carrier B generated the highest revenue of 250,094.65.
- Average shipping costs were relatively similar across carriers.

### 4. Statistical Analysis

Correlation analysis was used to examine relationships between selected numerical variables.

Most observed correlations were weak. For example:

- Price and revenue: 0.038
- Number sold and revenue: -0.002
- Costs and manufacturing costs: -0.014
- Production volumes and products sold: 0.188

These are descriptive relationships and should not be interpreted as evidence of causation.

## Power BI Dashboard

The interactive dashboard contains three pages:

### Page 1 – Supply Chain Performance Overview

- Overall KPI cards
- Revenue by product type
- Product sales analysis
- Supplier revenue comparison
- Inspection status distribution
- Key operational performance visuals

### Page 2 – Supplier and Quality Performance

- Revenue by supplier
- Average defect-rate value by supplier
- Average lead times by supplier
- Inspection failure rates
- Pending inspection analysis
- Supplier production performance

### Page 3 – Logistics and Shipping Performance

- Revenue by transportation mode
- Average shipping time by transportation mode
- Average shipping cost by transportation mode
- Carrier revenue comparison
- Carrier shipping performance
- Route-level analysis

Interactive slicers for Product Type, Supplier, and Location are synchronized across the dashboard pages.

## Recommendations

1. **Supplier Quality:** Investigate Supplier 4's completed inspection failures and review its quality-control process.
2. **Pending Inspections:** Review Supplier 3's pending inspection backlog to improve inspection visibility.
3. **Product Strategy:** Evaluate the strong revenue contribution from Skincare when planning product-category priorities.
4. **Logistics:** Review transportation choices by considering both shipping time and shipping cost.
5. **Data Quality:** Capture reporting periods, currency definitions, and metric definitions in future datasets to improve reporting reliability.

These recommendations are areas for further investigation, not proven causes of the observed results.

## Project Limitations

- The dataset contains only 100 records.
- The reporting period is not specified.
- Currency and several measurement units are not confirmed.
- The precise calculation and numeric scale of the defect-rate field were not independently verified.
- A separate supplier performance table did not have a validated supplier-ID mapping to the main dataset and was therefore not joined.
- Findings are descriptive and do not establish causal relationships.
- Raw dataset availability was limited during final report preparation, so additional distribution statistics could not be independently recalculated.

## Project Deliverables

- SQL analysis and validation queries.
- Power BI interactive dashboard.
- Supply Chain Analysis presentation.
- Detailed diagnostic analysis report.

## Conclusion

This project provides an overview of supply chain performance across product categories, suppliers, inspection quality, and logistics. The analysis highlights revenue contributions, supplier-level quality concerns, and differences in transportation performance.

The Power BI dashboard provides an interactive way to explore these metrics and supports data-driven operational review and decision-making.
