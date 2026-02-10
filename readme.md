# Netflix Movies and TV Shows Data Analysis using SQL

![](logo.jpg)

## Overview
This project involves a comprehensive analysis of Netflix's movies and TV shows data using SQL. The goal is to extract valuable insights and answer various business questions based on the dataset. The following README provides a detailed account of the project's objectives, business problems, solutions, findings, and conclusions.

## Objectives

- Analyze the distribution, growth, and release trends of Movies and TV Shows on Netflix.
- Identify key contributors to Netflix content, including top countries, directors, and actors.
- Examine content characteristics such as ratings, maturity levels, genres, and movie durations.
- Detect multi-genre titles and content added to Netflix significantly after initial release.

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

### 1. What is the distribution of Movies vs TV Shows on Netflix?
![Q1 Output](screenshots/1.png)


---

### 2. Which countries produce the most Netflix content?
![Q2 Output](screenshots/2.png)

---

### 3. How many titles are released each year?
![Q3 Output](screenshots/3.png)

---

### 4. What are the most common content ratings on Netflix?
![Q4 Output](screenshots/4.png)

---

### 5. Which directors have the highest number of titles on Netflix?
![Q5 Output](screenshots/5.png)

---

### 6.What percentage of Netflix content is meant for mature audiences?
![Q6 Output](screenshots/6.png)

---

### 7. What are the top 10 most common genres on Netflix?
![Q7 Output](screenshots/7.png)

---

### 8. Which actors appear most frequently in Netflix content?
![Q8 Output](screenshots/8.png)

---

### 9. How many titles were added to Netflix each year?
![Q9 Output](screenshots/9.png)

---

### 10. Which countries dominate Movies vs TV Shows on Netflix?
![Q10 Output](screenshots/10.png)

---

### 11.  What is the average duration of movies on Netflix?
![Q11 Output](screenshots/11.png)

---

### 12. Which release year has the highest number of Netflix titles?
![Q12 Output](screenshots/12.png)

---

### 13. Which Netflix titles belong to three or more genres?
![Q13 Output](screenshots/13.png)

---

### 14. Who are the top 5 directors by number of movies on Netflix?
![Q14 Output](screenshots/14.png)

---

### 15.  Which titles were added to Netflix more than 5 years after release?
![Q15 Output](screenshots/15.png)

## Findings and Conclusion

- **Content Distribution:** The dataset contains a diverse range of movies and TV shows with varying ratings and genres.
- **Common Ratings:** Insights into the most common ratings provide an understanding of the content's target audience.
- **Geographical Insights:** The top countries and the average content releases by India highlight regional content distribution.
- **Content Categorization:** Categorizing content based on specific keywords helps in understanding the nature of content available on Netflix.

This analysis provides a comprehensive view of Netflix's content and can help inform content strategy and decision-making.

