
from flask import Flask, render_template
import pandas as pd

app = Flask(__name__)

@app.route("/")
def dashboard():
    df = pd.read_csv("ecommerce_sales.csv")

    revenue = round(df["Revenue"].sum(), 2)
    profit = round(df["Profit"].sum(), 2)
    orders = df["Order_ID"].nunique()
    quantity = int(df["Quantity"].sum())

    return render_template(
        "index.html",
        revenue=revenue,
        profit=profit,
        orders=orders,
        quantity=quantity
    )

if __name__ == "__main__":
    app.run(debug=True, port=5000)
