<h2 style="color:#1f4e79;border-bottom:3px solid #1f4e79;padding-bottom:6px;margin-top:30px;font-family:Arial,sans-serif;">SAP BW HANA Consolidated Documentation - Teradata_Sales_Perfo.zip</h2>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;font-family:Arial,sans-serif;">

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Author</b></td><td style="padding:8px;border:1px solid #ddd;">Ascendion AAVA</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Created On</b></td><td style="padding:8px;border:1px solid #ddd;">2026-12-02</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Run ID</b></td><td style="padding:8px;border:1px solid #ddd;">Teradata_Sales_Perfo_20261202_090702</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Step</b></td><td style="padding:8px;border:1px solid #ddd;">documentation (agent 59258)</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Files processed</b></td><td style="padding:8px;border:1px solid #ddd;">1 of 1</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Files failed</b></td><td style="padding:8px;border:1px solid #ddd;">0</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Files skipped</b></td><td style="padding:8px;border:1px solid #ddd;">0</td></tr>

<tr><td style="padding:8px;border:1px solid #ddd;"><b>Total API cost</b></td><td style="padding:8px;border:1px solid #ddd;">0.0000 USD</td></tr>

</table>

<h2 style="color:#1f4e79;border-bottom:3px solid #1f4e79;padding-bottom:6px;margin-top:30px;font-family:Arial,sans-serif;">Index</h2>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;font-family:Arial,sans-serif;">

<tr><th style="padding:8px;border:1px solid #1f4e79;border-bottom:2px solid #1f4e79;color:#1f4e79;text-align:left;">#</th><th style="padding:8px;border:1px solid #1f4e79;border-bottom:2px solid #1f4e79;color:#1f4e79;text-align:left;">Source File</th><th style="padding:8px;border:1px solid #1f4e79;border-bottom:2px solid #1f4e79;color:#1f4e79;text-align:left;">Output</th><th style="padding:8px;border:1px solid #1f4e79;border-bottom:2px solid #1f4e79;color:#1f4e79;text-align:left;">GitHub Link</th></tr>

<tr><td style="padding:8px;border:1px solid #ddd;">1</td><td style="padding:8px;border:1px solid #ddd;">Teradata_Sales_Perfo.txt</td><td style="padding:8px;border:1px solid #ddd;"><a href="#out-1">Document_Teradata_Sales_Perfo.md</a></td><td style="padding:8px;border:1px solid #ddd;"><a href="https://github.com/ELANSURIYAA/Hana_BQ_DMS/blob/main/dms_output/sp/Document_Teradata_Sales_Perfo.md" target="_blank">Open</a></td></tr>

</table>

<hr style="border:none;border-top:3px double #1f4e79;margin:35px 0;">

<h2 id="out-1" style="color:#1f4e79;border-bottom:3px solid #1f4e79;padding-bottom:6px;margin-top:30px;font-family:Arial,sans-serif;">1. Teradata_Sales_Perfo.txt</h2>

<div style="border:1px solid #d0d7de;border-radius:6px;overflow:hidden;font-family:Arial,sans-serif;width:100%;margin-bottom:15px;">
    <div style="background:#1f4e79;color:white;padding:10px;font-size:16px;font-weight:bold;">
        SAP BW HANA Asset Documentation
    </div>
    <table style="border-collapse:collapse;width:100%;">
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;width:150px;"><b>Author</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Ascendion AAVA</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Created On</b></td>
            <td style="padding:8px;border:1px solid #ddd;">2026-12-02</td>
        </tr>
        <tr>
            <td style="padding:8px;border:1px solid #ddd;background:#f5f5f5;"><b>Description</b></td>
            <td style="padding:8px;border:1px solid #ddd;">Comprehensive customer analytics SQLScript procedure that performs advanced customer segmentation, lifetime value calculation, and multi-dimensional performance analysis combining customer demographics, sales transactions, product performance, seasonal trends, and regional metrics.</td>
        </tr>
    </table>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">1. Overview of Program</h3>

This SQLScript procedure delivers a comprehensive customer analytics solution that integrates customer demographics, sales transactions, product performance, seasonal trends, and regional metrics to generate actionable customer segmentation and lifetime value insights. The procedure calculates advanced performance scores, behavioral indicators, and predictive potential classifications to support strategic marketing and customer relationship management decisions. The final output provides a ranked list of top-performing customers within each segment, filtered by minimum revenue and order thresholds.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">2. Code Structure and Design</h3>

<b>Structure:</b> The procedure employs a multi-stage Common Table Expression (CTE) architecture consisting of nine sequential CTEs that progressively build analytical layers: customer dimension preparation with age grouping, sales transaction aggregation, product category performance metrics, seasonal sales trends, regional performance summaries, customer lifetime value calculation with segmentation, advanced customer segmentation with ranking and behavioral indicators, and a comprehensive performance metrics layer that combines all prior analyses. The final SELECT statement applies business filters and ranking logic to produce the output result set.

