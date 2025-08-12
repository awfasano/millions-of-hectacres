
global data  "C:\Users\vgald\OneDrive\Desktop\SAR_DATA\3. Output"
global out   "C:\Users\vgald\OneDrive\Desktop\SAR_DATA\4. Indicators"



******* Forest  area share 

import delimited "$data\Forest\2020\forest_area_by_admin0_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME variable var_label value

gen year=2020

tempfile  forest0_20
save  "`forest0_20'"


import delimited "$data\Forest\2010\forest_area_by_admin0_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME variable var_label value

gen year=2010

tempfile  forest0_10
save  "`forest0_10'"




import delimited "$data\Forest\2015\forest_area_by_admin0_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME variable var_label value

gen year=2015

tempfile  forest0_15
save  "`forest0_15'"




import delimited "$data\Forest\2020\forest_area_by_admin1_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME variable var_label value
gen year=2020
tempfile  forest1_20
save  "`forest1_20'"



import delimited "$data\Forest\2010\forest_area_by_admin1_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME variable var_label value
gen year=2010
tempfile  forest1_10
save  "`forest1_10'"


import delimited "$data\Forest\2015\forest_area_by_admin1_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME variable var_label value
gen year=2015
tempfile  forest1_15
save  "`forest1_15'"




import delimited "$data\Forest\2020\forest_area_by_admin2_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME  L2_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME   L2_CODE L2_NAME variable var_label value
gen year=2020
tempfile  forest2_20
save  "`forest2_20'"


import delimited "$data\Forest\2010\forest_area_by_admin2_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME  L2_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME   L2_CODE L2_NAME variable var_label value
gen year=2010
tempfile  forest2_10
save  "`forest2_10'"


import delimited "$data\Forest\2015\forest_area_by_admin2_aggregated.csv", case(preserve) clear
gsort -Disputed  L0_NAME  L1_NAME  L2_NAME
drop  total_area wb_status
gen  variable="forest"
gen var_label = "Forest area (millions of hectares)"
rename  forest_area  value 
order   geo_level sovereign Disputed L0_CODE L0_NAME  L1_CODE L1_NAME   L2_CODE L2_NAME variable var_label value
gen year=2015
tempfile  forest2_15
save  "`forest2_15'"


use  `forest0_10'  , clear
append using  `forest0_15'
append using  `forest0_20'
append using  `forest1_10'
append using  `forest1_15'
append using  `forest1_20'
append using  `forest2_10'
append using  `forest2_15'
append using  `forest2_20'


order  geo_level year  sovereign Disputed L0_CODE L0_NAME L1_CODE L1_NAME L2_CODE L2_NAME variable var_label value

export delimited using "$out\Forest_spatial_Indicators_Levels_0_1_2.csv", replace







