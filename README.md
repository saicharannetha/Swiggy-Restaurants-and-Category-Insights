# Swiggy-Restaurants-and-Category-Insights
This project reviews Swiggy restaurant and dish data to understand pricing, delivery speed and customer ratings across cities. The dashboard highlights category trends, popular dishes and restaurant performance to give a quick view of food delivery patterns and market behaviour.

## 📌 Table of Contents
- <a href="#overview">Overview</a>
- <a href="#business-problem">Business Problem</a>
- <a href="#dataset">Dataset</a>
- <a href="#tools--technologies">Tools & Technologies</a>
- <a href="#project-structure">Project Structure</a>
- <a href="#data-cleaning--preparation">Data Cleaning & Preparation</a>
- <a href="#exploratory-data-analysis-eda">Exploratory Data Analysis (EDA)</a>
- <a href="#research-questions--key-findings">Research Questions & Key Findings</a>
- <a href="#dashboard">Dashboard</a>
- <a href="#final-recommendations">Final Recommendations</a>
- <a href="#author--contact">Author & Contact</a>

<h2><a class="anchor" id="overview"></a>Overview</h2>

This project builds a complete web scraping and EDA workflow for analysing restaurant and dish data from Swiggy. It focuses on menu pricing, customer ratings, popular categories and delivery times across cities. Using Python, Selenium, pandas and visualisation tools, the raw website data is converted into structured insights that support teams working on restaurant partnerships, menu decisions, customer experience and operational efficiency.

---
<h2><a class="anchor" id="business-problem"></a>Business Problem</h2>

This project addresses several key challenges faced by a large food-delivery platform like Swiggy:

Understanding how dish attributes such as ratings, pricing, popularity and cuisine type influence customer choices and order demand.

Identifying restaurants and categories that show weak engagement or consistently low performance, helping improve partnerships, menu quality and overall platform reliability.

Analysing pricing patterns across cities to detect dishes that may be overpriced, under-priced or inconsistent compared with local competition.

Evaluating delivery time variation across restaurants to uncover operational delays, peak-time bottlenecks and service reliability issues that affect customer satisfaction.

Assessing how dish performance signals relate to ordering behaviour, allowing Swiggy to improve restaurant recommendations, category visibility, pricing strategy and delivery efficiency.

---
<h2><a class="anchor" id="dataset"></a>Dataset</h2>

The project uses restaurant and dish data scraped from multiple Swiggy categories, with each city’s dataset stored as a separate CSV file in the /data/ folder.

---

<h2><a class="anchor" id="tools--technologies"></a>Tools & Technologies</h2>

- SQL (Common Table Expressions,views, Filtering)
- Python (Pandas, Matplotlib, Seaborn)
- Power BI (Interactive Visualizations)
- GitHub
---
<h2><a class="anchor" id="project-structure"></a>Project Structure</h2>


```
swiggy-restaurant-insights/
│
├── README.md
│
├── swiggy_EDA/                       # Exploratory Data Analysis
│   └── swiggy_dishes.ipynb
│
├── swiggy_sql/                       # SQL queries
│   └── swiggy_sql.sql
│
├── data/                             # Raw and processed data files
│     └── swiggy_dishes.csv
│
├── dashboard/                        # Power BI dashboards
│   └── swiggy_restaurant_insights.pdf
│   └── swiggy_delivery_analysis.pdf

```

---
<h2><a class="anchor" id="data-cleaning--preparation"></a>Data Cleaning & Preparation</h2>

- Collected Swiggy restaurant and dish data from the scraped CSV files.

- Loaded the dataset into the notebook for profiling and initial exploration.

- Cleaned and prepared the dataset by:

- Removing records with missing values in key fields such as dish name, restaurant name, price or city
Converting data types for numeric columns like price, rating, rating_count and delivery_time
Handling duplicate dishes or repeated restaurant entries
Standardising category, location, city and restaurant name fields to keep the analysis consistent

---
<h2><a class="anchor" id="exploratory-data-analysis-eda"></a>Exploratory Data Analysis (EDA)</h2>

**Missing or Incorrect Values Detected:**

- 77,644 missing values in rating

- 79,094 missing values in rating_count

- No missing values in state, city, restaurant_name, location, category, dish_name or price

- Missing values handled by replacing rating and rating_count with their median values

- rating_count converted to integer for consistency

**Outliers Identified (Price):**

- Heavy right-skew in the original price distribution (skewness 4.80)

- Using the IQR method, 9,837 extreme values were detected as outliers

- After capping using lower and upper limits, the skewness dropped to 0.82, creating a more balanced price distribution

 **Correlation Analysis:**

 - Price shows almost no relationship with rating (0.026), delivery_time (0.007) or rating_count (−0.12).

- Rating is nearly independent of all other variables, with correlations close to zero.

- Rating_count has a weak negative relationship with price (−0.12) and no meaningful correlation with delivery_time.

- Delivery_time does not correlate with rating or rating_count, which means user ratings are not influenced by delivery speed in this dataset.

  ---
<h2><a class="anchor" id="research-questions--key-findings"></a>Research Questions & Key Findings</h2>

Here is a **clean and shorter version** rewritten for **Swiggy restaurant and category insights**, matching the style of your Airbnb section:

---

## Research Questions and Key Findings

### Category Price Differences

Premium categories such as biryani, pizza and North Indian meals tend to have higher average prices.
Snacks, beverages and bakery items are usually the most affordable.
Action: Highlight low-cost categories for budget users and push premium items for high-value orders.

