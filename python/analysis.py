from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT=Path(__file__).resolve().parents[1]
DATA=ROOT/"data"; OUT=ROOT/"outputs"; OUT.mkdir(exist_ok=True)
orders=pd.read_csv(DATA/"orders.csv",parse_dates=["order_date","delivery_date"])
customers=pd.read_csv(DATA/"customers.csv",parse_dates=["signup_date"])
products=pd.read_csv(DATA/"products.csv")

print("Orders shape:",orders.shape)
print("Duplicate order IDs:",orders.order_id.duplicated().sum())
print("Missing values:\n",orders.isna().sum())
print("Invalid quantities:",(orders.quantity<=0).sum())

df=orders.merge(customers,on="customer_id",how="left").merge(products,on="product_id",how="left")
d=df[df.order_status.eq("Delivered")].copy()
d["delivery_days"]=(d.delivery_date-d.order_date).dt.days
d["estimated_cogs"]=d.unit_cost*d.quantity
d["estimated_profit"]=d.sales_amount-d.estimated_cogs
d["month"]=d.order_date.dt.to_period("M").astype(str)

kpis={"delivered_orders":len(d),"net_sales":round(d.sales_amount.sum(),2),
      "average_order_value":round(d.sales_amount.mean(),2),
      "estimated_profit":round(d.estimated_profit.sum(),2),
      "avg_delivery_days":round(d.delivery_days.mean(),2),
      "unique_customers":d.customer_id.nunique()}
print("\nKPIs\n",pd.Series(kpis))
pd.Series(kpis,name="value").to_csv(OUT/"kpis.csv")
monthly=d.groupby("month",as_index=False).sales_amount.sum()
category=d.groupby("category",as_index=False).agg(net_sales=("sales_amount","sum"),
 estimated_profit=("estimated_profit","sum"),units_sold=("quantity","sum")).sort_values("net_sales",ascending=False)
city=d.groupby(["city","state"],as_index=False).sales_amount.sum().sort_values("sales_amount",ascending=False)
freq=d.groupby("customer_id").size()
print("Repeat customer %:",round(freq.gt(1).mean()*100,1))
monthly.to_csv(OUT/"monthly_sales.csv",index=False)
category.to_csv(OUT/"category_performance.csv",index=False)
city.to_csv(OUT/"city_performance.csv",index=False)
plt.figure(); plt.plot(monthly.month,monthly.sales_amount,marker="o")
plt.title("Monthly Net Sales"); plt.xlabel("Month"); plt.ylabel("Net sales")
plt.xticks(rotation=45); plt.tight_layout(); plt.savefig(OUT/"monthly_sales.png",dpi=150); plt.close()
plt.figure(); plt.bar(category.category,category.net_sales)
plt.title("Net Sales by Category"); plt.xlabel("Category"); plt.ylabel("Net sales")
plt.xticks(rotation=30); plt.tight_layout(); plt.savefig(OUT/"category_sales.png",dpi=150); plt.close()
print("Analysis outputs saved in",OUT)
