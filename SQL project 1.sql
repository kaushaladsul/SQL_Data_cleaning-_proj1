select*
from layoffs;

-- 1. Remove duplicates
-- 2. Standardize data
-- 3. Remove Null values/Blank Values
-- 4. Remove any columns

create table layoff_ws
like layoffs
;

select *
from layoff_ws
;

INSERT layoff_ws
select *
from layoffs
;

select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoffs

;

with duplicate_cte as
(
select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) as row_num
from layoffs
)
select *
from duplicate_cte
where row_num > 1
;

-- but we cannot delete the duplicates directly, for that we need to create a different table with row num
-- left click on tables --> copy to clipboard --> create new statement --> add extra column you need along with data type

CREATE TABLE `layoff_ws2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoff_ws2
;

insert into layoff_ws2

select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoff_ws
;

delete 
from layoff_ws2
where row_num > 1
;

select *
from layoff_ws2
where row_num > 1
;

-- Standardizing data
select company,trim(company)
from layoff_ws2;

update layoff_ws2
set company = trim(company);

select distinct location
from layoff_ws2
order by 1;

select distinct industry
from layoff_ws2
order by 1;

update layoff_ws2
set industry = 'Crypto'
where industry like 'crypto%' ;



select distinct Country
from layoff_ws2
order by 1;

update layoff_ws2
set Country = 'United States'
where Country like 'United States%' ;

-- there's another way to do solike given below
update layoff_ws2
set Country = trim(trailing '.' from country)
where Country like 'United States%' ;



select `date`,
str_to_date(`date`, '%m/%d/%Y')
from layoff_ws2;

update layoff_ws2
set `date` = str_to_date(`date`, '%m/%d/%Y');

alter table layoff_ws2
modify column `date` date;



select *
from layoff_ws2
where total_laid_off is null
and percentage_laid_off is null
;



select *
from layoff_ws2
where industry is null
or industry = ''
;

select t1.company, t1.industry, t2.industry
from layoff_ws2 t1
join layoff_ws2 t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry ='')
and t2.industry is not null;

update layoff_ws2 t1
set industry = null
where industry = '';

update layoff_ws2 t1
join layoff_ws2 t2
	on t1.company = t2.company
set t1.industry = t2.industry
;

-- ----------------------------------------------------------------------------------------------------------------------------------------------------



CREATE TABLE `layoff_ws3` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoff_ws3
;

insert into layoff_ws3

select *,
row_number() over(partition by company,location,industry,total_laid_off,percentage_laid_off,`date`,country,funds_raised_millions) as row_num
from layoff_ws
;

delete 
from layoff_ws3
where row_num > 1
;

select *
from layoff_ws3
where row_num > 1
;

-- Standardizing data
select company,trim(company)
from layoff_ws3;

update layoff_ws3
set company = trim(company);

select distinct location
from layoff_ws3
order by 1;

select distinct industry
from layoff_ws3
order by 1;

update layoff_ws3
set industry = 'Crypto'
where industry like 'crypto%' ;



select distinct Country
from layoff_ws3
order by 1;

update layoff_ws3
set Country = 'United States'
where Country like 'United States%' ;

-- there's another way to do so like given below
update layoff_ws3
set Country = trim(trailing '.' from country)
where Country like 'United States%' ;



select `date`,
str_to_date(`date`, '%m/%d/%Y')
from layoff_ws3;

update layoff_ws3
set `date` = str_to_date(`date`, '%m/%d/%Y');

alter table layoff_ws3
modify column `date` date;



select *
from layoff_ws3
where total_laid_off is null
and percentage_laid_off is null
;



select *
from layoff_ws3
where industry is null
or industry = ''
;

select *
from layoff_ws3 t1
join layoff_ws3 t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry ='')
and t2.industry is not null;

select t1.company, t1.industry, t2.industry
from layoff_ws3 t1
join layoff_ws3 t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry ='')
and t2.industry is not null;

update layoff_ws3 t1
set industry = null
where industry = '';

update layoff_ws3 t1
join layoff_ws3 t2
	on t1.company = t2.company
set t1.industry = t2.industry
where t1.industry is null
	and t2.industry is not null
;

select *
from layoff_ws3
where industry is null or industry ='';

select *
from layoff_ws3
where company like 'bally%';

select *
from layoff_ws3
where total_laid_off is null
and percentage_laid_off is null
;

delete
from layoff_ws3
where total_laid_off is null
and percentage_laid_off is null
;

alter table layoff_ws3
drop column row_num;

select *
from layoff_ws3
;
