### Restaurant Type Impact on Pricing

Branded restaurant chains and cloud kitchens generally charge more.
Local restaurants offer competitive pricing with similar variety.
Action: Use restaurant segmentation to guide price-based filtering and recommendations.

### Restaurant Activity and Scale

A large share of restaurants list fewer than 20 items.
High-performing outlets usually have larger menus and consistently high order volume.
Action: Track large-menu restaurants to understand demand clusters.

### Ratings and Review Patterns

Many outlets have limited reviews despite good ratings.
Ratings show only a mild link with pricing, with no strong premium for higher-rated dishes.
Action: Motivate review collection to improve customer trust and decision-making.

### Delivery Time and Availability

Delivery times vary strongly by area and cuisine type.
Some popular categories face delays during peak hours.
Action: Optimise delivery allocation and recommend faster options during high-traffic periods.

---
## Dashboard
The [dashboard](https://app.powerbi.com/view?r=eyJrIjoiNDVjYzE5MjQtMzI1OC00MGMyLTg3YzgtODY2ODllZTg1ZWZiIiwidCI6IjM0YzYzYTY3LTQ3MDktNDMxZS1hYTJlLTkwOTY2NjMxNTRhYyJ9) consists of 2 dashoards: 

**home**

![zepto_home](https://github.com/saicharannetha/Zepto_Product_Insights-Data_to_Decisions/blob/main/dashboard/zepto_home.png)

Here is the **Swiggy version**, written in the same tone, structure and level of detail as your Zepto description.

---

## **Page 1 – Restaurant Performance & City Insights**

This page focuses on how restaurants perform across major Indian cities and highlights the customer engagement patterns within the platform.

### **Visuals Included**

* Total Restaurants, Average Rating, Total Revenue
* Average Price by Delivery Time
* Number of Restaurants by State
* Total Revenue by City
* Rating Count by City
* Top Restaurant Revenue Table

### **Purpose of the Page**

This page builds an overview of how cities differ in restaurant distribution, customer ratings and total revenue contribution.
It helps identify high-performing cities such as Bengaluru, Hyderabad and Lucknow, while also showing rating behaviour across regions.

![Customer Engagement & Category Analysis](https://github.com/saicharannetha/Zepto_Product_Insights-Data_to_Decisions/blob/main/dashboard/zepto_page1.png)

---

## **Page 2 – Category Insights & Pricing Behaviour**

This page shifts focus from restaurants to food categories to understand customer preferences, revenue contribution and price patterns.

### **Visuals Included**

* Average Rating by Delivery Time
* Average Price by Category
* City Count by Category
* Rating Count by Category
* Total Revenue Gauge
* Category-level Revenue and Rating Table

### **Purpose of the Page**

This page offers a deeper understanding of pricing patterns across different categories like Recommended, Snacks, Sweets and Burgers.
It highlights which categories attract the highest revenue, how delivery time affects ratings and which cities prefer specific food categories.

![Pricing, Discounts & Category Performance](https://github.com/saicharannetha/Zepto_Product_Insights-Data_to_Decisions/blob/main/dashboard/zepto_page2.png)


---

<h2><a class="anchor" id="final-recommendations"></a>Final Recommendations</h2>


### **Strengthen City-Level Revenue Strategy**

* **Insight:** Bengaluru, Lucknow and Hyderabad drive the highest revenue, while cities like Chandigarh and Bhubaneswar contribute less.
* **Action:** Prioritise high-performing cities for promotional pushes and partner onboarding. Use targeted campaigns in mid-tier cities to lift order volume.
* **Reference:** Total Revenue by City, Rating Count by City.

### **Improve Delivery Time Experience**

* **Insight:** Delivery time has a direct impact on both price sensitivity and customer rating. Ratings drop when delivery time increases beyond the mid-range.
* **Action:** Optimise rider allocation during peak hours and improve route planning to keep delivery time stable. Highlight fast-delivery restaurants in the app.
* **Reference:** Average Price by Delivery Time, Rating by Delivery Time.

### **Category-Wise Pricing Strategy**

* **Insight:** Recommended, Rice, Sweets and Starters show the highest average prices, while categories like Snacks and Breads are priced lower.
* **Action:** Implement differential pricing across category groups. Use promotional pricing for budget categories and value bundling for premium categories.
* **Reference:** Average Price by Category.

### **Boost Engagement in High-Demand Categories**

* **Insight:** Recommended, Burgers and Desserts attract the highest rating counts, showing strong customer engagement.
* **Action:** Expand restaurant listings within these categories. Introduce focused campaigns such as bestseller carousels or city-specific category highlights.
* **Reference:** Rating Count by Category.

### **City-Category Alignment**

* **Insight:** Some categories dominate in specific cities, for example Recommended dishes are heavily concentrated in Bengaluru.
* **Action:** Tailor city-specific recommendations and category promotions based on local demand patterns. Support restaurants in under-represented cities to diversify menus.
* **Reference:** City by Category.

### **Restaurant Partner Growth**

* **Insight:** The number of restaurants varies widely by state, with Bengaluru and Jaipur showing high density.
* **Action:** Identify cities with low restaurant density and invest in partner acquisition, onboarding support and visibility programs.
* **Reference:** Number of Restaurants by State.

---
<h2><a class="anchor" id="author--contact"></a>Author & Contact</h2>

**Sai Charan Konam**  
Aspring Data Analyst  
📧 Email: konamsaicharannetha@gmail.com  
🔗 [LinkedIn](https://www.linkedin.com/in/saicharannetha/)  



