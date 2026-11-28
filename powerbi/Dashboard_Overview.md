# Dashboard mockup

This folder contains a visual mockup of the sales dashboard planned for the learning project.

## Files

- [Dashboard preview (HTML)](dashboard_preview.html) — browser-viewable static preview.
- [Dashboard mockup (SVG)](dashboard_mockup.svg) — image-style layout preview.
- [DAX measures](measures.dax) — starter measures to recreate in Power BI Desktop.
- [Dashboard layout](dashboard_layout.md) — suggested visuals and page arrangement.

## What the mockup shows

- Total revenue, order count, units sold and average order value
- Revenue comparison by platform
- Revenue by product
- Revenue by country (shown in the HTML preview)

## Data note

The preview uses the 30-row synthetic practice dataset in `data/ecommerce_sales.csv`. Its values are only for demonstrating the layout and practising analysis. They are not actual company results.

**Format note:** The HTML and SVG files are mockup assets. They are not Power BI report files. To create a native report, import the CSV into Power BI Desktop, add the measures from `measures.dax`, build the visuals and save the report as a `.pbix` file.
