create database Netflix_content;
use Netflix_content;

#Data set number
select count(content_id) from netflix_content_dataset ;

# full Data set
select * from netflix_content_dataset ;
 
 #Movies count by there type 
 select type_, count(*) total_number from netflix_content_dataset group by type_;
 
 #Total number of show by lanuage 
 select language,count(*) as total_language_number from netflix_content_dataset group by language;
 
 #Total number of show by Genre
 select genre,count(*) as total_number_of_genre from netflix_content_dataset group by genre;
 
 #Total number of show by country
 select country_production,count(*) as total_show_by_country from netflix_content_dataset group by country_production;
 
 #Max,min,average view country and populare show
 select country_production,max(total_views),max(popularity_score) from netflix_content_dataset 
 group by country_production order by max(total_views),max(popularity_score) desc;
 
 select country_production,min(total_views),min(popularity_score) from netflix_content_dataset 
 group by country_production order by  min(total_views),min(popularity_score) desc;
 
 select country_production,avg(total_views),avg(popularity_score) from netflix_content_dataset 
 group by country_production ;
 
 #Top 10 Most engagement score and low score
 select title,max(engagement_score) as total_score from netflix_content_dataset 
 group by title order by total_score desc limit 10 ;
 
 select title,min(engagement_score) as total_score from netflix_content_dataset 
 group by title order by total_score desc limit 10 ;

#top rank based on genre
SELECT title,
       genre,
       total_views,
       RANK() OVER(PARTITION BY genre ORDER BY total_views DESC) AS rank_in_genre
FROM netflix_content_dataset;

#countent count by the year
SELECT release_year,
       COUNT(*) AS content_count
FROM netflix_content_dataset
GROUP BY release_year
ORDER BY release_year;