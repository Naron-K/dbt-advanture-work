#!/usr/bin/env bash
set -e

echo "======================================="
echo " AdventureWorks dbt Pipeline"
echo "======================================="

DATA_SRC="data/AdventureWorks Raw Data"
SEEDS_DEST="seeds/adventureworks"

echo "[1/4] Staging CSV files to seeds/adventureworks/..."
mkdir -p "$SEEDS_DEST"
cp "$DATA_SRC/AdventureWorks Sales Data 2020.csv"              "$SEEDS_DEST/aw_sales_2020.csv"
cp "$DATA_SRC/AdventureWorks Sales Data 2021.csv"              "$SEEDS_DEST/aw_sales_2021.csv"
cp "$DATA_SRC/AdventureWorks Sales Data 2022.csv"              "$SEEDS_DEST/aw_sales_2022.csv"
cp "$DATA_SRC/AdventureWorks Customer Lookup.csv"              "$SEEDS_DEST/aw_customers.csv"
cp "$DATA_SRC/AdventureWorks Product Lookup.csv"               "$SEEDS_DEST/aw_products.csv"
cp "$DATA_SRC/AdventureWorks Product Categories Lookup.csv"    "$SEEDS_DEST/aw_product_categories.csv"
cp "$DATA_SRC/AdventureWorks Product Subcategories Lookup.csv" "$SEEDS_DEST/aw_product_subcategories.csv"
cp "$DATA_SRC/AdventureWorks Territory Lookup.csv"             "$SEEDS_DEST/aw_territories.csv"
cp "$DATA_SRC/AdventureWorks Returns Data.csv"                 "$SEEDS_DEST/aw_returns.csv"
cp "$DATA_SRC/AdventureWorks Calendar Lookup.csv"              "$SEEDS_DEST/aw_calendar.csv"

echo "[2/4] Loading seeds to Snowflake (dbt seed)..."
dbt seed --select adventureworks

echo "[3/4] Running transformations (dbt run)..."
dbt run --select staging.adventureworks+ marts.adventureworks+

echo "[4/4] Validating data quality (dbt test)..."
dbt test --select staging.adventureworks+ marts.adventureworks+

echo "======================================="
echo " Pipeline complete!"
echo " Connect Power BI to Snowflake:"
echo "   Seeds schema : <target_schema>_adventureworks_raw"
echo "   Mart tables  : fct_sales, fct_returns, dim_customer,"
echo "                  dim_product, dim_territory, dim_date"
echo "======================================="
