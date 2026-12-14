\# Canadian Banking Analytics



\## About the Project



I developed this project to understand how personal deposit balances have changed across Canadian provinces over time. Using historical data from the Bank of Canada, I explored regional deposit distribution, long-term growth and quarterly changes from 1981 Q4 to 2026 Q2.



The project covers the complete data analysis process, from preparing raw data in Python to performing analysis in SQL Server and building interactive dashboards in Power BI.



\## Project Objectives



\- Compare personal deposit balances across Canadian provinces.

\- Understand historical deposit trends and regional growth.

\- Identify provinces with the highest deposit balances.

\- Analyze quarterly increases and decreases in deposits.

\- Present the findings through interactive dashboards.



\## Tools Used



\- \*\*Python (Pandas):\*\* Data exploration, cleaning and transformation.

\- \*\*Jupyter Notebook:\*\* Python development and data validation.

\- \*\*SQL Server and SSMS:\*\* Database management and data analysis.

\- \*\*Power BI:\*\* Data modelling, DAX calculations and dashboard development.



\## Dataset



The data was collected from the Bank of Canada's Chartered Banks: Regional Distribution of Selected Liabilities (C6) dataset.



\- Reporting period: 1981 Q4 to 2026 Q2

\- Geographic coverage: 10 Canadian provinces

\- Reporting frequency: Quarterly

\- Total records after cleaning: 1,790

\- Monetary values: Millions of Canadian dollars



\[Bank of Canada Data Source](https://www.bankofcanada.ca/rates/banking-and-financial-statistics/chartered-banks-regional-distribution-of-liabilities-formerly-c6/)



\## Data Preparation and Analysis



I started by exploring the original dataset in Python to understand its structure and identify the relevant personal deposit series. After selecting the required provincial data, I converted the dataset from wide to long format and checked for missing values, duplicates and negative balances.



The cleaned data was then imported into SQL Server, where I wrote queries to analyze provincial deposit balances, historical growth and quarterly changes. I also created three SQL views to organize the analytical results for Power BI.



In Power BI, I created table relationships, developed DAX measures and built three interactive report pages with province-level filtering.



\## Key Findings



\- Personal deposits across the 10 provinces reached approximately $1.67 trillion in 2026 Q2.

\- Ontario held the largest share of deposits at 53.67%.

\- Ontario, Québec and British Columbia together accounted for approximately 84.91% of total provincial deposits.

\- All 10 provinces experienced long-term growth in nominal deposit balances.

\- Total deposits increased by $5.39 billion compared with the previous quarter.

\- British Columbia recorded the largest quarterly increase of $8.69 billion, while Ontario recorded the largest decline of approximately $7 billion.



\## Power BI Dashboard



\### Executive Overview



An overview of personal deposit balances, provincial distribution, historical trends and quarterly changes.



\[Executive Overview](06\_PowerBI/Dashboard\_Previews/01\_Executive\_Overview.png)



\### Historical Deposit Analysis



A comparison of historical deposit balances, average balances and long-term growth across provinces.



\[Historical Deposit Analysis](06\_PowerBI/Dashboard\_Previews/02\_Historical\_Deposit\_Analysis.png)



\### Quarterly Performance Analysis



A closer look at quarterly deposit changes, provincial growth rates and the largest increases and decreases.



\[Quarterly Performance Analysis](06\_PowerBI/Dashboard\_Previews/03\_Quarterly\_Performance\_Analysis.png)





\## Project Files



| Folder | Description |

|---|---|

| 01\_Business Requirements | Project scope and objectives |

| 02\_Raw Data | Original dataset |

| 03\_Cleaned Data | Dataset prepared using Python |

| 04\_SQL | SQL queries and analytical views |

| 05\_Python | Jupyter notebook |

| 06\_PowerBI | Interactive report and PDF version |

| 07\_Reports | Business findings and insights |

| 08\_Documentation | Technical documentation |



\## Running the Project



1\. Download or clone the repository.

2\. Install Python, Pandas, JupyterLab, SQL Server and Power BI Desktop.

3\. Open the Jupyter notebook from the Python folder and run all cells.

4\. Follow the SQL setup and import instructions to load the cleaned dataset and execute the scripts in order.

5\. Open the Power BI file, update the database connection if needed and refresh the data.



A PDF version of the dashboard is also available for anyone who wants to review the report without installing Power BI.

\[View Full Power BI Report (PDF)](06\_PowerBI/Canadian\_Banking\_Analytics.pdf)



\## Limitations



The analysis is based on aggregate provincial deposit balances and does not include individual customer transactions. Historical values are not adjusted for inflation, and the analysis excludes territories, international and unallocated deposits.



The findings describe changes in deposit balances but do not establish the reasons behind those changes.



\## Future Improvements



I would like to extend this analysis by including interest rates, inflation and provincial population data to better understand deposit trends. Automating the data preparation and database updates would also make the project easier to maintain.



\## Data Attribution



The original dataset was obtained from the Bank of Canada. The data was filtered, cleaned and transformed for this analysis.



This is an independent portfolio project and is not affiliated with or endorsed by the Bank of Canada.



\[Bank of Canada Terms of Use](https://www.bankofcanada.ca/terms/)



\## Author



Sneh Patel

