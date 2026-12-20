1. SELECT  mkt.category,cast(sum(mkt.sales_value) as decimal(18,2))NetValue 
FROM Fact_sales_line fs
              inner join Dim_date dt on fs.date_key = dt.date_key
              inner join Fact_sales_line fs2 on fs2.sales_line_key  =fs.sales_line_key
              inner join mkt_category_month mkt on left(mkt.Month,4) = year(fs.date_key) and right(mkt.month,2) = month(fs.date_key)
              where left(dt.fiscal_period_label,6) in( 'FY2026','FY2027')
              group by mkt.category;

2. select p.category,year(date_key) as 'Year', count(distinct customer_key)CustomerCount,cast(sum(net_amount) as decimal(18,2))Amount
               from Dim_Product1 p inner join Fact_sales_line fs on fs. product_key =  p.product_key where category = 'Wellness food' group by p.category,year(date_key);

3. select mkt.category,ds.store_name,mkt.month, sum(quantity)ProductVolume,cast(sum(mkt.sales_value) as decimal(18,2)) Amount  from Dim_Product1 t1  inner join mkt_category_month mkt on t1.category = mkt.category inner join Fact_sales_line fs on fs.product_key = t1.product_key inner join Dim_store ds on ds.store_key = fs.store_key  group by mkt.month,ds.store_name,mkt.category;

3.2 select distinct mkt.month from Dim_Product1 t1  inner join mkt_category_month mkt on t1.category = mkt.category inner join Fact_sales_line fs on fs.product_key = t1.product_key inner join Dim_store ds on ds.store_key = fs.store_key  group by mkt.month,ds.store_name,mkt.category;

4. select category, max(sales_value) Max_Sales_Value from  mkt_category_month group by category order by 2 desc;

5. SELECT  fc. campaign_id,campaign_name,audience_group, IFNULL(case when year(sent_date) = 2026 and month(sent_date) = 3 then cast(sum(net_amount) as decimal(18,2)) end,0) ReceivedEmail,IFNULL(case when sent_date is null then cast(sum(net_amount) as decimal(18,2)) end,0) DidNotReceiveEmail from fact_campaign_audience fc
              inner join Fact_sales_line fs on fc.customer_key = fs.customer_key group by fc. campaign_id,campaign_name,audience_group,sent_date;

5.2 select Round((Variance + LEAD(Variance) over(order by d))*100.0/Nullif(LEAD(Variance) over(order by D),0),2) as FF from (SELECT D,campaign_id,campaign_name, ReceivedEmail -DidNotReceiveEmail as Variance FROM (SELECT Row_Number() over(order by sent_date) as D, fc. campaign_id,campaign_name,audience_group, IFNULL(case when year(sent_date) = 2026 and month(sent_date) = 3 then cast(sum(net_amount) as decimal(18,2)) end,0) ReceivedEmail,IFNULL(case when sent_date is null then cast(sum(net_amount) as decimal(18,2)) end,0) DidNotReceiveEmail from fact_campaign_audience fc
              inner join Fact_sales_line fs on fc.customer_key = fs.customer_key group by fc. campaign_id,campaign_name,audience_group,sent_date) ) as k;

