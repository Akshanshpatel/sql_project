# Netflix Movies and TV Shows Data Analysis using SQL

![](https://github.com/najirh/netflix_sql_project/blob/main/logo.jpg)

## Overview
This project involves a comprehensive analysis of Netflix's movies and TV shows data using SQL. The goal is to extract valuable insights and answer various business questions based on the dataset. The following README provides a detailed account of the project's objectives, business problems, solutions, findings, and conclusions.

## Objectives

- Analyze the distribution of content types (movies vs TV shows).
- Identify the most common ratings for movies and TV shows.
- List and analyze content based on release years, countries, and durations.
- Explore and categorize content based on specific criteria and keywords.

## Dataset

The data for this project is sourced from the Kaggle dataset:

- **Dataset Link:** [Movies Dataset](https://www.kaggle.com/datasets/shivamb/netflix-shows?resource=download)

## Schema

```sql
DROP TABLE IF EXISTS netflix;
CREATE TABLE netflix
(
    show_id      VARCHAR(5),
    type         VARCHAR(10),
    title        VARCHAR(250),
    director     VARCHAR(550),
    casts        VARCHAR(1050),
    country      VARCHAR(550),
    date_added   VARCHAR(55),
    release_year INT,
    rating       VARCHAR(15),
    duration     VARCHAR(15),
    listed_in    VARCHAR(250),
    description  VARCHAR(550)
);
```

## Problems and Solutions

### 1. Count the Number of Movies vs TV Shows
![Q1 Output](screenshots/1.png)

---

### 2. Find the Most Common Rating for Movies and TV Shows
![Q2 Output](screenshots/2.png)

---

### 3. List All Movies Released in a Specific Year
![Q3 Output](screenshots/3.png)

---

### 4. Find the Top 5 Countries with the Most Content
![Q4 Output](screenshots/4.png)

---

### 5. Identify the Longest Movie
![Q5 Output](screenshots/5.png)

---

### 6. Find Content Added in the Last 5 Years
![Q6 Output](screenshots/6.png)

---

### 7. Find All Movies/TV Shows by a Specific Director
![Q7 Output](screenshots/7.png)

---

### 8. List TV Shows with More Than 5 Seasons
![Q8 Output](screenshots/8.png)

---

### 9. Count Content Items in Each Genre
![Q9 Output](screenshots/9.png)

---

### 10. Find Top 5 Years with Highest Indian Content Releases
![Q10 Output](screenshots/10.png)

---

### 11. List All Documentary Movies
![Q11 Output](screenshots/11.png)

---

### 12. Find Content Without a Director
![Q12 Output](screenshots/12.png)

---

### 13. Find Movies Featuring a Specific Actor in Last 10 Years
![Q13 Output](screenshots/13.png)

---

### 14. Top 10 Actors in Indian Movies
![Q14 Output](screenshots/14.png)

---

### 15. Categorize Content Based on Keywords
![Q15 Output](screenshots/15.png)

## Findings and Conclusion

- **Content Distribution:** The dataset contains a diverse range of movies and TV shows with varying ratings and genres.
- **Common Ratings:** Insights into the most common ratings provide an understanding of the content's target audience.
- **Geographical Insights:** The top countries and the average content releases by India highlight regional content distribution.
- **Content Categorization:** Categorizing content based on specific keywords helps in understanding the nature of content available on Netflix.

This analysis provides a comprehensive view of Netflix's content and can help inform content strategy and decision-making.

