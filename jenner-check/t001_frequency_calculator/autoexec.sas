/* cap input rows for the captured run */
options obs=100;
/* write two small TMDB-shaped CSV files so the script's infile steps have data */
data _null_;
  file ".\tmdb_5000_movies.csv";
  put 'budget,genres,homepage,id,original_language';
  put '1000,"[{""id"": 28, ""name"": ""Action""}, {""id"": 12, ""name"": ""Adventure""}]",http://a.example,1,en';
  put '2000,"[{""id"": 18, ""name"": ""Drama""}]",http://b.example,2,en';
  put '3000,"[{""id"": 28, ""name"": ""Action""}]",http://c.example,3,en';
run;
data _null_;
  file ".\tmdb_5000_credits.csv";
  put 'movie_id,title,cast,crew';
  put '1,Alpha,"[{""cast_id"": 1, ""character"": ""X"", ""gender"": 2, ""id"": 10, ""name"": ""Ann Lee"", ""order"": 0}, {""cast_id"": 2, ""character"": ""Y"", ""gender"": 1, ""id"": 11, ""name"": ""Bob Ray"", ""order"": 1}]","[{""credit_id"": ""c1"", ""department"": ""Directing"", ""gender"": 2, ""id"": 10, ""job"": ""Director"", ""name"": ""Ann Lee""}, {""credit_id"": ""c2"", ""department"": ""Production"", ""gender"": 1, ""id"": 12, ""job"": ""Producer"", ""name"": ""Cy Dow""}]"';
  put '2,Beta,"[{""cast_id"": 1, ""character"": ""X"", ""gender"": 2, ""id"": 13, ""name"": ""Dee Fox"", ""order"": 0}]","[{""credit_id"": ""c3"", ""department"": ""Production"", ""gender"": 1, ""id"": 13, ""job"": ""Producer"", ""name"": ""Dee Fox""}]"';
  put '3,Gamma,"[{""cast_id"": 1, ""character"": ""X"", ""gender"": 2, ""id"": 14, ""name"": ""Eve Kim"", ""order"": 0}]","[{""credit_id"": ""c4"", ""department"": ""Directing"", ""gender"": 2, ""id"": 15, ""job"": ""Director"", ""name"": ""Gus Poe""}]"';
run;