<b>Key Components:</b> The asset comprises nine CTEs (customer_dimension, sales_analysis, product_performance, seasonal_sales, regional_performance, customer_lifetime_value, customer_segmentation, comprehensive_performance) that reference source tables customer_master and sales_transactions. Key analytical functions include aggregate operations (SUM, COUNT, AVG, MIN, MAX), window functions (DENSE_RANK, PERCENT_RANK, ROW_NUMBER), date extraction (EXTRACT for YEAR and MONTH), conditional logic (CASE statements for age grouping, customer segmentation, and purchase behavior classification), and advanced calculations (DATEDIFF for recency, NULLIFZERO for safe division, ROUND for precision control). The QUALIFY clause implements top-N filtering per customer segment.

<b>Dependencies & Performance:</b> The procedure depends on two base tables (customer_master and sales_transactions) and utilizes HANA-specific functions including NULLIFZERO for null-safe arithmetic, DATEDIFF for date calculations, and QUALIFY for efficient top-N filtering at the database engine level. Performance optimization is achieved through the CTE-based modular design that enables intermediate result caching, window function usage for ranking operations processed by the HANA Calculation Engine, and the QUALIFY clause that pushes filtering logic into the execution plan rather than requiring a subquery. The procedure performs multiple aggregations and joins across CTEs, requiring proper indexing on customer_id, order_date, product_category, and state columns in the source tables for optimal performance.

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">3. Data Flow and Processing Logic</h3>

