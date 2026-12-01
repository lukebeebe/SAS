ods rtf file="HW2_LukeBeebe_lb943_nbaplayers.rtf" style=journal;
/* import data */
/* all_seasons.csv replaced by a 100-row inline extract (name, height, weight) */
data all_seasons;
infile datalines dsd;
length player_name $40;
input player_name $ player_height player_weight;
datalines;
"Dennis Rodman",198.12,99.79024
"Bob Sura",195.58,90.7184
"Sean Elliott",203.2,99.79024
"Joe Smith",208.28,102.0582
"Oliver Miller",205.74,147.4174
"Rodrick Rhodes",198.12,102.0582
"Arvydas Sabonis",220.98,132.448864
"Jamie Feick",203.2,115.66596000000001
"Tim Legler",193.04,99.79024
"Mark Baker",185.42,79.3786
"Derek Fisher",185.42,90.7184
"Dell Curry",195.58,92.98635999999999
"Anthony Mason",203.2,122.46983999999999
"Tyronn Lue",182.88,79.3786
"Rafer Alston",187.96,77.56423199999999
"Erick Strickland",190.5,95.25432
"Calvin Booth",210.82,109.315672
"Steve Nash",190.5,88.45044
"Maurice Evans",195.58,99.79024
"John Amaechi",208.28,122.46983999999999
"Damone Brown",203.2,91.625584
"Glen Rice",203.2,99.79024
"Anthony Carter",187.96,88.45044
"Flip Murray",193.04,86.18248
"Tony Parker",187.96,81.64656
"Mickael Pietrus",198.12,95.25432
"Steven Smith",203.2,100.243832
"Darko Milicic",213.36,111.13004
"Jerome Moiso",208.28,106.59411999999999
"Walter McCarty",208.28,104.32616
"Dahntay Jones",198.12,95.25432
"Ira Newble",200.66,99.79024
"Malik Rose",200.66,111.13004
"Greg Ostertag",218.44,127.00576000000001
"Calbert Cheaney",200.66,95.25432
"Tony Allen",193.04,96.615096
"Aaron McKie",195.58,94.800728
"Gary Payton",193.04,86.18248
"Nenad Krstic",213.36,117.93392
"Yao Ming",228.6,140.61352
"Daniel Gibson",187.96,87.996848
"Cheikh Samb",215.9,111.13004
"Ramon Sessions",190.5,86.18248
"Tim Thomas",208.28,108.86208
"George Hill",187.96,81.64656
"Robert Swift",215.9,122.46983999999999
"Courtney Lee",195.58,90.7184
"Boris Diaw",203.2,106.59411999999999
"Sasha Vujacic",200.66,92.98635999999999
"Chris Douglas-Roberts",200.66,95.25432
"John Salmons",198.12,93.89354399999999
"Carlos Arroyo",187.96,90.7184
"Shelden Williams",205.74,113.398
"Mehmet Okur",210.82,120.20188
"James Harden",195.58,99.79024
"Alonzo Gee",198.12,99.336648
"Reggie Evans",203.2,111.13004
"Terrel Harris",193.04,86.18248
"Kemba Walker",185.42,83.46092800000001
"Travis Outlaw",205.74,93.89354399999999
"Matt Barnes",200.66,102.511792
"Aron Baynes",208.28,117.93392
"Otto Porter Jr.",203.2,89.811216
"Vitor Faverani",210.82,117.93392
"Jason Collins",213.36,115.66596000000001
"Ersan Ilyasova",208.28,106.59411999999999
"Justin Hamilton",213.36,115.66596000000001
"Jannero Pargo",185.42,83.91452
"Trey Burke",185.42,83.91452
"Brook Lopez",213.36,124.7378
"Maurice Harkless",205.74,97.52228000000001
"Taj Gibson",205.74,102.0582
"Goran Dragic",190.5,86.18248
"Blake Griffin",208.28,113.851592
"Tristan Thompson",205.74,107.95489599999999
"Manny Harris",195.58,83.91452
"Darrun Hilliard",198.12,92.98635999999999
"Rakeem Christmas",205.74,113.398
"Ed Davis",208.28,111.13004
"Bogdan Bogdanovic",198.12,92.98635999999999
"Troy Williams",200.66,98.88305600000001
"Matthew Dellavedova",193.04,89.811216
"Ryan Anderson",208.28,108.86208
"Alfonzo McKinnie",203.2,97.52228000000001
"Gary Clark",203.2,102.0582
"Malachi Richardson",198.12,92.98635999999999
"Jaren Jackson Jr.",210.82,109.769264
"Kelly Olynyk",210.82,108.86208
"Tyrone Wallace",195.58,89.811216
"Deandre Ayton",210.82,113.398
"Jonathan Isaac",210.82,104.32616
"Lamar Stevens",198.12,104.32616
"Theo Pinson",195.58,96.16150400000001
"Sekou Doumbouya",203.2,104.32616
"Brandon Clarke",203.2,97.52228000000001
"Elfrid Payton",190.5,88.45044
"Jemerrio Jones",195.58,79.3786
"Davis Bertans",208.28,102.0582
"Oshae Brissett",200.66,95.25432
"Larry Nance Jr.",200.66,111.13004
;
run;
/* same simple random sample from HW1 */
proc surveyselect data=all_seasons
out=sample
method=srs
sampsize=30
seed=123;
run;
/* avg_height=200.61 cm avg_weight=100.37 kg (from population data) */
data sample1;
set sample;
height1=player_height-200.61;
weight1=player_weight-100.37;
run;
/* t-test on player's heights and weights */
proc means data=sample1 n mean std t prt;
var height1 weight1;
run; /* We do not reject the null on either */
/* finds quintiles */
proc univariate data=sample;
var player_height;
output out=quintile_height
pctlpts = 0 20 40 60 80 100
pctlpre = Q_;
run;
proc univariate data=sample;
var player_weight;
output out=quintile_weight
pctlpts = 0 20 40 60 80 100
pctlpre = Q_;
run;
proc print data=quintile_height;
run;
proc print data=quintile_weight;
run;
/* uses quintiles to seperate player's positions based on height and weight */
data sample2;
set sample;
if player_height>=209.55 then position=5;
if 203.2<=player_height<209.55 then position=4;
if 198.12<=player_height<203.2 then position=3;
if 193.04<=player_height<198.12 then position=2;
if player_height<193.04 then position=1;
run;
data sample3;
set sample;
if player_weight>=115.212 then position=5;
if 107.048<=player_weight<115.212 then position=4;
if 98.2027<=player_weight<107.048 then position=3;
if 92.3060<=player_weight<98.2027 then position=2;
if player_weight<92.3060 then position=1;
run;
proc print data=sample2;
var player_name position;
run;
proc print data=sample3;
var player_name position;
run;
proc freq data=sample2;
tables position;
run;
proc freq data=sample3;
tables position;
run;
/* interesting the quintiles didn't work out for player_height,
might've messed up somewhere */
proc corr data=sample;
var player_height;
with player_weight;
run;
/* strong, positive correlation between the variables at R^2=0.71655 */
ods rtf close;
