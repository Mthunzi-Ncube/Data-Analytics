* Mthunzi Ncube 48719242;
*Question 1.1;
*===========================================================================================================================================;
data work.Task_time;
input Times;
datalines ;
38.2
43.9
38.4
26.2
41.3
42.3
37.5
37.2
41.2
42.3
31
50.1
37.3
36.7
31.8
run;

*Question 1.2;
*===========================================================================================================================================;
proc means data=work.Task_time;
var Times;
output out=work.Ci_stat
mean=Average 
n=N 
std=std_dev;
run;

*Question 1.3;
*===========================================================================================================================================;
data work.CI_95;
set work.CI_Stat ;
alpha = 0.05; 
df = N - 1;
stdError = std_dev / sqrt(N);
Critical_value = quantile('T', 1-alpha/2, df);
lower_bound = average - (Critical_value * stdError);
upper_bound = average + (Critical_value * stdError);
run;

*Question 1.4;
*===========================================================================================================================================;
proc print data=work.CI_95;
run;

*Question 2;
*===========================================================================================================================================;
libname Assign1 "C:\STTN317\NcubeMB48719242";
run;

*Question 3;
*===========================================================================================================================================;
data work.rating;
set Assign1.Sales;
format Birth_date Hire_date ddyymm10;
where Country = 'AU';
if Job_Title = 'Chief Sales Officer' then score = 3.7;
	else if Job_Sales = 'Sales Rep. IV' then score = 3.3;
	else if Job_sales = 'Senior Sales Manager' then score = 3.5;
	else score = 3.6;
run;
proc print data=work.rating;
run;

*Question 4;
*===========================================================================================================================================;
proc sql;
create table work.bonus as select Staff_ID,Salary,Gender,
int(0.04*(Salary)) as Bonus
from Assign1.Staff_locations
where calculated bonus  > 3000;
quit;

*Question 5;
*===========================================================================================================================================;
proc sql;
create table work.staff_cleaned as
select SL.Staff_Name,SL.Town,SR.Role_Title
from Assign1.Staff_locations as SL
inner join Assign1.Support_roles as SR
on SL.Staff_ID = SR.Staff_ID
where SL.Town ^= 'Unknown';
quit;

*Question 6 & 7;
*===========================================================================================================================================;

proc freq data = work.academic;
tables years*X3 /nocum nopercent;
run;
ods select Normality Histogram;
Title j=center color=red height=16pt "Testing normality ";
proc univariate data=work.academic normal;
var x1;
histogram/normal;
run;
ods select all;
*Histogram is smooth and the line is more or less symmetric thus implying normality
p-value= 0.702
test statistic = 0.98032
Null hypothesis reading exhibits normality
Alternative hypothesis doesn't exhibit normality
p greater than alpha do not reject null hypothesis, insignificant data to determine it's not normally distributed

*Question 8;
*===========================================================================================================================================;
Proc Means data = Work.Academic mean median mode clm alpha = 0.1;
Var x1;
Class Year;
run;
*Third-year students achieved a higher mean typing speed, and since their 90% confidence intervals do not overlap 
with those of the first-year students, the difference is statistically significant. This suggests that typing speed 
improves as students progress through their academic years;