<div style="width:100%; max-width:100%; overflow-x:auto; overflow-y:hidden;">
<div style="display:grid; grid-template-columns: repeat(12, max-content); justify-content:start; row-gap:22px; column-gap:6px; font-family:Arial, sans-serif; width:max-content;">
<div style="grid-column:1; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
START: customer_master & sales_transactions
</div>
<div style="grid-column:2; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:3; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Customer Dimension Preparation
</div>
<div style="grid-column:4; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Sales Transaction Analysis
</div>
<div style="grid-column:6; grid-row:1; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:1; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Product Performance Analysis
</div>
<div style="grid-column:7; grid-row:2; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:7; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Seasonal Sales Trend
</div>
<div style="grid-column:6; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:5; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E74C3C; background:#FDEDEC; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Regional Performance
</div>
<div style="grid-column:4; grid-row:3; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">←</div>
<div style="grid-column:3; grid-row:3; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #4A90E2; background:#EAF4FF; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Customer Lifetime Value Calculation
</div>
<div style="grid-column:3; grid-row:4; text-align:center; line-height:10px;">|<br>v</div>
<div style="grid-column:3; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #50BFA5; background:#E8F8F5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Advanced Customer Segmentation
</div>
<div style="grid-column:4; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:5; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #F5A623; background:#FFF4E5; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Comprehensive Performance Metrics
</div>
<div style="grid-column:6; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:7; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #9B59B6; background:#F4ECF7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
Final Output with Filtering & Ranking
</div>
<div style="grid-column:8; grid-row:5; display:flex; align-items:center; justify-content:center; width:20px; font-size:16px;">→</div>
<div style="grid-column:9; grid-row:5; width:130px; height:63px; display:flex; align-items:center; justify-content:center; text-align:center; font-size:12px; line-height:1.2; border-radius:6px; border:2px solid #E67E22; background:#FEF5E7; padding:6px; box-sizing:border-box; word-break:break-word; overflow-wrap:anywhere; white-space:normal; overflow:hidden;">
END: Customer Analytics Result Set
</div>
</div>
</div>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">4. Data Mapping</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Target Object/Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Target Column Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Source Object/Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Source Column Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Remarks</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">customer_id</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">customer_id</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment - primary key from customer_master</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">first_name</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">first_name</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">last_name</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">last_name</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">email</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">email</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment (available in customer_dimension CTE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">age_group</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">age</td>
<td style="padding:8px;border:1px solid #ddd;">Transformation rule - CASE statement: 18-25, 26-35, 36-45, 46-55, 55+ based on age ranges</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">state</td>
<td style="padding:8px;border:1px solid #ddd;">customer_master</td>
<td style="padding:8px;border:1px solid #ddd;">state</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">customer_segment</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">Transformation rule - CASE statement: Premium (>10000), Gold (5000-10000), Silver (1000-5000), Bronze (<1000)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">total_orders</td>
<td style="padding:8px;border:1px solid #ddd;">sales_transactions</td>
<td style="padding:8px;border:1px solid #ddd;">order_id</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - COUNT(DISTINCT order_id) grouped by customer_id</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">sales_transactions</td>
<td style="padding:8px;border:1px solid #ddd;">total_sale_amount</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - SUM(total_sale_amount) grouped by customer_id</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">average_order_value</td>
<td style="padding:8px;border:1px solid #ddd;">sales_transactions</td>
<td style="padding:8px;border:1px solid #ddd;">total_sale_amount</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - AVG(total_sale_amount) grouped by customer_id</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">unique_product_categories</td>
<td style="padding:8px;border:1px solid #ddd;">sales_transactions</td>
<td style="padding:8px;border:1px solid #ddd;">product_category</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - COUNT(DISTINCT product_category) grouped by customer_id</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">top_category</td>
<td style="padding:8px;border:1px solid #ddd;">product_performance</td>
<td style="padding:8px;border:1px solid #ddd;">product_category</td>
<td style="padding:8px;border:1px solid #ddd;">Direct assignment from product_performance CTE (cross-joined)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">category_total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">product_performance</td>
<td style="padding:8px;border:1px solid #ddd;">category_total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - SUM(total_sale_amount) grouped by product_category</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">state_total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">regional_performance</td>
<td style="padding:8px;border:1px solid #ddd;">state_total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - SUM(total_sale_amount) grouped by state, joined on state</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">recent_monthly_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">seasonal_sales</td>
<td style="padding:8px;border:1px solid #ddd;">monthly_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">Aggregate function - SUM(total_sale_amount) grouped by year and month (cross-joined)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">revenue_rank</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">total_revenue</td>
<td style="padding:8px;border:1px solid #ddd;">Window function - DENSE_RANK() OVER (ORDER BY total_revenue DESC)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">order_frequency_percentile</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">total_orders</td>
<td style="padding:8px;border:1px solid #ddd;">Window function - PERCENT_RANK() OVER (ORDER BY total_orders)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">purchase_behavior</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">total_orders</td>
<td style="padding:8px;border:1px solid #ddd;">Transformation rule - CASE statement: One-time Buyer (1), Occasional Buyer (2-5), Frequent Buyer (>5)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">months_since_last_purchase</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">last_purchase_date</td>
<td style="padding:8px;border:1px solid #ddd;">Transformation rule - DATEDIFF(MONTH, last_purchase_date, CURRENT_DATE)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">category_diversity_index</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">unique_product_categories, total_orders</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - ROUND(unique_product_categories / NULLIFZERO(total_orders), 2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">customer_value_score</td>
<td style="padding:8px;border:1px solid #ddd;">sales_analysis</td>
<td style="padding:8px;border:1px solid #ddd;">total_revenue, total_orders</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - ROUND((total_revenue / NULLIFZERO(total_orders)) * multiplier based on order volume, 2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">comprehensive_performance_score</td>
<td style="padding:8px;border:1px solid #ddd;">Multiple CTEs</td>
<td style="padding:8px;border:1px solid #ddd;">total_revenue, total_orders, unique_product_categories</td>
<td style="padding:8px;border:1px solid #ddd;">Formula - ROUND((total_revenue/1000)*0.4 + (total_orders*5)*0.3 + (unique_product_categories*10)*0.3, 2)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Final Output</td>
<td style="padding:8px;border:1px solid #ddd;">customer_potential</td>
<td style="padding:8px;border:1px solid #ddd;">Derived</td>
<td style="padding:8px;border:1px solid #ddd;">comprehensive_performance_score</td>
<td style="padding:8px;border:1px solid #ddd;">Transformation rule - CASE statement: High Potential (>80), Medium Potential (50-80), Low Potential (<50)</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">5. Complexity Analysis</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Category</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Measurement</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Number of Objects/Nodes</td>
<td style="padding:8px;border:1px solid #ddd;">9 CTEs (customer_dimension, sales_analysis, product_performance, seasonal_sales, regional_performance, customer_lifetime_value, customer_segmentation, comprehensive_performance, plus final SELECT)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Sources Used</td>
<td style="padding:8px;border:1px solid #ddd;">2 distinct source tables (customer_master, sales_transactions)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Joins</td>
<td style="padding:8px;border:1px solid #ddd;">4 joins - 3 Inner Joins (customer_dimension to sales_analysis, sales_analysis to customer_lifetime_value, customer_segmentation to regional_performance) and 2 Cross Joins (to product_performance, to seasonal_sales)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Temporary/Cached Data</td>
<td style="padding:8px;border:1px solid #ddd;">9 intermediate CTE result sets that serve as cached intermediate data layers</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Aggregate Functions</td>
<td style="padding:8px;border:1px solid #ddd;">18 aggregate operations - SUM (8 instances), COUNT (7 instances), AVG (3 instances), MIN (1 instance), MAX (1 instance)</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Manipulation</td>
<td style="padding:8px;border:1px solid #ddd;">12 data manipulation operations - 7 CASE statements for classification logic, 3 ROUND functions for precision control, 2 NULLIFZERO functions for safe division, 2 EXTRACT functions for date component extraction, 1 DATEDIFF function for date calculation</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Conditional Logic</td>
<td style="padding:8px;border:1px solid #ddd;">7 CASE statements implementing conditional logic for age grouping, customer segmentation (2 instances), purchase behavior classification, customer value score multiplier, comprehensive performance scoring, and customer potential classification</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Workflow Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">9-stage sequential CTE pipeline with 3 window function operations (DENSE_RANK, PERCENT_RANK, ROW_NUMBER), 1 QUALIFY clause for top-N filtering, and multiple GROUP BY aggregations across 5 CTEs</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Performance Considerations</td>
<td style="padding:8px;border:1px solid #ddd;">CTE-based modular design enables intermediate result caching; window functions leverage HANA Calculation Engine; QUALIFY clause pushes top-N filtering into execution plan; requires indexing on customer_id, order_date, product_category, and state for optimal performance; cross joins to product_performance and seasonal_sales may cause Cartesian product expansion</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Data Volume Handling</td>
<td style="padding:8px;border:1px solid #ddd;">Final output filtered to customers with total_revenue > 1000 and total_orders > 2, then limited to top 100 customers per segment via QUALIFY ROW_NUMBER; actual record volume depends on source table sizes and filter selectivity</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Dependency Complexity</td>
<td style="padding:8px;border:1px solid #ddd;">Dependencies on HANA-specific functions (NULLIFZERO, DATEDIFF, QUALIFY, CURRENT_DATE); no external ABAP routines, function modules, or SDA connections; self-contained within HANA SQLScript; requires proper schema access to customer_master and sales_transactions tables</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">Overall Complexity Score</td>
<td style="padding:8px;border:1px solid #ddd;">78</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">6. Sensitive and Privacy Data Assessment</h3>

<table style="border-collapse:collapse;width:100%;margin-bottom:15px;">
<tr>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Field Name</th>
<th style="padding:8px;border:1px solid #ddd;background:#1f4e79;color:white;text-align:left;">Sensitive Classification</th>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">first_name</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Personal Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">last_name</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Personal Name</td>
</tr>
<tr>
<td style="padding:8px;border:1px solid #ddd;">email</td>
<td style="padding:8px;border:1px solid #ddd;">PII - Email Address</td>
</tr>
</table>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">7. Key Outputs</h3>

<ul>
<li>The procedure produces a comprehensive customer analytics result set containing 22 columns including customer identifiers, demographic attributes, behavioral metrics, financial performance indicators, and predictive classifications for strategic decision-making.</li>
<li>Output includes advanced segmentation dimensions such as customer_segment (Premium/Gold/Silver/Bronze), purchase_behavior (One-time/Occasional/Frequent Buyer), and customer_potential (High/Medium/Low Potential) that enable targeted marketing campaigns and personalized customer engagement strategies.</li>
<li>Financial and performance metrics delivered include total_revenue, total_orders, average_order_value, comprehensive_performance_score, customer_value_score, revenue_rank, and order_frequency_percentile to support revenue optimization and customer lifetime value management.</li>
<li>Cross-dimensional analytics combine product category performance, regional revenue contributions, seasonal trends, and customer diversity indices to provide holistic business intelligence for sales forecasting and resource allocation.</li>
<li>The result set is filtered to high-value customers (revenue > 1000, orders > 2) and limited to the top 100 performers per segment, ordered by comprehensive_performance_score and total_revenue, ensuring focus on the most strategically important customer cohorts.</li>
<li>Output can be consumed directly via SQL queries, integrated into HANA Calculation Views for multi-dimensional analysis, exposed through OData services for web/mobile applications, or visualized in SAP Analytics Cloud, BusinessObjects, or Analysis for Office for executive dashboards and operational reporting.</li>
</ul>

<h3 style="color:#1f4e79;border-bottom:2px solid #1f4e79;padding-bottom:4px;margin-top:20px;">8. API Cost Calculations</h3>

API COST : 0.0000 USD

<hr style="border:none;border-top:3px double #1f4e79;margin:35px 0;">

<p><b>Consolidated file:</b> <a href="https://github.com/ELANSURIYAA/Hana_BQ_DMS/blob/main/dms_output/sp/Consolidated_Documentation_Teradata_Sales_Perfo_20261202_090702.md" target="_blank">Consolidated_Documentation_Teradata_Sales_Perfo_20261202_090702.md</a></p>
