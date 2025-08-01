//importing file
use "/Users/francescapettirosso/Desktop/data/694754_Combined 6 countries_Stata_21-01-2025.dta", clear

//only keeping observations in the US
describe hidCountry
//hidCountry is a byte variable

label list labels13
//USA associated to the number 1
drop if hidCountry != 1
tab hidCountry
//saving only USA
save "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025.dta", replace
use "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025.dta"
//keeping only first 385 observations for text analisys
///not needed
count  // Counts total observations before
keep in 1/611 //since 226 are missing
count  // Counts total observations after
save "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_FirstQualAnalysis_07-02-2025.dta", replace
use "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_FirstQualAnalysis_07-02-2025.dta"

//we decided to delete the observations for which Q20bfollowup is missing
use "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025.dta", replace
//before deleting missing we have 2500 observations
count if Q20b_followup == ""
// there are 226 missing, which is 9,04% of the data/694754_Combined
drop if Q20b_followup == ""
//now we have 2274 observations
save "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025_no_missing.dta", replace
//testing dataset, this time 400 instead of 385
keep in 1/400
save "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025_400_test.dta", replace

//checking number of observations
use "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025.dta", replace
//we have 2500 only US prior to adding Black American
use "/Users/francescapettirosso/Desktop/data250118_add_black_original.dta", replace
//we have 1001 observations
use "/Users/francescapettirosso/Desktop/data/2501181_Merged.dta", replace
//we have 16230 but with all countries
label list labels13
drop if hidCountry != 1
tab hidCountry
//in total we have 3501 observations -> nice
save"/Users/francescapettirosso/Desktop/data/2501181_Merged_USOnly.dta", replace

//additional qualitative analysis
//in order to take care of validation and test datasets we are going to append from already used files in order to be sure that what I took as test sample is recognisable and corresponds to the same order
use "/Users/francescapettirosso/Desktop/data/250118_add_black_original.dta", replace
drop if Q20b_followup == ""
drop if hidCountry != 1
//here we do not have missing
save "/Users/francescapettirosso/Desktop/data/250118_add_black_original_nomissing.dta", replace
use "/Users/francescapettirosso/Desktop/data/694754_OnlyUSA_07-02-2025_no_missing.dta", replace //in which we have only US and no missing
append using "/Users/francescapettirosso/Desktop/data/250118_add_black_original_nomissing.dta"
save "/Users/francescapettirosso/Desktop/data/finaldataset.dta", replace
use "/Users/francescapettirosso/Desktop/data/finaldataset.dta", replace
//delete examples used for the instructions

//additional qualitative analysis n=100 for black american respondents
use "/Users/francescapettirosso/Desktop/data/finaldataset.dta", replace
keep in 2275/2374
save "/Users/francescapettirosso/Desktop/data/additional100AfricAm.dta", replace
//append is at the end of previous files

//importing results from llm analysis
import delimited "/Users/francescapettirosso/Desktop/data/FinalDataset_llm.csv"
//adding analysis of previously deleted test and validation datasets
use "/Users/francescapettirosso/Desktop/data/finaldataset.dta"
export excel using "finaldataset09042025", firstrow(variables)

//final dataset

import excel "/Users/francescapettirosso/Desktop/data/finaldataset2.xlsx", sheet("Sheet1") firstrow clear

use "/Users/francescapettirosso/Desktop/data/data10042025.dta"
tab genderr3oe
tab gender

//since only 8 people have a gender different from male and female, I am only gojng to use gender
//49.80% Female and 49.95% Male
tab age
//we have more or less 2% of the sample for each age between 18 and 65

tab employment
tab income_us
tab sexual_orientation
replace sexual_orientation = "99" if sexual_orientation == ""
// 255 missing

gen str100 ethnicity = ""

replace ethnicity = ethnicity + "White, "                    if Q1r1 == 1
replace ethnicity = ethnicity + "Black or African American, " if Q1r2 == 1
replace ethnicity = ethnicity + "American Indian or Alaska Native, " if Q1r3 == 1
replace ethnicity = ethnicity + "Asian Indian, "             if Q1r4 == 1
replace ethnicity = ethnicity + "Other Asian, "              if Q1r5 == 1
replace ethnicity = ethnicity + "Native Hawaiian, "          if Q1r6 == 1
replace ethnicity = ethnicity + "Other Pacific Islander, "   if Q1r7 == 1
replace ethnicity = ethnicity + "Some other race, "          if Q1r8 == 1
replace ethnicity = ethnicity + "Don't know, "               if Q1r77 == 1

* Remove the trailing comma and space
replace ethnicity = substr(ethnicity, 1, length(ethnicity)-2) if ethnicity != ""

tab ethnicity
//
describe gender //string
describe age //byte
describe ethnicity //string
describe income_us //string
describe bmi //string

//counting missing values
count if gender == "" //0 missing values
misstable summarize age, all //0 missing values
count if ethnicity == "" //0 missing values
count if income_us== "" //0 missing values
count if employment == "" //0 missing values
count if bmi == "" //119 missing values
count if sexual_orientation == "" //0 missing values
count if education == "" //0 missing values
count if marital == "" //0 missing values

drop gender_num
gen gender_num=.
replace gender_num=0 if gender=="Male"
replace gender_num=1 if gender=="Female"


//relabeling the variables
label variable record "record: Record number"
label variable uuid "uuid: Participant identifier"
label variable status "status: Participant status"
label variable country "Country: Country from URL."
label variable dtrackr1 "Track 1 - Dummy holding the tracking details"
label variable dtrackr2 "Track 2 - Dummy holding the tracking details"
label variable dtrackr3 "Track 3 - Dummy holding the tracking details"
label variable dtrackr4 "Track 4 - Dummy holding the tracking details"
label variable dtrackr5 "Track 5 - Dummy holding the tracking details"
label variable dtrackr6 "Track 6 - Dummy holding the tracking details"
label variable dtrackr7 "Track 7 - Dummy holding the tracking details"
label variable dtrackr8 "Track 8 - Dummy holding the tracking details"
label variable dtrackr9 "Track 4 - Dummy holding the tracking details"
label variable dtrackr10 "Track 10 - Dummy holding the tracking details"
label variable dage "dAge - dummy holds age breaks"
label variable hidcountry "hidCountry: Country"

label variable q1r1 "White"
label variable q1r2 "Black or African American"
label variable q1r3 "American Indian or Alaska Native"
label variable q1r4 "Asian Indian"
label variable q1r5 "Other Asian"
label variable q1r6 "Native Hawaiian"
label variable q1r7 "Other Pacific Islander"
label variable q1r8 "Some other race"
label variable q1r77 "Don't know"

label variable q1a "Q1a: if you had to choose, which of these races do you identify most with"
label variable q8 "Q8: Would you say your own health, in general, is excellent, very good..?"
label variable q8a "Q8a: Could you give an approximate estimate?"
label variable q10 "Q10: What is your height (in cm)?"
label variable noanswerq10_n77 "noanswerQ10_n77: What is your height (in cm)?: Don't know - No Answer"
label variable q10_usr1 " Q10_USr1: What is your height (in feet and inches)?"
label variable q10_usr1 " Q10_USr2: What is your height (in feet and inches)?"
label variable noanswerq10_us_n77 "noanswerQ10_us_n77: What is your height (in cm)?: Don't know - No Answer"

label variable q10a " Q10a: Could you give an approximate estimate?"
label variable q11_us "Q11_US: What is your weight (in lbs)?"
label variable recodebmi "recodeBMI: Do you think you are underweight, normal weight, overweight or obese?"
label variable q12 "Q12: Which of the following types do you consider yourself to be?"
label variable q13 "Q13: Which of the following types do other people consider you to be?"
label variable q14 "Q13: What is the weight you would like to reach or keep (in kg)?"
label variable q14_us "Q14_US: What is the weight you would like to reach or keep (in lbs)?"
label variable q15 "Q15: Did you try to lose weight during the last two years?"
label variable q15ar1 "Q15ar1: Improving diet - How did you do this?"
label variable q15ar2 "Q15ar2: Exercising more - How did you do this?"
label variable q15ar3 "Q15ar3: Taking diet pills - How did you do this?"
label variable q16 "Q16: Did you try to gain weight during the laxt two years?"
label variable q16ar1 "Q15ar1: Improving diet - How did you do this?"
label variable q16ar2 "Q15ar2: Exercising more - How did you do this?"
label variable q16ar3 "Q15ar3: Taking diet pills - How did you do this?"

label variable q17 "Q17: Do you think you are underweight, normal weight, overweight or obese?"

label variable q18r2 "Q18r3: Weight - Please indicate how dissatisfied or satisfied you are with"

label variable q18r5 "Q18r5: Overall appearance - Please indicate how dissatisfied or satisfied you are with "

label variable q19r2 "Q19r2: Weight - Please indicate how important you find the appearance of each of"
label variable q19r5 "Q19r5: Overall appearance - Please indicate how important you find the appearance of each of"

label variable q20b_f "Q20b_F: Which figure is most similar to what you consider ideal body weight?"
label variable q20b_m "Q20b_M: Which figure is most similar to what you consider ideal body weight?"


//Converting health, etc variables to numeric
gen body_functionality_num = real(body_functionality_llm)
describe body_functionality_num
//19 missing values
gen health_num = real(health_llm)
//19 missing values
gen appearance_num = real(appearance_llm)
//19 missing values
gen averageness_num = real(averageness_llm)
//19 missing values
gen body_as_a_project_num = real(body_as_a_project_llm)
//19 missing values
gen resistance_to_cultural_num = real(resistance_to_cultural_pressures)
//19 missing values

//should i compute missing values myself?

//I looked at validation dataset to check whether there is much divergence between body functionality cases since we have only 16 (<20) of them
//high divergence and not good coding -> drop body functionality

//missing values for row 40, 148, 533, 716, 896, 1370, 1536, 1662, 1743, 1788, 1829, 2196, 2219, 2283, 2368, 2736, 2871, 2947, 3120, 

//row 40: Q20b_followup void - uuid: ksgjpwdvstktd7qc 
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

//row 148: "Similar" - uuid: tgvghxvssbkkj8u5
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="tgvghxvssbkkj8u5"
replace body_functionality_num=0 if uuid=="tgvghxvssbkkj8u5"
replace appearance_num=0 if uuid=="tgvghxvssbkkj8u5"
replace averageness_num=0 if uuid=="tgvghxvssbkkj8u5"
replace body_as_a_project_num=0 if uuid=="tgvghxvssbkkj8u5"
replace resistance_to_cultural_num=0 if uuid=="tgvghxvssbkkj8u5"
//row 533: "Couples together" - uuid: wrj430wjjt0n9fap
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="wrj430wjjt0n9fap"
replace body_functionality_num=0 if uuid=="wrj430wjjt0n9fap"
replace appearance_num=0 if uuid=="wrj430wjjt0n9fap"
replace averageness_num=0 if uuid=="wrj430wjjt0n9fap"
replace body_as_a_project_num=0 if uuid=="wrj430wjjt0n9fap"
replace resistance_to_cultural_num=0 if uuid=="wrj430wjjt0n9fap"

//row 716: Q20b_followup void - uuid: 45p4qze4x1hddrf4
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

//row 896: "ok" - uuid: q9nnx43nj246k2gk
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="q9nnx43nj246k2gk"
replace body_functionality_num=0 if uuid=="q9nnx43nj246k2gk"
replace appearance_num=0 if uuid=="q9nnx43nj246k2gk"
replace averageness_num=0 if uuid=="q9nnx43nj246k2gk"
replace body_as_a_project_num=0 if uuid=="q9nnx43nj246k2gk"
replace resistance_to_cultural_num=0 if uuid=="q9nnx43nj246k2gk"

// row 1370: "build" - uuid: 2gdrugdveaqgdw6b
// health=0, appearance=1, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="2gdrugdveaqgdw6b"
replace body_functionality_num=0 if uuid=="2gdrugdveaqgdw6b"
replace appearance_num=0 if uuid=="2gdrugdveaqgdw6b"
replace averageness_num=1 if uuid=="2gdrugdveaqgdw6b"
replace body_as_a_project_num=0 if uuid=="2gdrugdveaqgdw6b"
replace resistance_to_cultural_num=0 if uuid=="2gdrugdveaqgdw6b"

// row 1536: Q20b_followup void - uuid: 02hrxnjhq804vrq1
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

// row 1662: Q20b_followup void - uuid: gxests2u3jyshvqb
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

// row 1743: Q20b_followup void- uuid: v78jfxu7mr4ycmx2
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

// row 1788: "consider" - uuid: 8u2fwequ53r5v2a5
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="8u2fwequ53r5v2a5"
replace body_functionality_num=0 if uuid=="8u2fwequ53r5v2a5"
replace appearance_num=0 if uuid=="8u2fwequ53r5v2a5"
replace averageness_num=0 if uuid=="8u2fwequ53r5v2a5"
replace body_as_a_project_num=0 if uuid=="8u2fwequ53r5v2a5"
replace resistance_to_cultural_num=0 if uuid=="8u2fwequ53r5v2a5"

// row 1829: "Overall body is in proportion from head to toe, clear definition between body parts" - uuid: a4s8jg3hepe5yyuh
//health=0, appearance=0, body functionality=0, averageness=1, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="a4s8jg3hepe5yyuh"
replace body_functionality_num=0 if uuid=="a4s8jg3hepe5yyuh"
replace appearance_num=0 if uuid=="a4s8jg3hepe5yyuh"
replace averageness_num=1 if uuid=="a4s8jg3hepe5yyuh"
replace body_as_a_project_num=0 if uuid=="a4s8jg3hepe5yyuh"
replace resistance_to_cultural_num=0 if uuid=="a4s8jg3hepe5yyuh"

// row 2196: Q20b_followup void - uuid: gp2rs5tegd1920v3
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

// row 2219 "I didn't really think about a response" -uuid: bg16cxfdfkws6bpr
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="bg16cxfdfkws6bpr"
replace body_functionality_num=0 if uuid=="bg16cxfdfkws6bpr"
replace appearance_num=0 if uuid=="bg16cxfdfkws6bpr"
replace averageness_num=0 if uuid=="bg16cxfdfkws6bpr"
replace body_as_a_project_num=0 if uuid=="bg16cxfdfkws6bpr"
replace resistance_to_cultural_num=0 if uuid=="bg16cxfdfkws6bpr"

// row 2283: "The ideal weight in my eyes, for the woman I choose the ideal boy weight close to what I want to be at" - uuid: 45v1772z74hah5y3
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="45v1772z74hah5y3"
replace body_functionality_num=0 if uuid=="45v1772z74hah5y3"
replace appearance_num=0 if uuid=="45v1772z74hah5y3"
replace averageness_num=0 if uuid=="45v1772z74hah5y3"
replace body_as_a_project_num=0 if uuid=="45v1772z74hah5y3"
replace resistance_to_cultural_num=0 if uuid=="45v1772z74hah5y3r"

// row 2368: "Design" -uuid: wpaa1m0n4dxtu20s
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="wpaa1m0n4dxtu20s"
replace body_functionality_num=0 if uuid=="wpaa1m0n4dxtu20s"
replace appearance_num=0 if uuid=="wpaa1m0n4dxtu20s"
replace averageness_num=0 if uuid=="wpaa1m0n4dxtu20s"
replace body_as_a_project_num=0 if uuid=="wpaa1m0n4dxtu20s"
replace resistance_to_cultural_num=0 if uuid=="wpaa1m0n4dxtu20s"

// row 2736: "Seems to be ok" - uuid: 3dv26699g398spa3
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="3dv26699g398spa3"
replace body_functionality_num=0 if uuid=="3dv26699g398spa3"
replace appearance_num=0 if uuid=="3dv26699g398spa3"
replace averageness_num=0 if uuid=="3dv26699g398spa3"
replace body_as_a_project_num=0 if uuid=="3dv26699g398spa3"
replace resistance_to_cultural_num=0 if uuid=="3dv26699g398spa3"

// row 2871: "This is what I want" - uuid: n1r7zuq6qfkp96wc
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0
replace health_num=0 if uuid=="n1r7zuq6qfkp96wc"
replace body_functionality_num=0 if uuid=="n1r7zuq6qfkp96wc"
replace appearance_num=0 if uuid=="n1r7zuq6qfkp96wc"
replace averageness_num=0 if uuid=="n1r7zuq6qfkp96wc"
replace body_as_a_project_num=0 if uuid=="n1r7zuq6qfkp96wc"
replace resistance_to_cultural_num=0 if uuid=="n1r7zuq6qfkp96wc"

// row 2947: void -uuid: vnsb380pynmjbe6q
// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing
//row 3120: void- uuid: mgk1demxfwew2rpc

// health=0, appearance=0, body functionality=0, averageness=0, body as a project=0, resistance to cultural pressures=0 - since it is void we leave it missing

//in the end we have 8 missing

save "/Users/francescapettirosso/Desktop/data/data10042025.dta", replace

//logit
logit health_num gender_num
logit appearance_num gender_num
logit averageness_num gender_num
logit body_as_a_project_num gender_num
logit resistance_to_cultural_num gender_num

logit health_num age
logit appearance_num age
logit averageness_num age
logit body_as_a_project_num age
logit resistance_to_cultural_num age

//gender and health -H1
label define gender_lbl 0 "Male" 1 "Female"
label values gender_num gender_lbl

graph bar (count), over(health_num) over(gender_num) ///
    title("Frequency of Health Outcomes by Gender") ///
    ytitle("Frequency") ///
    bar(1, color(blue)) bar(2, color(green)) ///
    blabel(bar, size(small))

// PERCENTAGES CALCULATION
* Calculate the total number of observations by gender
bysort gender_num: gen total_gender = _N
* Calculate the number of people with health_num == 1 by gender
bysort gender_num (health_num): gen health_1_count = sum(health_num == 1)
* Calculate the number of people with health_num == 0 by gender
bysort gender_num (health_num): gen health_0_count = sum(health_num == 0)
* Calculate the percentage of health_num == 1 by gender
gen health_1_percentage = (health_1_count / total_gender) * 100
* Calculate the percentage of health_num == 0 by gender
gen health_0_percentage = (health_0_count / total_gender) * 100

graph bar (percent), over(health_num) over(gender_num) ///
    blabel(bar, size(small)) ///
    title("Percentage of Health Outcomes by Gender") ///
    ytitle("Percentage") ///
    bar(1, color(blue)) bar(2, color(green))
	
ttest health_num, by(gender_num)

//gender and appearance -H2
// PERCENTAGES CALCULATION
* Calculate the total number of observations by gender
bysort gender_num: gen total_gender = _N
* Calculate the number of people with health_num == 1 by gender
bysort gender_num (appearance_num): gen appearance_1_count = sum(appearance_num == 1)
* Calculate the number of people with health_num == 0 by gender
bysort gender_num (appearance_num): gen appearance_0_count = sum(appearance_num == 0)
* Calculate the percentage of appearance_num == 1 by gender
gen appearance_1_percentage = (appearance_1_count / total_gender) * 100
* Calculate the percentage of appearance_num == 0 by gender
gen appearance_0_percentage = (appearance_0_count / total_gender) * 100

graph bar (percent), over(appearance_num) over(gender_num) 
    blabel(bar, size(small)) 
    title("Percentage of Appearance Outcomes by Gender") 
    ytitle("Percentage") 
    bar(1, color(blue)) bar(2, color(green))
	
ttest appearance_num, by(gender_num)
	
//age and appearance
gen age_group = .
replace age_group = 1 if age < 41    // Younger individuals
replace age_group = 2 if age >= 41

// PERCENTAGES CALCULATION
* Calculate the total number of observations by gender
bysort age_group: gen total_age = _N
* Calculate the number of people with appearance_num == 1 by age_group
bysort age_group (appearance_num): gen appearance_1_count_1 = sum(appearance_num == 1)
* Calculate the number of people with appearance_num == 0 by age_group
bysort age_group (appearance_num): gen appearance_0_count_1 = sum(appearance_num == 0)
* Calculate the percentage of appearance_num == 1 by gender
gen appearance_1_percentage_1 = (appearance_1_count_1 / total_age) * 100
* Calculate the percentage of appearance_num == 0 by gender
gen appearance_0_percentage_1 = (appearance_0_count_1 / total_age) * 100

graph bar (percent), over(appearance_num) over(age_group) 
    blabel(bar, size(small)) 
    title("Percentage of Appearance Outcomes by Age") 
    ytitle("Percentage") 
    bar(1, color(blue)) bar(2, color(green))
//arrivata qua	
ttest appearance_num, by(age_group)

//age and health
* Calculate the number of people with appearance_num == 1 by age_group
bysort age_group (health_num): gen health_1_count_1 = sum(health_num == 1)
* Calculate the number of people with appearance_num == 0 by age_group
bysort age_group (health_num): gen health_0_count_1 = sum(health_num == 0)
* Calculate the percentage of appearance_num == 1 by gender
gen health_1_percentage_1 = (health_1_count_1 / total_age) * 100
* Calculate the percentage of appearance_num == 0 by gender
gen health_0_percentage_1 = (health_0_count_1 / total_age) * 100

graph bar (percent), over(health_num) over(age_group) 
    blabel(bar, size(small)) 
    title("Percentage of Appearance Outcomes by Age") 
    ytitle("Percentage") 
    bar(1, color(blue)) bar(2, color(green))
	
ttest health_num, by(age_group)

save "/Users/francescapettirosso/Desktop/data/data10042025.dta", replace

gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"

* Step 1: Get total people per ethnic group
bysort ethnicity_group: gen total_ethnicity = _N

* Step 2: Count resistance == 1 within each group
bysort ethnicity_group (resistance_to_cultural_num): gen resistance_1_count = sum(resistance_to_cultural_num == 1)
bysort ethnicity_group: replace resistance_1_count = resistance_1_count[_N]

* Step 3: Count resistance == 0 within each group
bysort ethnicity_group (resistance_to_cultural_num): gen resistance_0_count = sum(resistance_to_cultural_num == 0)
bysort ethnicity_group: replace resistance_0_count = resistance_0_count[_N]

* Step 4: Calculate percentages within each group
gen resistance_1_percentage = (resistance_1_count / total_ethnicity) * 100
gen resistance_0_percentage = (resistance_0_count / total_ethnicity) * 100


graph bar (percent), over(resistance_to_cultural_num) over(ethnicity_group) 
    blabel(bar, size(small)) 
    title("Resistance to Cultural Pressure")
    bar(1, color(blue)) bar(2, color(green))

//unequal t-test since White is larger sample than African American

gen income_ordered = .
replace income_ordered = 1 if income_us == "Less than $20,000"
replace income_ordered = 2 if income_us == "$20,000 - $39,999"
replace income_ordered = 3 if income_us == "$40,000 - $59,999"
replace income_ordered = 4 if income_us == "$60,000 - $79,999"
replace income_ordered = 5 if income_us == "$80,000 - $119,999"
replace income_ordered = 6 if income_us == "$120,000 - $159,999"
replace income_ordered = 7 if income_us == "$160,000 - $199,999"
replace income_ordered = 8 if income_us == "$200,000 - $399,999"
replace income_ordered = 9 if income_us == "$400,000 - $799,999"
replace income_ordered = 10 if income_us == "$800,000 or more"

label define income_lbl 1 "Less than $20k" 2 "$20k-$39k" 3 "$40k-$59k" 4 "$60k-$79k" 5 "$80k-$119k" 6 "$120k-$159k" 7 "$160k-$199k" 8 "$200k-$399k" 9 "$400k-$799k" 10 "$800k or more"

label values income_ordered income_lbl

tab income_ordered

save "/Users/francescapettirosso/Desktop/liliya/data16042025.dta", replace

//DESCRIPTIVES
//checking how many people mentioned both the health and the appearance concept                             
count if health_num==1 & appearance_num==1
//124
//percentahe is 3,8%
count if health_num==1
//456 - 27% of people who mentioned health, also mentioned appearance
count if appearance_num==1
//1047 - 11,8% of people who mentioned appearance, also mentioned health

//checking how many people mentioned both the health and the averageness concept
count if health_num==1 & averageness_num==1
//81
//percentage is 2,5%
//18% of the people who mentioned health, also mentioned averageness
count if averageness_num==1
//517
//15,66% of people who mentioned averageness, also mentioned health

//checking how many people mentioned both the health and the body as project concept
count if health_num==1 & body_as_a_project_num==1
//20
//percentage is 0,61%
//4,4% of people who mentioned health, also mentioned body as a project
count if body_as_a_project_num==1
//280
//7,14% of people who mentioned body as a project, also mentioned health

//checking how many people mentioned both the health and the reistance to cultural pressures concept
count if health_num==1 & resistance_to_cultural_num==1
//18
//percentage is 0,54%
//3,94% of people who mentioned health also mentioned resistance to cultural pressures
count if resistance_to_cultural_num==1
//189
//9,5% of people who mentioned resistance to cultural pressures also mentioned health

//checking how many people mentioned both the appearance and averageness concepts
count if appearance_num==1 & averageness_num==1
//136
//percentage is 4,15%
//12,9% of the people who mentioned appearance, also mentioned averageness
//26,3% of the people who mentioned averageness, also mentioned appearance


//checking how many people mentioned both the appearance and body as a project concept
count if appearance_num==1 & body_as_a_project_num==1
//61
//percentage is 1,86%
//5,82% of people who mentioned appearance also mentioned body as a project
//21,7% of people who mentioned body as a project also mentioned appearance

//checking how many people mentioned both the appearance and resistance to cultural pressures concepts
count if appearance_num==1 & resistance_to_cultural_num==1
//8
//percentage is 0,244%
//0,76% of people who mention appearance also mention resistance to cultural pressures
//4,23% of people who mention resistance to cultural pressures also mention appearance

//checking how many people mentioned both the averageness and body as a project concept
count if averageness_num==1 & body_as_a_project_num==1
//8
//percentage is 0,244%
//1,5% of people who mentioned averageness, also mentioned body as a project
//2,86% of people who mentioned body as a project, also mentioned averageness

//checking how many people mentioned both the averageness and resistance to cultural pressures concept
count if averageness_num==1 & resistance_to_cultural_num==1
//7
//percentage is 0,21%
//1,35% of people who mentioned averageness, also mentioned resistance to cultural pressures
//3,70% of people who mentioned resistance to cultural pressures, also mentioned averageness

//checking how many people mentioned both the body as a project and resistance to cultural pressures concepts
count if body_as_a_project_num==1 & resistance_to_cultural_num==1
//2
//percentage is 0,06%
//0,7% of people who mentioned body as a project, also mentioned resistance to cultural pressures
//1,05% of people who mentioned reistance to cultural pressures, also mentioned body as a project


//FIGURES AND CONCEPTS
tab q20b_f

replace q20b_f = "Figure 1" if strpos(q20b_f, "F_1.jpg")
replace q20b_f = "Figure 2" if strpos(q20b_f, "F_2.jpg")
replace q20b_f = "Figure 3" if strpos(q20b_f, "F_3.jpg")
replace q20b_f = "Figure 4" if strpos(q20b_f, "F_4.jpg")
replace q20b_f = "Figure 5" if strpos(q20b_f, "F_5.jpg")
replace q20b_f = "Figure 6" if strpos(q20b_f, "F_6.jpg")
replace q20b_f = "Figure 7" if strpos(q20b_f, "F_7.jpg")
replace q20b_f = "Figure 8" if strpos(q20b_f, "F_8.jpg")
replace q20b_f = "Figure 9" if strpos(q20b_f, "F_9.jpg")
replace q20b_f = "Figure 10" if strpos(q20b_f, "F_10.jpg")
replace q20b_f = "Figure 11" if strpos(q20b_f, "F_11.jpg")
replace q20b_f = "No answer" if strpos(q20b_f, "No answer")

tab q20b_f

describe q20b_f

gen fig_order_F = .
replace fig_order_F = 1 if q20b_f == "Figure 1"
replace fig_order_F = 2 if q20b_f == "Figure 2"
replace fig_order_F= 3 if q20b_f == "Figure 3"
replace fig_order_F= 4 if q20b_f ==  "Figure 4"
replace fig_order_F= 5 if q20b_f == "Figure 5"
replace fig_order_F= 6 if q20b_f == "Figure 6"
replace fig_order_F= 7 if q20b_f == "Figure 7"
replace fig_order_F= 8 if q20b_f == "Figure 8"
replace fig_order_F= 9 if q20b_f == "Figure 9"
replace fig_order_F= 10 if q20b_f == "Figure 10"
replace fig_order_F= 11 if q20b_f == "Figure 11"
replace fig_order_F= 99 if q20b_f == "No answer"
//string variable

tab q20b_m

replace q20b_m = "Figure 1" if strpos(q20b_m, "M_1.jpg")
replace q20b_m = "Figure 2" if strpos(q20b_m, "M_2.jpg")
replace q20b_m = "Figure 3" if strpos(q20b_m, "M_3.jpg")
replace q20b_m = "Figure 4" if strpos(q20b_m, "M_4.jpg")
replace q20b_m = "Figure 5" if strpos(q20b_m, "M_5.jpg")
replace q20b_m = "Figure 6" if strpos(q20b_m, "M_6.jpg")
replace q20b_m = "Figure 7" if strpos(q20b_m, "M_7.jpg")
replace q20b_m = "Figure 8" if strpos(q20b_m, "M_8.jpg")
replace q20b_m = "Figure 9" if strpos(q20b_m, "M_9.jpg")
replace q20b_m = "Figure 10" if strpos(q20b_m, "M_10.jpg")
replace q20b_m = "Figure 11" if strpos(q20b_m, "M_11.jpg")
replace q20b_m = "No answer" if strpos(q20b_m, "No answer")

tab q20b_m


describe q20b_m

gen fig_order_M = .
replace fig_order_M = 1 if q20b_m == "Figure 1"
replace fig_order_M = 2 if q20b_m == "Figure 2"
replace fig_order_M= 3 if q20b_m == "Figure 3"
replace fig_order_M= 4 if q20b_m ==  "Figure 4"
replace fig_order_M= 5 if q20b_m == "Figure 5"
replace fig_order_M= 6 if q20b_m == "Figure 6"
replace fig_order_M= 7 if q20b_m == "Figure 7"
replace fig_order_M= 8 if q20b_m == "Figure 8"
replace fig_order_M= 9 if q20b_m == "Figure 9"
replace fig_order_M= 10 if q20b_m == "Figure 10"
replace fig_order_M= 11 if q20b_m == "Figure 11"
replace fig_order_M= 99 if q20b_m == "No answer"

tab fig_order_M
//string variable


//CONCEPTS AND FEMALE FIGURES
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

//HEALTH
tab fig_order_F health_num, row
graph bar (mean) health_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health"))

//APPEARANCE
graph bar (mean) appearance_num, over(fig_order_F, label(angle(45))) legend(label(1 "Appearance")) 

//AVERAGENESS
graph bar (mean) averageness_num, over(fig_order_F, label(angle(45))) legend(label(1 "Averageness")) 

//BODY AS A PROJECT
graph bar (mean) body_as_a_project_num, over(fig_order_F, label(angle(45))) legend(label(1 "Body as a Project")) 

//RESISTANCE TO CULTURAL PRESSURES
graph bar (mean) resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Resistance to cultural pressures")) 

//ALTOGETHER
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

save "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace

//variation by gender
keep if gender_num==0
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 
//
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if gender_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//concepts by gender
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
keep if gender_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
keep if gender_num==0
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

//concepts by gender in a unique graph

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & gender_num == 0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_m
rename appearance_num appearance_m
rename averageness_num averageness_m
rename body_as_a_project_num body_as_a_project_m
rename resistance_to_cultural_num resistance_to_cultural_m

save men_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & gender_num == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_w
rename appearance_num appearance_w
rename averageness_num averageness_w
rename body_as_a_project_num body_as_a_project_w
rename resistance_to_cultural_num resistance_to_cultural_w

save women_means.dta, replace

use women_means.dta, clear
merge 1:1 fig_order_F using men_means.dta
drop _merge

gen diff_health = health_w - health_m
gen diff_appearance = appearance_w - appearance_m
gen diff_averageness = averageness_w - averageness_m
gen diff_body_project = body_as_a_project_w - body_as_a_project_m
gen diff_resistance = resistance_to_cultural_w - resistance_to_cultural_m

reshape long diff_, i(fig_order_F) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_order_F, title("Female Figures")) yline(0, lpattern(dash)) title("Difference (Women - Men)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Women - Men) — Female Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//do men and women choose similar figures?
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if inlist(fig_order_F, 3, 4, 5, 6)
graph bar (percent), over(gender_num, relabel(1 "0" 2 "1")) over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//variation by ethnicity
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"

keep if ethnicity_group==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 
//
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"

keep if ethnicity_group==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 
//
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
save "/Users/francescapettirosso/Desktop/data/data18042025.dta", replace

//concepts by ethnicity
//white
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
//african american
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

//in a unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & eth_cat=="White"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_wh
rename appearance_num appearance_wh
rename averageness_num averageness_wh
rename body_as_a_project_num body_as_a_project_wh
rename resistance_to_cultural_num resistance_to_cultural_wh

save white_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)

keep if fig_filter == 1 & eth_cat=="Black or African American"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_bl
rename appearance_num appearance_bl
rename averageness_num averageness_bl
rename body_as_a_project_num body_as_a_project_bl
rename resistance_to_cultural_num resistance_to_cultural_bl

save black_means.dta, replace

use black_means.dta, clear
merge 1:1 fig_order_F using white_means.dta
drop _merge

gen diff_health = health_wh - health_bl
gen diff_appearance = appearance_wh - appearance_bl
gen diff_averageness = averageness_wh - averageness_bl
gen diff_body_project = body_as_a_project_wh - body_as_a_project_bl
gen diff_resistance = resistance_to_cultural_wh - resistance_to_cultural_bl

gen id = _n
reshape long diff_, i(id) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_order_F, title("Female Figures")) yline(0, lpattern(dash)) title("(White - African American)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(White - African American) — Female Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//unique graph - ethnicity - combination of figures
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)
keep if fig_combo=="5/5" | fig_combo=="4/3" | fig_combo=="4/5" | fig_combo=="5/4" | fig_combo=="4/4" | fig_combo=="5/6" | fig_combo=="5/3" | fig_combo=="6/6" | fig_combo=="6/5" | fig_combo=="3/3"
keep if eth_cat == "White"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)

rename health_num health_wh
rename appearance_num appearance_wh
rename averageness_num averageness_wh
rename body_as_a_project_num body_as_a_project_wh
rename resistance_to_cultural_num resistance_to_cultural_wh

save white_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)
keep if fig_combo=="5/5" | fig_combo=="4/3" | fig_combo=="4/5" | fig_combo=="5/4" | fig_combo=="4/4" | fig_combo=="5/6" | fig_combo=="5/3" | fig_combo=="6/6" | fig_combo=="6/5" | fig_combo=="3/3"

gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

keep if eth_cat == "Black or African American"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)

rename health_num health_bl
rename appearance_num appearance_bl
rename averageness_num averageness_bl
rename body_as_a_project_num body_as_a_project_bl
rename resistance_to_cultural_num resistance_to_cultural_bl

save black_means.dta, replace

use black_means.dta, clear
merge 1:1 fig_combo using white_means.dta
drop _merge

codebook health_wh health_bl
codebook appearance_wh appearance_bl
codebook averageness_wh averageness_bl
codebook body_as_a_project_wh body_as_a_project_bl
codebook resistance_to_cultural_wh resistance_to_cultural_bl

gen diff_health       = health_wh - health_bl
gen diff_appearance   = appearance_wh - appearance_bl
gen diff_averageness  = averageness_wh - averageness_bl
gen diff_body_project = body_as_a_project_wh - body_as_a_project_bl
gen diff_resistance   = resistance_to_cultural_wh - resistance_to_cultural_bl

reshape long diff_, i(fig_combo) j(concept_id) string
rename diff_ diff_value

gen concept_label = ""
replace concept_label = "Heal." if concept_id == "health"
replace concept_label = "Appear." if concept_id == "appearance"
replace concept_label = "Averag." if concept_id == "averageness"
replace concept_label = "Bod." if concept_id == "body_project"
replace concept_label = "Res." if concept_id == "resistance"

encode concept_label, gen(concept)

twoway bar diff_value concept, by(fig_combo, title("Combination of figures")) yline(0, lpattern(dash)) title("(White - African American)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)
//unique graph - ethnicity - fig combo - without differentiating by figure

collapse (mean) diff_value, by(concept_label)

encode concept_label, gen(concept)

twoway bar diff_value concept, title("Average Difference: White - African American") yline(0, lpattern(dash)) ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

egen fig_combo_id = group(fig_combo)
gen is_white = (eth_cat == "White")
reg appearance_num i.fig_combo_id##i.is_white


//do people with different ethnicities choose different female figures?
//whites
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")
//african americans
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts by education
//low
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Low"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
//middle
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Middle"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
//high
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="High"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

//one unique graph
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", clear
drop fig_filter
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"

label values concept_id concept_lbl
encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "Low" 2 "Mid" 3 "High"
label values edu_cat edulbl

tab edu_cat
label list edulbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education Level") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Low") label(2 "Mid") label(3 "High"))

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
drop fig_filter
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "L" 2 "M" 3 "H"
label values edu_cat edulbl

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "L") label(2 "M") label(3 "H")) by(fig_order_M, title("Differences by Figure") note(""))

//one unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
drop fig_filter
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "L" 2 "M" 3 "H"
label values edu_cat edulbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education Level") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Low") label(2 "Mid") label(3 "High"))

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "L" 2 "M" 3 "H"
label values edu_cat edulbl

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "L") label(2 "M") label(3 "H")) by(fig_order_F, title("Differences by Figure") note(""))

//concepts by gender in a unique graph

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & gender_num == 0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_m
rename appearance_num appearance_m
rename averageness_num averageness_m
rename body_as_a_project_num body_as_a_project_m
rename resistance_to_cultural_num resistance_to_cultural_m

save men_means.dta, replace

//unique graph - education - combinations of figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M) 
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"


rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "L" 2 "M" 3 "H"
label values edu_cat edulbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education Level") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Low") label(2 "Mid") label(3 "High"))

//unique graph - education - by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M) 
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "L" 2 "M" 3 "H"
label values edu_cat edulbl

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(edu_cat, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Education") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "L") label(2 "M") label(3 "H")) by(fig_combo, title("Differences by Figure") note(""))

//do people with different levels of education choose different female figures?
//low
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Low"
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//middle
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Middle"
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//high
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="High"
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts, figures, education
//Low
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Low"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//Middle
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="Middle"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures"))

//High
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
keep if recodeeducation=="High"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures"))

//sexual minority women - do they prefer different figures
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

//heterosexual women
keep if bin_sexual_or=="heterosexual"
keep if gender_num==1
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//sexual minority women
keep if bin_sexual_or=="sexual minority"
keep if gender_num==1
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//in a unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & bin_sexual_or=="sexual minority"
keep if gender_num==1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_sm
rename appearance_num appearance_sm
rename averageness_num averageness_sm
rename body_as_a_project_num body_as_a_project_sm
rename resistance_to_cultural_num resistance_to_cultural_sm

save sm_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1 & bin_sexual_or=="heterosexual"
keep if gender_num==1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_F)

rename health_num health_he
rename appearance_num appearance_he
rename averageness_num averageness_he
rename body_as_a_project_num body_as_a_project_he
rename resistance_to_cultural_num resistance_to_cultural_he

save he_means.dta, replace

use he_means.dta, clear
merge 1:1 fig_order_F using sm_means.dta
drop _merge

gen diff_health = health_he - health_sm
gen diff_appearance = appearance_he - appearance_sm
gen diff_averageness = averageness_he - averageness_sm
gen diff_body_project = body_as_a_project_he - body_as_a_project_sm
gen diff_resistance = resistance_to_cultural_he - resistance_to_cultural_sm

gen id = _n
reshape long diff_, i(id) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_order_F, title("Female Figures")) yline(0, lpattern(dash)) title("(Heterosexual - Sexual Minority)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Heterosexual - Sexual Minority) — Female Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//concepts and sexual orientation
//heterosexual
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if gender_num==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//sexual minority
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//concepts, figures, sexual orientation
//sexual minority
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//heterosexual
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if gender_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//Only keeping at least one concept=1
//heterosexual
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if gender_num==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//sexual minority
use "/Users/francescapettirosso/Desktop/data/data17042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures"))

use "/Users/francescapettirosso/Desktop/data/data10042025.dta", replace

gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"

* Step 1: Get total people per ethnic group
bysort ethnicity_group: gen total_ethnicity = _N

* Step 2: Count resistance == 1 within each group
bysort ethnicity_group (resistance_to_cultural_num): gen resistance_1_count = sum(resistance_to_cultural_num == 1)
bysort ethnicity_group: replace resistance_1_count = resistance_1_count[_N]

* Step 3: Count resistance == 0 within each group
bysort ethnicity_group (resistance_to_cultural_num): gen resistance_0_count = sum(resistance_to_cultural_num == 0)
bysort ethnicity_group: replace resistance_0_count = resistance_0_count[_N]

* Step 4: Calculate percentages within each group
gen resistance_1_percentage = (resistance_1_count / total_ethnicity) * 100
gen resistance_0_percentage = (resistance_0_count / total_ethnicity) * 100

graph bar (percent), over(resistance_to_cultural_num) over(ethnicity_group) 
    blabel(bar, size(small)) 
    title("Resistance to Cultural Pressure")
    bar(1, color(blue)) bar(2, color(green))

//unequal t-test since White is larger sample than African American

gen income_ordered = .
replace income_ordered = 1 if income_us == "Less than $20,000"
replace income_ordered = 2 if income_us == "$20,000 - $39,999"
replace income_ordered = 3 if income_us == "$40,000 - $59,999"
replace income_ordered = 4 if income_us == "$60,000 - $79,999"
replace income_ordered = 5 if income_us == "$80,000 - $119,999"
replace income_ordered = 6 if income_us == "$120,000 - $159,999"
replace income_ordered = 7 if income_us == "$160,000 - $199,999"
replace income_ordered = 8 if income_us == "$200,000 - $399,999"
replace income_ordered = 9 if income_us == "$400,000 - $799,999"
replace income_ordered = 10 if income_us == "$800,000 or more"

label define income_lbl 1 "Less than $20k" 2 "$20k-$39k" 3 "$40k-$59k" 4 "$60k-$79k" 5 "$80k-$119k" 6 "$120k-$159k" 7 "$160k-$199k" 8 "$200k-$399k" 9 "$400k-$799k" 10 "$800k or more"

label values income_ordered income_lbl

tab income_ordered


//FIGURES AND CONCEPTS
tab q20b_f

replace q20b_f = "Figure 1" if strpos(q20b_f, "F_1.jpg")
replace q20b_f = "Figure 2" if strpos(q20b_f, "F_2.jpg")
replace q20b_f = "Figure 3" if strpos(q20b_f, "F_3.jpg")
replace q20b_f = "Figure 4" if strpos(q20b_f, "F_4.jpg")
replace q20b_f = "Figure 5" if strpos(q20b_f, "F_5.jpg")
replace q20b_f = "Figure 6" if strpos(q20b_f, "F_6.jpg")
replace q20b_f = "Figure 7" if strpos(q20b_f, "F_7.jpg")
replace q20b_f = "Figure 8" if strpos(q20b_f, "F_8.jpg")
replace q20b_f = "Figure 9" if strpos(q20b_f, "F_9.jpg")
replace q20b_f = "Figure 10" if strpos(q20b_f, "F_10.jpg")
replace q20b_f = "Figure 11" if strpos(q20b_f, "F_11.jpg")
replace q20b_f = "No answer" if strpos(q20b_f, "No answer")

tab q20b_f

describe q20b_f

gen fig_order_F = .
replace fig_order_F = 1 if q20b_f == "Figure 1"
replace fig_order_F = 2 if q20b_f == "Figure 2"
replace fig_order_F= 3 if q20b_f == "Figure 3"
replace fig_order_F= 4 if q20b_f ==  "Figure 4"
replace fig_order_F= 5 if q20b_f == "Figure 5"
replace fig_order_F= 6 if q20b_f == "Figure 6"
replace fig_order_F= 7 if q20b_f == "Figure 7"
replace fig_order_F= 8 if q20b_f == "Figure 8"
replace fig_order_F= 9 if q20b_f == "Figure 9"
replace fig_order_F= 10 if q20b_f == "Figure 10"
replace fig_order_F= 11 if q20b_f == "Figure 11"
replace fig_order_F= 99 if q20b_f == "No answer"
//string variable

tab q20b_m

replace q20b_m = "Figure 1" if strpos(q20b_m, "M_1.jpg")
replace q20b_m = "Figure 2" if strpos(q20b_m, "M_2.jpg")
replace q20b_m = "Figure 3" if strpos(q20b_m, "M_3.jpg")
replace q20b_m = "Figure 4" if strpos(q20b_m, "M_4.jpg")
replace q20b_m = "Figure 5" if strpos(q20b_m, "M_5.jpg")
replace q20b_m = "Figure 6" if strpos(q20b_m, "M_6.jpg")
replace q20b_m = "Figure 7" if strpos(q20b_m, "M_7.jpg")
replace q20b_m = "Figure 8" if strpos(q20b_m, "M_8.jpg")
replace q20b_m = "Figure 9" if strpos(q20b_m, "M_9.jpg")
replace q20b_m = "Figure 10" if strpos(q20b_m, "M_10.jpg")
replace q20b_m = "Figure 11" if strpos(q20b_m, "M_11.jpg")
replace q20b_m = "No answer" if strpos(q20b_m, "No answer")

tab q20b_m


describe q20b_m

gen fig_order_M = .
replace fig_order_M = 1 if q20b_m == "Figure 1"
replace fig_order_M = 2 if q20b_m == "Figure 2"
replace fig_order_M= 3 if q20b_m == "Figure 3"
replace fig_order_M= 4 if q20b_m ==  "Figure 4"
replace fig_order_M= 5 if q20b_m == "Figure 5"
replace fig_order_M= 6 if q20b_m == "Figure 6"
replace fig_order_M= 7 if q20b_m == "Figure 7"
replace fig_order_M= 8 if q20b_m == "Figure 8"
replace fig_order_M= 9 if q20b_m == "Figure 9"
replace fig_order_M= 10 if q20b_m == "Figure 10"
replace fig_order_M= 11 if q20b_m == "Figure 11"
replace fig_order_M= 99 if q20b_m == "No answer"

tab fig_order_M
save "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace

//HEALTH
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) health_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health"))

//APPEARANCE
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) appearance_num, over(fig_order_M, label(angle(45))) legend(label(1 "Appearance")) 

//AVERAGENESS
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) averageness_num, over(fig_order_M, label(angle(45))) legend(label(1 "Averageness")) 

//BODY AS A PROJECT
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) body_as_a_project_num, over(fig_order_M, label(angle(45))) legend(label(1 "Body as a Project")) 

//RESISTANCE TO CULTURAL PRESSURES
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Resistance to cultural pressures")) 

//ALTOGETHER
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//differences by gender
//men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==0
keep if fig_filter == 1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//women
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==1
keep if fig_filter == 1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//concepts only
//men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==0
keep if fig_filter == 1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

//women
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==1
keep if fig_filter == 1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

//in a unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1 & gender_num==1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_wM
rename appearance_num appearance_wM
rename averageness_num averageness_wM
rename body_as_a_project_num body_as_a_project_wM
rename resistance_to_cultural_num resistance_to_cultural_wM

save wM_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1 & gender_num==0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_mM
rename appearance_num appearance_mM
rename averageness_num averageness_mM
rename body_as_a_project_num body_as_a_project_mM
rename resistance_to_cultural_num resistance_to_cultural_mM

save mM_means.dta, replace

use mM_means.dta, clear
merge 1:1 fig_order_M using wM_means.dta
drop _merge

gen diff_health = health_wM - health_mM
gen diff_appearance = appearance_wM - appearance_mM
gen diff_averageness = averageness_wM - averageness_mM
gen diff_body_project = body_as_a_project_wM - body_as_a_project_mM
gen diff_resistance = resistance_to_cultural_wM - resistance_to_cultural_mM

gen id = _n
reshape long diff_, i(id) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_order_M, title("Male Figures")) yline(0, lpattern(dash)) title("(Women - Men)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Women - Men) — Male Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//figures only
//men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==0
keep if fig_filter == 1
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//women
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if gender_num==1
keep if fig_filter == 1
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//differences by ethnicity
//white
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//african americans
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures"))

//in a unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1 & eth_cat=="White"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_wM
rename appearance_num appearance_wM
rename averageness_num averageness_wM
rename body_as_a_project_num body_as_a_project_wM
rename resistance_to_cultural_num resistance_to_cultural_wM

save wM_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"
keep if fig_filter == 1 & eth_cat=="Black or African American"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_mM
rename appearance_num appearance_mM
rename averageness_num averageness_mM
rename body_as_a_project_num body_as_a_project_mM
rename resistance_to_cultural_num resistance_to_cultural_mM

save mM_means.dta, replace

use mM_means.dta, clear
merge 1:1 fig_order_M using wM_means.dta
drop _merge

gen diff_health = health_wM - health_mM
gen diff_appearance = appearance_wM - appearance_mM
gen diff_averageness = averageness_wM - averageness_mM
gen diff_body_project = body_as_a_project_wM - body_as_a_project_mM
gen diff_resistance = resistance_to_cultural_wM - resistance_to_cultural_mM

gen id = _n
reshape long diff_, i(id) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_order_M, title("Male Figures")) yline(0, lpattern(dash)) title("(White - African American)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(White - African American) — Male Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)


//concept only
//whites
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//african americans
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//figures only
//whites
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//african americans
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//differences by education
//low education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="Low"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//middle education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="Middle"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//high education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="High"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//concepts only
//low education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
keep if fig_filter == 1
keep if recodeeducation=="Low"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//middle education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="Middle"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//high education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="High"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//figures only
//low education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="Low"
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//middle education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="Middle"
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//high education
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if recodeeducation=="High"
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//sexual minority men - do they prefer different figures
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

//heterosexual men
keep if bin_sexual_or=="heterosexual"
keep if gender_num==0
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//sexual minority men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==0
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//concepts and sexual orientation
//heterosexual men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if gender_num==0
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//sexual minority men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==0
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//in a unique graph
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1 & bin_sexual_or=="sexual minority"
keep if gender_num==0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_smm
rename appearance_num appearance_smm
rename averageness_num averageness_smm
rename body_as_a_project_num body_as_a_project_smm
rename resistance_to_cultural_num resistance_to_cultural_smm

save smm_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1 & bin_sexual_or=="heterosexual"
keep if gender_num==0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_order_M)

rename health_num health_hem
rename appearance_num appearance_hem
rename averageness_num averageness_hem
rename body_as_a_project_num body_as_a_project_hem
rename resistance_to_cultural_num resistance_to_cultural_hem

save hem_means.dta, replace

use hem_means.dta, clear
merge 1:1 fig_order_M using smm_means.dta
drop _merge

gen diff_health = health_hem - health_smm
gen diff_appearance = appearance_hem - appearance_smm
gen diff_averageness = averageness_hem - averageness_smm
gen diff_body_project = body_as_a_project_hem - body_as_a_project_smm
gen diff_resistance = resistance_to_cultural_hem - resistance_to_cultural_smm

gen id = _n
reshape long diff_, i(id) j(concept) string

gen concept_id = .

replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"


label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, barwidth(0.8) by(fig_order_M, title("Male Figures")) yline(0, lpattern(dash)) title("(Heterosexual - Sexual Minority)") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resistance", angle(0)) ylabel(-0.05(0.025)0.05) yscale(range(-0.05 0.05) noextend) legend(off)

//concepts without differentiating by figures
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Heterosexual - Sexual Minority) — Male Figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//concepts, figures, sexual orientation
//sexual minority men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="sexual minority"
keep if gender_num==0
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//heterosexual men
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if gender_num==0
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//FEMALE FIGURES
//EFFECTS OF AGE
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", replace
gen age_group3=.
replace age_group3=1 if age<35
replace age_group3=2 if age>=35 & age<50
replace age_group3=3 if age>=50 & age<=65
tab age_group3
save "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace //file with age group divisions

//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//older group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
graph bar (percent), over(fig_order_F, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//concepts only
//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//older group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//altogether - female figures - age groups
//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//old group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_F, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//one unique figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl


graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old"))

//one unique figure - age - combination of figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M)
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl


graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old"))

//by figure
label define concept_short_lbl 1 "Heal." 2 "Appear." 3 "Avg." 4 "Body" 5 "Resist."
label values concept_id concept_short_lbl

graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45) labsize(small))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_combo, rows(3) title("By Figure Combination"))

// male figures - age groups
//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//old group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
graph bar (percent), over(fig_order_M, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)40, format(%9.0g)) ytitle("Percentage")

//concepts only
//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//old group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6) yscale(range(0 0.6))

//overall - male figures - age group
//young group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//middle group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//old group
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
keep if age_group3==3
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_order_M, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//one unique graph
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl


graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old"))

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_order_M, title("Differences by Figure") note("")) 

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(age_group3, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by Age") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_order_F, title("Differences by Figure") note("")) 

//Combinations of figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M)
save "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace //file with fig_combo and age group
tab fig_combo
//choose 10/15 of them
//5/5 381, 17.63%
//4/3 262, 12.12%
//4/5 244, 11.29%
//5/4 174, 8.05%
//4/4 173, 8.01%
//5/6 171, 7.91%
//5/3 131, 6.06%
//6/6 131, 6.06%
//6/5 123, 5.69%
//3/3 75, 3.47%

//combinations of figure 
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

tab fig_combo 

graph bar (percent), over(fig_combo, label(angle(0))) 
    bar(1, color(blue)) 
    ylabel(0(10)100)

//health over combinations of figures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) health_num, over(fig_combo, label(angle(45))) legend(label(1 "Health"))

//appearance over combinations of figures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) appearance_num, over(fig_combo, label(angle(45))) legend(label(1 "Health"))

//averageness over combinations of figures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) averageness_num, over(fig_combo, label(angle(45))) legend(label(1 "Health"))

//body as a project over combinations of figures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) body_as_a_project_num, over(fig_combo, label(angle(45))) legend(label(1 "Health"))

//resistance to cultural pressures over combinations of figures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health"))

//all concepts
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//DIFFERENCES BY GENDER
//men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==0
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==1
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts only
//men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==0
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.5)

//altogether
//men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==0
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if gender_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//differences by ethnicity
//white
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//african american
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen ethnicity_group=.
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts
//white
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6)

//african americans
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0(0.1)0.6)

//altogether
//white
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//african americans
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
replace ethnicity_group=1 if ethnicity=="White"
replace ethnicity_group=2 if ethnicity=="Black or African American"
keep if ethnicity_group==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//figures - by education
//low education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Low"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//middle education 
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Middle"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//high education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="High"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts - by education
//low education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Low"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//middle education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Middle"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//high education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="High"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//altogether
//low education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Low"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//middle education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="Middle"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures")) 

//high education
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if recodeeducation=="High"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label (3 "Averageness") label (4 "Body as a Project") label (5 "Resistance to cultural pressures"))

//age - figures only
//young 
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==1 
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//middle 
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==2
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//old
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==3
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts only - age groups
//young group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==1 
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//middle group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==2 
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//old group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==3 
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//altogether - age
//young group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==1 
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)


//middle group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==2
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)

//old group
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
keep if age_group3==3 
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)

//figures only - sexual orientation
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
//heterosexual 
keep if bin_sexual_or=="heterosexual"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//sexual minority
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if bin_sexual_or=="sexual minority"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//sexual minority women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1
keep if bin_sexual_or=="sexual minority"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//sexual minority men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==0
keep if bin_sexual_or=="sexual minority"
graph bar (percent), over(fig_combo, label(labsize(small))) bar(1, color(blue)) bar(2, color(pink)) ylabel(0(10)30, format(%9.0g)) ytitle("Percentage")

//concepts only
//heterosexual
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//sexual minority women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1
keep if bin_sexual_or=="sexual minority"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//sexual minority men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==0
keep if bin_sexual_or=="sexual minority"
keep if health_num==1 | appearance_num==1 | averageness_num==1 | body_as_a_project_num==1 | resistance_to_cultural_num==1
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, ylabel(0.1(0.1)0.6)

//altogether - heterosexual
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"
keep if bin_sexual_or=="heterosexual"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)

//altogether - sexual minority women
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1
keep if bin_sexual_or=="sexual minority"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)

//altogether - sexual minority men
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==0
keep if bin_sexual_or=="sexual minority"
graph bar (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, over(fig_combo, label(angle(45))) legend(label(1 "Health") label(2 "Appearance") label(3 "Averageness") label(4 "Body as a Project") label(5 "Resistance to cultural pressures")) ylabel(0.1 0.2 0.3 0.4 0.5 0.6 0.7 0.8)

//age and health - anova
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
anova health_num age_group3

//age and appearance - anova
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
anova appearance_num age_group3
pwcompare age_group3, mcompare(tukey)

//education and health - anova
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
encode recodeeducation, gen(recodeeducation_num)
anova health_num recodeeducation_num
pwcompare recodeeducation_num, mcompare(tukey)

//education and appearance - anova and regression
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
label define edu_lbl 1 "Low" 2 "Middle" 3 "High"
anova appearance_num recodeeducation_num
pwcompare recodeeducation_num, mcompare(tukey)
encode recodeeducation, gen(recodeeducation_num)
tabulate recodeeducation recodeeducation_num
recode  recodeeducation_num  (1=3) (2=1) (3=2)
label list
logit appearance_num  recodeeducation_num 

//education and body as a project - anova
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
encode recodeeducation, gen(recodeeducation_num)
anova body_as_a_project_num recodeeducation_num
pwcompare recodeeducation_num, mcompare(tukey)
encode recodeeducation, gen(recodeeducation_num)
tabulate recodeeducation recodeeducation_num
recode  recodeeducation_num  (1=3) (2=1) (3=2)
label list
logit body_as_a_project_num  recodeeducation_num 

//sexual minorities and health
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 


ttest health_num, by (bin_sexual_or)


use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==0

ttest health_num, by (bin_sexual_or)

use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1

ttest health_num, by (bin_sexual_or)

//sexual minorities and appearance
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==0

ttest appearance_num, by (bin_sexual_or)

use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1

ttest appearance_num, by (bin_sexual_or)

//sexual minorities and resistance to cultural pressures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 
keep if gender_num==1

ttest resistance_to_cultural_num, by (bin_sexual_or)

//ethnicity and resistance to cultural pressures
use "/Users/francescapettirosso/Desktop/data/data29042025.dta", replace
ttest resistance_to_cultural_num, by (ethnicity_group)

//bmi and health
sort bmi
list bmi in 1
list bmi in -1
destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low bmi" if bmi_num<=22
replace bmi_group="middle bmi" if bmi_num>22 & bmi_num<27
replace bmi_group="high bmi" if bmi_num>=27
tab bmi_group

encode bmi_group, gen(bmi_group_num)
tab bmi_group_num
label list bmi_group_num

gen bmi_group_ordered = .
replace bmi_group_ordered = 1 if bmi_group == "low bmi"
replace bmi_group_ordered = 2 if bmi_group == "middle bmi"
replace bmi_group_ordered = 3 if bmi_group == "high bmi"
drop bmi_group

anova health_num bmi_group_ordered
pwcompare bmi_group_ordered, mcompare(tukey)

//q18r2 will be outcome of regression analysis
tab q18r2
describe q18r2

gen q18r2_ord = .
replace q18r2_ord = 1 if q18r2 == "Very Dissatisfied"
replace q18r2_ord = 2 if q18r2 == "Mostly Dissatisfied"
replace q18r2_ord = 3 if q18r2 == "Neither Satisfied nor Dissatisfied"
replace q18r2_ord = 4 if q18r2 == "Mostly Satisfied"
replace q18r2_ord = 5 if q18r2 == "Very Satisfied"

save "/Users/francescapettirosso/Desktop/data/data05052025.dta", replace

//regression analysis
use "/Users/francescapettirosso/Desktop/data/data05052025.dta", replace
gen education_ord=.
replace education_ord=1 if recodeeducation=="Low"
replace education_ord=2 if recodeeducation=="Middle"
replace education_ord=3 if recodeeducation=="High"

gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual" 

gen bin_sexual_or_num=.
replace bin_sexual_or_num=0 if bin_sexual_or=="heterosexual"
replace bin_sexual_or_num=1 if bin_sexual_or=="sexual minority"

gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"
tab eth_cat

gen sex_or=""
browse bin_sexual_or sexual_orientation sexual_orientationr4oe
replace sex_or="heterosexual" if bin_sexual_or=="heterosexual"
replace sex_or="sexual minority" if bin_sexual_or=="sexual minority"


//check for N
tab sex_or, missing //553 missing -> we are gonna lose 489 responses, 15% of data if we include this?
tab age_group3, missing //no missing, fine
tab education_ord, missing //no missing, fine
tab eth_cat, missing //no missing, fine
tab gender_num, missing //8 missing, is fine
tab bmi_group_ordered, missing //no missing, is fine

gen eth_cat_num=.
replace eth_cat_num=0 if eth_cat=="Other"
replace eth_cat_num=1 if eth_cat=="White"
replace eth_cat_num=2 if eth_cat=="Black or African American"

gen sex_or_num=.
replace sex_or_num=0 if sex_or=="heterosexual"
replace sex_or_num=1 if sex_or=="sexual minority"

//gender_num is binary, age_group3 is categorical, takes values 1,2,3, education_ord is ordinal, eth_cat is categorical, bmi_group_ordered is categorical (takes values 1,2,3), 

//checking assumptions - multicollinearity - TO RUN and CHECK
correlate gender_num age_group3 education_ord eth_cat_num sex_or_num bmi_group_ordered //find low correlations - OK
correlate appearance_num age_group3 education_ord eth_cat sex_or_num bmi_group_ordered //find low correlations - OK
correlate averageness_num age_group3 education_ord eth_cat sex_or_num bmi_group_ordered //find low correlations - OK
correlate body_as_a_project_num age_group3 education_ord eth_cat sex_or_num bmi_group_ordered //find low correlations - OK
correlate resistance_to_cultural_num age_group3 education_ord eth_cat sex_or_num bmi_group_ordered //find low correlations - OK

//checking assumptions - sufficient cell counts - no quasi-separation
tab health_num eth_cat, missing //OK
tab health_num gender_num, missing //OK
tab health_num age_group3, missing //OK
tab health_num education_ord, missing //OK
tab health_num sex_or, missing // OK
tab health_num bmi_group_ordered, missing //OK

tab appearance_num eth_cat, missing //OK
tab appearance_num gender_num, missing //OK
tab appearance_num age_group3, missing //OK
tab appearance_num education_ord, missing //OK
tab appearance_num sex_or, missing //OK
tab appearance_num bmi_group_ordered, missing //OK

tab averageness_num eth_cat, missing //OK
tab averageness_num gender_num, missing //OK
tab averageness_num age_group3, missing //OK
tab averageness_num education_ord, missing //OK
tab averageness_num sex_or, missing //OK
tab averageness_num bmi_group_ordered, missing //OK

tab body_as_a_project_num eth_cat, missing //OK
tab body_as_a_project_num gender_num, missing //OK
tab body_as_a_project_num age_group3, missing //OK
tab body_as_a_project_num education_ord, missing //OK
tab body_as_a_project_num sex_or, missing //OK
tab body_as_a_project_num bmi_group_ordered, missing //OK

tab resistance_to_cultural_num eth_cat, missing //OK
tab resistance_to_cultural_num gender_num, missing //OK
tab resistance_to_cultural_num age_group3, missing //OK
tab resistance_to_cultural_num education_ord, missing //OK
tab resistance_to_cultural_num sex_or, missing //OK
tab resistance_to_cultural_num bmi_group_ordered, missing //OK


//checking multicollinearity for big model
correlate health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num //find low correlations - OK

//checking proportional odds assumption

net install brant, from(http://www.stata.com/users/jhardin/)

ssc install gologit2
gologit2 q18r2_ord health_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, autofit
//ok, not violated

gologit2 q18r2_ord appearance_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, autofit
//ok, not violated

gologit2 q18r2_ord averageness_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, autofit
//ok, not violated

gologit2 q18r2_ord body_as_a_project_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, autofit
//ok, not violated

gologit2 q18r2_ord resistance_to_cultural_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, autofit
//ok, not violated

//health as mediator
gsem (health_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, logit) (q18r2_ord <- health_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//health as mediator - no sex or
gsem (health_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.bmi_group_ordered, logit) (q18r2_ord <- health_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//health as mediator - with sex or and interaction effects


//appearance as mediator

gsem (appearance_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, logit) (q18r2_ord <- appearance_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//appearance as mediator - no sex or
gsem (appearance_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.bmi_group_ordered, logit) (q18r2_ord <- appearance_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//averageness as mediator 
gsem (averageness_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, logit) (q18r2_ord <- averageness_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//averageness as mediator - no sex or
gsem (averageness_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num  i.bmi_group_ordered, logit) (q18r2_ord <- averageness_num gender_num i.age_group3 i.education_ord i.eth_cat_num  i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//body as a project as mediator

gsem (body_as_a_project_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, logit) (q18r2_ord <- body_as_a_project_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//resistance to cultural pressures as mediator

gsem (resistance_to_cultural_num <- gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, logit) (q18r2_ord <- resistance_to_cultural_num gender_num i.age_group3 i.education_ord i.eth_cat_num i.sex_or_num i.bmi_group_ordered, family(ordinal) link(logit))

estat ic

//one unique graph - BMI - female figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low bmi" if bmi_num<=22
replace bmi_group="middle bmi" if bmi_num>22 & bmi_num<27
replace bmi_group="high bmi" if bmi_num>=27

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl


graph bar (mean) concept, over(bmi_group, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old"))

//one unique graph - BMI - male figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "low" 2 "mid" 3 "high"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "low") label(2 "middle") label(3 "high"))

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "L" 2 "M" 3 "H"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_order_M, title("Differences by Figure") note("")) 

//one unique graph - BMI - female figures
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "low" 2 "mid" 3 "high"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "low") label(2 "middle") label(3 "high"))

//one unique graph by figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "L" 2 "M" 3 "H"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_order_F, title("Differences by Figure") note(""))

//FOR COMBINATION OF FIGURES
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M) 
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "low" 2 "mid" 3 "high"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "low") label(2 "middle") label(3 "high"))

//per figure
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace
gen fig_combo=string(fig_order_F)+"/"+string(fig_order_M) 
keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low" if bmi_num<=22
replace bmi_group="middle" if bmi_num>22 & bmi_num<27
replace bmi_group="high" if bmi_num>=27

gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_group == "low"
replace bmi_group_num = 2 if bmi_group == "middle"
replace bmi_group_num = 3 if bmi_group == "high"

label define bmi_grp_lbl 1 "L" 2 "M" 3 "H"
label values bmi_group_num bmi_grp_lbl

tab bmi_group_num bmi_group

rename health_num concept1
rename appearance_num concept2
rename averageness_num concept3
rename body_as_a_project_num concept4
rename resistance_to_cultural_num concept5

gen id = _n

reshape long concept, i(id) j(concept_id)
label define concept_lbl 1 "Health" 2 "Appear." 3 "Averag." 4 "Bod." 5 "Resist."
label values concept_id concept_lbl

label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_order_M fig_lbl

graph bar (mean) concept, over(bmi_group_num, label(angle(0))) over(concept_id, label(angle(45))) ytitle("Mean Value") title("Differences by BMI") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) legend(label(1 "Young") label(2 "Mid") label(3 "Old")) by(fig_combo, title("Differences by Figure") note(""))

//in a unique graph - sexual orientation - by figure
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"
replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)

keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

keep if bin_sexual_or == "sexual minority"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)
rename health_num health_smm
rename appearance_num appearance_smm
rename averageness_num averageness_smm
rename body_as_a_project_num body_as_a_project_smm
rename resistance_to_cultural_num resistance_to_cultural_smm
save smm_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"
replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)

keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

keep if bin_sexual_or == "heterosexual"

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)
rename health_num health_hem
rename appearance_num appearance_hem
rename averageness_num averageness_hem
rename body_as_a_project_num body_as_a_project_hem
rename resistance_to_cultural_num resistance_to_cultural_hem
save hem_means.dta, replace

use hem_means.dta, clear
merge 1:1 fig_combo using smm_means.dta
drop _merge

gen diff_health = health_hem - health_smm
gen diff_appearance = appearance_hem - appearance_smm
gen diff_averageness = averageness_hem - averageness_smm
gen diff_body_project = body_as_a_project_hem - body_as_a_project_smm
gen diff_resistance = resistance_to_cultural_hem - resistance_to_cultural_smm

gen id = _n

reshape long diff_, i(id fig_combo) j(concept) string

gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_combo, title("(Heterosexual - Sexual Minority) - Combination of figures")) yline(0, lpattern(dash)) title("") ytitle("Difference in Share") xlabel(1 "Heal." 2 "App.." 3 "Aver." 4 "Bod." 5 "Res.", angle(0)) legend(off)

//concepts without differentiating by figures - unique graph - sexual orientation
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Heterosexual - Sexual Minority) — Combination of figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//in a unique graph - gender - by figure
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)

keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

keep if gender_num==0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)
rename health_num health_smm
rename appearance_num appearance_smm
rename averageness_num averageness_smm
rename body_as_a_project_num body_as_a_project_smm
rename resistance_to_cultural_num resistance_to_cultural_smm
save smm_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)

keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

keep if gender_num==1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by(fig_combo)
rename health_num health_hem
rename appearance_num appearance_hem
rename averageness_num averageness_hem
rename body_as_a_project_num body_as_a_project_hem
rename resistance_to_cultural_num resistance_to_cultural_hem
save hem_means.dta, replace

use hem_means.dta, clear
merge 1:1 fig_combo using smm_means.dta
drop _merge

gen diff_health = health_hem - health_smm
gen diff_appearance = appearance_hem - appearance_smm
gen diff_averageness = averageness_hem - averageness_smm
gen diff_body_project = body_as_a_project_hem - body_as_a_project_smm
gen diff_resistance = resistance_to_cultural_hem - resistance_to_cultural_smm

gen id = _n

reshape long diff_, i(id fig_combo) j(concept) string

gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

twoway bar diff_ concept_id, by(fig_combo, title("(Women - Men) - Combination of figures")) yline(0, lpattern(dash)) title("") ytitle("Difference in Share") xlabel(1 "Heal." 2 "App.." 3 "Aver." 4 "Bod." 5 "Res.", angle(0)) legend(off)

//concepts without differentiating by figures - unique graph - gender
collapse (mean) diff_, by(concept_id)
twoway bar diff_ concept_id, yline(0, lpattern(dash)) title("(Women - Men) — Combination of figures") ytitle("Difference in Share") xlabel(1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance", angle(0)) legend(off)

//regression
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen fig_combo = string(fig_order_F) + "/" + string(fig_order_M)

keep if fig_combo == "5/5" | fig_combo == "4/3" | fig_combo == "4/5" | fig_combo == "5/4" | fig_combo == "4/4" | fig_combo == "5/6" | fig_combo == "5/3" | fig_combo == "6/6" | fig_combo == "6/5" | fig_combo == "3/3"

drop appearance_num
gen appearance_num = real(appearance_llm)
reg appearance_num eth_cat

count if !missing(appearance_num, eth_cat)

//??no observations

//regressions
use "/Users/francescapettirosso/Desktop/data/data28042025.dta", replace

describe q20b_f
describe q20b_m
tab q20b_f
tab q20b_m
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

gen fig_filter2 = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter2 == 1

gen bin_sexual_or=""
replace bin_sexual_or="heterosexual" if sexual_orientation=="Heterosexual" | sexual_orientationr4oe=="Straight" | sexual_orientationr4oe=="Stright" | sexual_orientationr4oe=="straight" | sexual_orientationr4oe=="Straight man" | sexual_orientationr4oe=="Straight only women"
replace bin_sexual_or="sexual minority" if sexual_orientation=="Bisexual" | sexual_orientation=="Gay or Lesbian " | sexual_orientation=="Gay or Lesbian‚ÄØ" | sexual_orientationr4oe=="Pansexual" | sexual_orientationr4oe=="Asexual"

destring bmi, gen(bmi_num)
gen bmi_group=" "
replace bmi_group="low bmi" if bmi_num<=22
replace bmi_group="middle bmi" if bmi_num>22 & bmi_num<27
replace bmi_group="high bmi" if bmi_num>=27

gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

gen q20b_f_2 = .
replace q20b_f_2 = 3 if q20b_f == "Figure 3"
replace q20b_f_2 = 4 if q20b_f == "Figure 4"
replace q20b_f_2 = 5 if q20b_f == "Figure 5"
replace q20b_f_2 = 6 if q20b_f == "Figure 6"

gen q20b_m_2 = .
replace q20b_m_2 = 3 if q20b_m == "Figure 3"
replace q20b_m_2 = 4 if q20b_m == "Figure 4"
replace q20b_m_2 = 5 if q20b_m == "Figure 5"
replace q20b_m_2 = 6 if q20b_m == "Figure 6"


gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

drop gender_num
gen gender_num=.
replace gender_num=0 if gender=="Male"
replace gender_num=1 if gender=="Female"

gen eth_cat_num=.
replace eth_cat_num=1 if eth_cat=="White"
replace eth_cat_num=2 if eth_cat=="Black or African American"
replace eth_cat_num=3 if eth_cat=="Other"

gen bin_sexual_or_num=. 
replace bin_sexual_or_num=0 if bin_sexual_or=="heterosexual"
replace bin_sexual_or_num=1 if bin_sexual_or=="sexual minority"

encode bmi, gen(bmi_n)

encode eth_cat, gen(eth_cat_num2)
label list

save "/Users/francescapettirosso/Desktop/data/data22052025.dta", replace

//edu ok
//age group ok
//gender_num ok
//ethnicity_group ok
//bin_sexual_or ok
//bmi_group

//Model 1 - female figures
browse q20b_f_2 gender_num age edu_num eth_cat bin_sexual_or_num bmi_n
ssc install gologit2

gologit2 q20b_f_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n, autofit

//check for multicollinearity
regress q20b_f_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n
vif
//OK

//check for outliers and influential points
regress q20b_f_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n
predict cooksd, cooksd    
predict leverage, leverage
browse cooksd leverage
summarize cooksd
scatter cooksd leverage
//OK

//[check for independence of observations]
ologit q20b_f_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n, vce(robust)
//ok

//Model 2 - male figures

gologit2 q20b_m_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n, autofit

//check for multicollinearity
regress q20b_m_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n
vif
//OK

//check for outliers and influential points
regress q20b_m_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n
predict cooksd, cooksd    
predict leverage, leverage
browse cooksd leverage
summarize cooksd
scatter cooksd leverage
//OK

//[check for independence of observations]
ologit q20b_m_2 gender_num age edu_num ib2.eth_cat_num bin_sexual_or_num bmi_n, vce(robust)
//ok

//Model 3 - female figures
browse q20b_f_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

gologit2 q20b_f_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

//check for multicollinearity
regress q20b_f_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
vif
//OK

//check for outliers and influential points
regress q20b_f_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
predict cooksd, cooksd    
predict leverage, leverage
browse cooksd leverage
summarize cooksd
scatter cooksd leverage
//OK

//[check for independence of observations]
ologit q20b_f_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
//ok

//Model 4 - male figures

browse q20b_m_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

gologit2 q20b_m_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

//check for multicollinearity
regress q20b_m_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
vif
//OK

//check for outliers and influential points
regress q20b_m_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
predict cooksd, cooksd    
predict leverage, leverage
browse cooksd leverage
summarize cooksd
scatter cooksd leverage
//OK

//[check for independence of observations]
ologit q20b_m_2 appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
//ok


//ONE UNIQUE GRAPH - ALL FIGURES
//differences by gender
* Get male means
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 0

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

gen id = 1  
rename health_num health_m
rename appearance_num appearance_m
rename averageness_num averageness_m
rename body_as_a_project_num body_as_a_project_m
rename resistance_to_cultural_num resistance_to_cultural_m

save men_means.dta, replace

* Get female means
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num

gen id = 1  
rename health_num health_w
rename appearance_num appearance_w
rename averageness_num averageness_w
rename body_as_a_project_num body_as_a_project_w
rename resistance_to_cultural_num resistance_to_cultural_w

save women_means.dta, replace

use "women_means.dta", clear
merge 1:1 id using men_means.dta
drop _merge

* Create difference variables
gen diff_health_g = health_w - health_m
gen diff_appearance_g = appearance_w - appearance_m
gen diff_averageness_g = averageness_w - averageness_m
gen diff_body_project_g = body_as_a_project_w - body_as_a_project_m
gen diff_resistance_g = resistance_to_cultural_w - resistance_to_cultural_m

* Reshape to long format
reshape long diff_, i(id) j(concept) string

* Clean the concept names
replace concept = subinstr(concept, "_g", "", .)

* Generate and label concept_id
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_gender_long1.dta, replace

//differences by ethnicity
* Generate ethnicity categories
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

* White group
keep if eth_cat == "White"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename health_num health_wh
rename appearance_num appearance_wh
rename averageness_num averageness_wh
rename body_as_a_project_num body_as_a_project_wh
rename resistance_to_cultural_num resistance_to_cultural_wh
save white_means.dta, replace

* Black group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

keep if eth_cat == "Black or African American"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename health_num health_bl
rename appearance_num appearance_bl
rename averageness_num averageness_bl
rename body_as_a_project_num body_as_a_project_bl
rename resistance_to_cultural_num resistance_to_cultural_bl
save black_means.dta, replace

* Merge and compute ethnic differences
use black_means.dta, clear
merge 1:1 id using white_means.dta
drop _merge

gen diff_health_e = health_wh - health_bl
gen diff_appearance_e = appearance_wh - appearance_bl
gen diff_averageness_e = averageness_wh - averageness_bl
gen diff_body_project_e = body_as_a_project_wh - body_as_a_project_bl
gen diff_resistance_e = resistance_to_cultural_wh - resistance_to_cultural_bl

* Reshape to long
gen id = _n
reshape long diff_, i(id) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_e", "", .)

* Labeling
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_ethnicity_long1.dta, replace

//differences by sexual orientation
* STEP 1: Heterosexual group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "heterosexual"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename health_num health_he
rename appearance_num appearance_he
rename averageness_num averageness_he
rename body_as_a_project_num body_as_a_project_he
rename resistance_to_cultural_num resistance_to_cultural_he
save heterosexual_means.dta, replace

* STEP 2: Sexual minority group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "sexual minority"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename health_num health_sexm
rename appearance_num appearance_sexm
rename averageness_num averageness_sexm
rename body_as_a_project_num body_as_a_project_sexm
rename resistance_to_cultural_num resistance_to_cultural_sexm
save sexualmin_means.dta, replace

* STEP 3: Merge and calculate differences
use sexualmin_means.dta, clear
merge 1:1 id using heterosexual_means.dta
drop _merge

gen diff_health_so = health_he - health_sexm
gen diff_appearance_so = appearance_he - appearance_sexm
gen diff_averageness_so = averageness_he - averageness_sexm
gen diff_body_project_so = body_as_a_project_he - body_as_a_project_sexm
gen diff_resistance_so = resistance_to_cultural_he - resistance_to_cultural_sexm

* STEP 4: Reshape for plotting
gen id = _n
reshape long diff_, i(id) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_so", "", .)

gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_sexual_orientation1.dta, replace

// Step 1: Generate means for young group (age < 35)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_y appearance_y averageness_y body_as_a_project_y resistance_to_cultural_y)
save young_means.dta, replace

// Step 2: Generate means for middle-aged group (35 ≤ age < 50)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 2
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_m appearance_m averageness_m body_as_a_project_m resistance_to_cultural_m)
save middle_means.dta, replace

// Step 3: Generate means for older group (50 ≤ age ≤ 65)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_o appearance_o averageness_o body_as_a_project_o resistance_to_cultural_o)
save old_means.dta, replace

// Step 4: Merge datasets
use middle_means.dta, clear
merge 1:1 id using young_means.dta
drop _merge

// Step 5: Calculate differences
gen diff_health_my = health_m - health_y
gen diff_appearance_my = appearance_m - appearance_y
gen diff_averageness_my = averageness_m - averageness_y
gen diff_body_as_a_project_my = body_as_a_project_m - body_as_a_project_y
gen diff_resistance_to_cultural_my = resistance_to_cultural_m - resistance_to_cultural_y

reshape long diff_, i(id) j(concept) string
replace concept = subinstr(concept, "_my", " (mid-young)", .)

sort concept
list concept diff_, clean

encode concept, gen(concept_id)
label define concept_lbl 1 "Appearance (mid-young)" 2 "Averageness (mid-young)" 3 "Body as a Project (mid-young)" 4 "Health (mid-young)" 5 "Resistance to Cultural (mid-young)"
label values concept_id concept_lbl

save diff_age_my_long1.dta, replace

clear
use young_means.dta
merge 1:1 id using old_means.dta
drop _merge
gen diff_health_oy = health_o - health_y
gen diff_appearance_oy = appearance_o - appearance_y
gen diff_averageness_oy = averageness_o - averageness_y
gen diff_body_as_a_project_oy = body_as_a_project_o - body_as_a_project_y
gen diff_resistance_to_cultural_oy = resistance_to_cultural_o - resistance_to_cultural_y

reshape long diff_, i(id) j(concept) string
replace concept = subinstr(concept, "_oy", " (old-young)", .)

sort concept
list concept diff_, clean

encode concept, gen(concept_id)
label define concept_lbl 1 "Appearance (mid-young)" 2 "Averageness (mid-young)" 3 "Body as a Project (mid-young)" 4 "Health (mid-young)" 5 "Resistance to Cultural (mid-young)"
label values concept_id concept_lbl

save diff_age_oy_long1.dta, replace

//differences between low and high educated people
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_low appearance_low averageness_low body_as_a_project_low resistance_to_cultural_low)
save low_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 2
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_mid appearance_mid averageness_mid body_as_a_project_mid resistance_to_cultural_mid)
save mid_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_high appearance_high averageness_high body_as_a_project_high resistance_to_cultural_high)
save high_means.dta, replace

//differences between middle and high educated people
// Merge mid and low means, create differences
use mid_means.dta, clear
merge 1:1 id using low_means.dta
drop _merge

gen diff_health_ml = health_mid - health_low
gen diff_appearance_ml = appearance_mid - appearance_low
gen diff_averageness_ml = averageness_mid - averageness_low
gen diff_body_as_a_project_ml = body_as_project_mid - body_as_project_low
gen diff_resistance_to_cultural_ml = resistance_to_cultural_mid - resistance_to_cultural_low

reshape long diff_, i(id) j(concept) string
// Remove suffix _ml from concept variable
replace concept = subinstr(concept, "_ml", "", .)
encode concept, gen(concept_id)
label define concept_lbl 1 "Appearance (mid-young)" 2 "Averageness (mid-young)" 3 "Body as a Project (mid-young)" 4 "Health (mid-young)" 5 "Resistance to Cultural (mid-young)"
label values concept_id concept_lbl
save diff_edu_ml_long1.dta, replace

// Merge low and high means, create differences
use low_means.dta, clear
merge 1:1 id using high_means.dta
drop _merge

gen diff_health_lh = health_high - health_low
gen diff_appearance_lh = appearance_high - appearance_low
gen diff_averageness_lh = averageness_high - averageness_low
gen diff_body_as_project_lh = body_as_a_project_high - body_as_a_project_low
gen diff_resistance_to_cultural_lh = resistance_to_cultural_high - resistance_to_cultural_low

reshape long diff_, i(id) j(concept) string

// Remove suffix _lh from concept variable
replace concept = subinstr(concept, "_lh", "", .)

encode concept, gen(concept_id)
label define concept_lbl 1 "Appearance (mid-young)" 2 "Averageness (mid-young)" 3 "Body as a Project (mid-young)" 4 "Health (mid-young)" 5 "Resistance to Cultural (mid-young)"
label values concept_id concept_lbl

save diff_edu_lh_long1.dta, replace

//GRAPH
* Gender
use diff_gender_long1.dta, clear
gen group = "Gender"
save diff_gender_long1.dta, replace

* Ethnicity
use diff_ethnicity_long1.dta, clear
gen group = "Ethnicity"
save diff_ethnicity_long1.dta, replace

* Sexual orientation
use diff_sexual_orientation1.dta, clear
gen group = "Sexual Orientation"
save diff_sexual_orientation1.dta, replace

* Age (Old - Young)
use diff_age_oy_long1.dta, clear
gen group = "Age Old - Young"
save diff_age_oy_long1.dta, replace

* Age (Middle - Young)
use diff_age_my_long1.dta, clear
gen group = "Age Middle - Young"
save diff_age_my_long1.dta, replace

* Education (Middle - Low)
use diff_edu_ml_long1.dta, clear
gen group = "Edu Middle - Low"
save diff_edu_ml_long1.dta, replace

* Education (High - Low)
use diff_edu_lh_long1.dta, clear
gen group = "Edu High - Low"
save diff_edu_lh_long1.dta, replace

use diff_gender_long1.dta, clear
append using diff_ethnicity_long1.dta
append using diff_sexual_orientation1.dta
append using diff_age_oy_long1.dta
append using diff_age_my_long1.dta
append using diff_edu_ml_long1.dta
append using diff_edu_lh_long1.dta

save all_differences_long1.dta, replace

rename diff_ difference
label var difference "Group Difference"
label var concept_id "Dimension"

gen group_label = group
label define group_lbl 1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age (M-Y)" 5 "Age (O-Y)" 6 "Education (M-L)" 7 "Education (H-L)"

graph bar (mean) difference, over(concept_id, gap(2) label(angle(45))) over(group_label, gap(10)) blabel(bar, format(%4.2f)) yline(0, lstyle(foreground)) bar(1, color(navy)) bar(2, color(maroon)) bar(3, color(forest_green)) bar(4, color(orange)) bar(5, color(cranberry)) bar(6, color(teal)) bar(7, color(gs12)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age (M-Y)" 5 "Age (O-Y)" 6 "Edu (M-L)" 7 "Edu (H-L)")) title("Group Differences Across Body Concept Dimensions") ytitle("Mean Difference (Higher = More)") graphregion(color(white)) bgcolor(white)

* After combining all data into long format...
* Install coefplot if not already installed
ssc install coefplot, replace

* Create a temporary dataset of estimates
preserve
collapse (mean) difference, by(concept group_label)
gen group_concept = group_label + ": " + concept
gen lower = difference - 0.1
gen upper = difference + 0.1

twoway (rcap lower upper group_concept) (scatter difference group_concept), horizontal ytitle("") xtitle("Difference") title("Differences Across Concepts by Group") mlabel(difference, format(%4.2f)) graphregion(color(white)) legend(off)
restore

///
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

///FEMALE FIGURES - IN THESIS
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 0 
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)

gen id = 1  
rename health_num health_m
rename appearance_num appearance_m
rename averageness_num averageness_m
rename body_as_a_project_num body_as_a_project_m
rename resistance_to_cultural_num resistance_to_cultural_m

save men_means.dta, replace

* Get female means
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 1
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)

gen id = 1  
rename health_num health_w
rename appearance_num appearance_w
rename averageness_num averageness_w
rename body_as_a_project_num body_as_a_project_w
rename resistance_to_cultural_num resistance_to_cultural_w

save women_means.dta, replace

use "women_means.dta", clear
merge 1:1 fig_order_F using men_means.dta
drop _merge

* Create difference variables
gen diff_health_g = health_w - health_m
gen diff_appearance_g = appearance_w - appearance_m
gen diff_averageness_g = averageness_w - averageness_m
gen diff_body_project_g = body_as_a_project_w - body_as_a_project_m
gen diff_resistance_g = resistance_to_cultural_w - resistance_to_cultural_m

* Reshape to long format
reshape long diff_, i(fig_order_F) j(concept) string

* Clean the concept names
replace concept = subinstr(concept, "_g", "", .)

* Generate and label concept_id
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_gender_long.dta, replace

//differences by ethnicity
* Generate ethnicity categories
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

* White group
keep if eth_cat == "White"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename health_num health_wh
rename appearance_num appearance_wh
rename averageness_num averageness_wh
rename body_as_a_project_num body_as_a_project_wh
rename resistance_to_cultural_num resistance_to_cultural_wh
save white_means.dta, replace

* Black group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

keep if eth_cat == "Black or African American"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename health_num health_bl
rename appearance_num appearance_bl
rename averageness_num averageness_bl
rename body_as_a_project_num body_as_a_project_bl
rename resistance_to_cultural_num resistance_to_cultural_bl
save black_means.dta, replace

* Merge and compute ethnic differences
use black_means.dta, clear
merge 1:1 fig_order_F using white_means.dta
drop _merge

gen diff_health_e = health_wh - health_bl
gen diff_appearance_e = appearance_wh - appearance_bl
gen diff_averageness_e = averageness_wh - averageness_bl
gen diff_body_project_e = body_as_a_project_wh - body_as_a_project_bl
gen diff_resistance_e = resistance_to_cultural_wh - resistance_to_cultural_bl

* Reshape to long
reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_e", "", .)

* Labeling
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_ethnicity_long.dta, replace

//differences by sexual orientation
* STEP 1: Heterosexual group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "heterosexual"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename health_num health_he
rename appearance_num appearance_he
rename averageness_num averageness_he
rename body_as_a_project_num body_as_a_project_he
rename resistance_to_cultural_num resistance_to_cultural_he
save heterosexual_means.dta, replace

* STEP 2: Sexual minority group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "sexual minority"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename health_num health_sexm
rename appearance_num appearance_sexm
rename averageness_num averageness_sexm
rename body_as_a_project_num body_as_a_project_sexm
rename resistance_to_cultural_num resistance_to_cultural_sexm
save sexualmin_means.dta, replace

* STEP 3: Merge and calculate differences
use sexualmin_means.dta, clear
merge 1:1 fig_order_F using heterosexual_means.dta
drop _merge

gen diff_health_so = health_he - health_sexm
gen diff_appearance_so = appearance_he - appearance_sexm
gen diff_averageness_so = averageness_he - averageness_sexm
gen diff_body_project_so = body_as_a_project_he - body_as_a_project_sexm
gen diff_resistance_so = resistance_to_cultural_he - resistance_to_cultural_sexm

* STEP 4: Reshape for plotting
drop id
gen id = _n
reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_so", "", .)

gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_orientation_long.dta, replace

// Step 1: Generate means for young group (age < 35)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_y appearance_y averageness_y body_as_a_project_y resistance_to_cultural_y)
save young_means.dta, replace

// Step 2: Generate means for middle-aged group (35 ≤ age < 50)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 2
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_m appearance_m averageness_m body_as_a_project_m resistance_to_cultural_m)
save middle_means.dta, replace

// Step 3: Generate means for older group (50 ≤ age ≤ 65)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen age_group3 = .
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_o appearance_o averageness_o body_as_a_project_o resistance_to_cultural_o)
save old_means.dta, replace

// Step 4: Merge datasets
use middle_means.dta, clear
merge 1:1 fig_order_F using young_means.dta
drop _merge

// Step 5: Calculate differences
gen diff_health_my = health_m - health_y
gen diff_appearance_my = appearance_m - appearance_y
gen diff_averageness_my = averageness_m - averageness_y
gen diff_body_as_a_project_my = body_as_a_project_m - body_as_a_project_y
gen diff_resistance_to_cultural_my = resistance_to_cultural_m - resistance_to_cultural_y

reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "_my", " (mid-young)", .)
save diff_age_my_long.dta, replace

use young_means.dta
merge 1:1 fig_order_F using old_means.dta
drop _merge
gen diff_health_oy = health_o - health_y
gen diff_appearance_oy = appearance_o - appearance_y
gen diff_averageness_oy = averageness_o - averageness_y
gen diff_body_as_a_project_oy = body_as_a_project_o - body_as_a_project_y
gen diff_resistance_to_cultural_oy = resistance_to_cultural_o - resistance_to_cultural_y

reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "_oy", " (old-young)", .)
save diff_age_oy_long.dta, replace

//differences between low and high educated people
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_low appearance_low averageness_low body_as_a_project_low resistance_to_cultural_low)
save low_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 2
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_mid appearance_mid averageness_mid body_as_a_project_mid resistance_to_cultural_mid)
save mid_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
gen fig_filter = inlist(fig_order_F, 3, 4, 5, 6)
keep if fig_filter == 1
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_F)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_high appearance_high averageness_high body_as_a_project_high resistance_to_cultural_high)
save high_means.dta, replace

//differences between middle and high educated people
// Merge mid and low means, create differences
use mid_means.dta, clear
merge 1:1 fig_order_F using low_means.dta
drop _merge

gen diff_health_ml = health_mid - health_low
gen diff_appearance_ml = appearance_mid - appearance_low
gen diff_averageness_ml = averageness_mid - averageness_low
gen diff_body_as_a_project_ml = body_as_a_project_mid - body_as_a_project_low
gen diff_resistance_to_cultural_ml = resistance_to_cultural_mid - resistance_to_cultural_low

reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "_ml", "middle-low", .)
save diff_edu_ml_long.dta, replace

use low_means.dta
merge 1:1 fig_order_F using high_means.dta
drop _merge

gen diff_health_lh = health_high - health_low
gen diff_appearance_lh = appearance_high - appearance_low
gen diff_averageness_lh = averageness_high - averageness_low
gen diff_body_as_project_lh = body_as_a_project_high - body_as_a_project_low
gen diff_resistance_to_cultural_lh = resistance_to_cultural_high - resistance_to_cultural_low

reshape long diff_, i(fig_order_F) j(concept) string
replace concept = subinstr(concept, "_lh", "low-high", .)
save diff_edu_lh_long.dta, replace

//GRAPH
* Gender
use diff_gender_long.dta, clear
gen group = "Gender"
save diff_gender_long.dta, replace

* Ethnicity
use diff_ethnicity_long.dta, clear
gen group = "Ethnicity"
save diff_ethnicity_long.dta, replace

* Sexual orientation
use diff_orientation_long.dta, clear
gen group = "Sexual Orientation"
save diff_orientation_long.dta, replace

* Age (Old - Young)
use diff_age_oy_long.dta, clear
gen group = "Age Old - Young"
save diff_age_oy_long.dta, replace

* Age (Middle - Young)
use diff_age_my_long.dta, clear
gen group = "Age Middle - Young"
save diff_age_my_long.dta, replace

* Education (Middle - Low)
use diff_edu_ml_long.dta, clear
gen group = "Edu Middle - Low"
save diff_edu_ml_long.dta, replace

* Education (High - Low)
use diff_edu_lh_long.dta, clear
gen group = "Edu High - Low"
save diff_edu_lh_long.dta, replace

use diff_gender_long.dta, clear
append using diff_ethnicity_long.dta
append using diff_orientation_long.dta
append using diff_age_oy_long.dta
append using diff_age_my_long.dta
append using diff_edu_ml_long.dta
append using diff_edu_lh_long.dta

save all_differences_long.dta, replace

gen fig_id = fig_order_F
label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_id fig_lbl

* Plot: group type on color, concept on x-axis, separated by figure
graph bar diff_, over(concept_id, label(angle(45))) over(fig_order_F, label(angle(0))) over(group, label(angle(0))) bar(1, color(navy)) bar(2, color(maroon)) bar(3, color(olive)) bar(4, color(teal)) blabel(bar, format(%4.2f) size(small)) yline(0, lstyle(dash)) ytitle("Difference Score") title("Differences by Group Type and Concept") legend(label(1 "Gender") label(2 "Ethnicity") label(3 "Age") label(4 "Education"))

graph export "/Users/francescapettirosso/Desktop/data/all_diffs_graph.png", replace

use diff_gender_long.dta, clear

graph bar diff_, over(concept_id, label(angle(45))) over(fig_order_F, label(angle(0))) blabel(bar, format(%6.2f) size(small)) ytitle("Mean Difference (Women - Men)") title("Gender Differences Across Female Figures by Concept") bar(1, color(gs10)) legend(off)


use all_differences_long.dta, clear
gen fig_id = fig_order_F

* Make sure fig_id is labeled properly
label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_id fig_lbl

* Graph command
graph bar diff_, over(concept_id, label(angle(45))) over(group, gap(10)) blabel(bar, format(%6.2f) size(small)) bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) ytitle("Mean Difference (Group Comparison)") legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) by(fig_id, title("Group Differences Across Concepts by Female Figure") note("")) 

graph bar diff_, ///
    over(group, gap(10)) ///
    over(concept_id, label(angle(45))) ///
    blabel(bar, format(%4.2f) size(vsmall)) ///
    ytitle("Mean Difference (Group Comparison)") ///
    title("Differences by Group and Concept") ///
    bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) ///
    bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) ///
    bar(7, color(teal)) ///
    legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" ///
                 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ///
    by(fig_id, title("Differences by Concept and Group Across Female Figures") note(""))

import excel "/Users/francescapettirosso/Desktop/data/fig3.xlsx", sheet("Sheet1") firstrow clear


encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 3)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

import excel "/Users/francescapettirosso/Desktop/data/fig4.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 4)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))


import excel "/Users/francescapettirosso/Desktop/data/fig5.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 5)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

import excel "/Users/francescapettirosso/Desktop/data/fig6.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 6)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

///MALE FIGURES

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 0 
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)

gen id = 1  
rename health_num health_m
rename appearance_num appearance_m
rename averageness_num averageness_m
rename body_as_a_project_num body_as_a_project_m
rename resistance_to_cultural_num resistance_to_cultural_m

save men_means.dta, replace

* Get female means
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
keep if gender_num == 1
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)

gen id = 1  
rename health_num health_w
rename appearance_num appearance_w
rename averageness_num averageness_w
rename body_as_a_project_num body_as_a_project_w
rename resistance_to_cultural_num resistance_to_cultural_w

save women_means.dta, replace

use "women_means.dta", clear
merge 1:1 fig_order_M using men_means.dta
drop _merge

* Create difference variables
gen diff_health_g = health_w - health_m
gen diff_appearance_g = appearance_w - appearance_m
gen diff_averageness_g = averageness_w - averageness_m
gen diff_body_project_g = body_as_a_project_w - body_as_a_project_m
gen diff_resistance_g = resistance_to_cultural_w - resistance_to_cultural_m

* Reshape to long format
reshape long diff_, i(fig_order_M) j(concept) string

* Clean the concept names
replace concept = subinstr(concept, "_g", "", .)

* Generate and label concept_id
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_gender_long.dta, replace

//differences by ethnicity
* Generate ethnicity categories
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

* White group
keep if eth_cat == "White"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename health_num health_wh
rename appearance_num appearance_wh
rename averageness_num averageness_wh
rename body_as_a_project_num body_as_a_project_wh
rename resistance_to_cultural_num resistance_to_cultural_wh
save white_means.dta, replace

* Black group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen eth_cat = ""

replace eth_cat = "White" if q1r1 == "Selected" & q1r2 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Black or African American" if q1r2 == "Selected" & q1r1 == "Not selected" & q1r3 == "Not selected" & q1r4 == "Not selected" & q1r5 == "Not selected" & q1r6 == "Not selected" & q1r7 == "Not selected" & q1r8 == "Not selected" & q1r77 == "Not selected"

replace eth_cat = "Other" if q1r1 == "Selected" & q1r2 == "Selected"
replace eth_cat = "Other" if q1r3 == "Selected" | q1r4 == "Selected" | q1r5 == "Selected" | q1r6 == "Selected" | q1r7 == "Selected" | q1r8 == "Selected" | q1r77 == "Selected"

keep if eth_cat == "Black or African American"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename health_num health_bl
rename appearance_num appearance_bl
rename averageness_num averageness_bl
rename body_as_a_project_num body_as_a_project_bl
rename resistance_to_cultural_num resistance_to_cultural_bl
save black_means.dta, replace

* Merge and compute ethnic differences
use black_means.dta, clear
merge 1:1 fig_order_M using white_means.dta
drop _merge

gen diff_health_e = health_wh - health_bl
gen diff_appearance_e = appearance_wh - appearance_bl
gen diff_averageness_e = averageness_wh - averageness_bl
gen diff_body_project_e = body_as_a_project_wh - body_as_a_project_bl
gen diff_resistance_e = resistance_to_cultural_wh - resistance_to_cultural_bl

* Reshape to long
reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_e", "", .)

* Labeling
gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_ethnicity_long.dta, replace

//differences by sexual orientation
* STEP 1: Heterosexual group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "heterosexual"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename health_num health_he
rename appearance_num appearance_he
rename averageness_num averageness_he
rename body_as_a_project_num body_as_a_project_he
rename resistance_to_cultural_num resistance_to_cultural_he
save heterosexual_means.dta, replace

* STEP 2: Sexual minority group
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear

gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1

gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

keep if bin_sexual_or == "sexual minority"
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename health_num health_sexm
rename appearance_num appearance_sexm
rename averageness_num averageness_sexm
rename body_as_a_project_num body_as_a_project_sexm
rename resistance_to_cultural_num resistance_to_cultural_sexm
save sexualmin_means.dta, replace

* STEP 3: Merge and calculate differences
use sexualmin_means.dta, clear
merge 1:1 fig_order_M using heterosexual_means.dta
drop _merge

gen diff_health_so = health_he - health_sexm
gen diff_appearance_so = appearance_he - appearance_sexm
gen diff_averageness_so = averageness_he - averageness_sexm
gen diff_body_project_so = body_as_a_project_he - body_as_a_project_sexm
gen diff_resistance_so = resistance_to_cultural_he - resistance_to_cultural_sexm

* STEP 4: Reshape for plotting
drop id
gen id = _n
reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "diff_", "", .)
replace concept = subinstr(concept, "_so", "", .)

gen concept_id = .
replace concept_id = 1 if concept == "health"
replace concept_id = 2 if concept == "appearance"
replace concept_id = 3 if concept == "averageness"
replace concept_id = 4 if concept == "body_project"
replace concept_id = 5 if concept == "resistance"

label define concept_lbl 1 "Health" 2 "Appearance" 3 "Averageness" 4 "Body as Project" 5 "Resistance"
label values concept_id concept_lbl

save diff_orientation_long.dta, replace

// Step 1: Generate means for young group (age < 35)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_y appearance_y averageness_y body_as_a_project_y resistance_to_cultural_y)
save young_means.dta, replace

// Step 2: Generate means for middle-aged group (35 ≤ age < 50)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen age_group3 = .
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 2
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_m appearance_m averageness_m body_as_a_project_m resistance_to_cultural_m)
save middle_means.dta, replace

// Step 3: Generate means for older group (50 ≤ age ≤ 65)
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen age_group3 = .
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
replace age_group3 = 1 if age < 35
replace age_group3 = 2 if age >= 35 & age < 50
replace age_group3 = 3 if age >= 50 & age <= 65
keep if age_group3 == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num) (health_o appearance_o averageness_o body_as_a_project_o resistance_to_cultural_o)
save old_means.dta, replace

// Step 4: Merge datasets
use middle_means.dta, clear
merge 1:1 fig_order_M using young_means.dta
drop _merge

// Step 5: Calculate differences
gen diff_health_my = health_m - health_y
gen diff_appearance_my = appearance_m - appearance_y
gen diff_averageness_my = averageness_m - averageness_y
gen diff_body_as_a_project_my = body_as_a_project_m - body_as_a_project_y
gen diff_resistance_to_cultural_my = resistance_to_cultural_m - resistance_to_cultural_y

reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "_my", " (mid-young)", .)
save diff_age_my_long.dta, replace

use young_means.dta
merge 1:1 fig_order_M using old_means.dta
drop _merge
gen diff_health_oy = health_o - health_y
gen diff_appearance_oy = appearance_o - appearance_y
gen diff_averageness_oy = averageness_o - averageness_y
gen diff_body_as_a_project_oy = body_as_a_project_o - body_as_a_project_y
gen diff_resistance_to_cultural_oy = resistance_to_cultural_o - resistance_to_cultural_y

reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "_oy", " (old-young)", .)
save diff_age_oy_long.dta, replace

//differences between low and high educated people
use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_low appearance_low averageness_low body_as_a_project_low resistance_to_cultural_low)
save low_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 2
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_mid appearance_mid averageness_mid body_as_a_project_mid resistance_to_cultural_mid)
save mid_means.dta, replace

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
gen edu_num=.
gen fig_filter = inlist(fig_order_M, 3, 4, 5, 6)
keep if fig_filter == 1
replace edu_num=1 if recodeeducation=="Low"
replace edu_num=2 if recodeeducation=="Middle"
replace edu_num=3 if recodeeducation=="High"

keep if edu_num == 3
collapse (mean) health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num, by (fig_order_M)
gen id = 1
rename (health_num appearance_num averageness_num body_as_a_project_num resistance_to_cultural_num)(health_high appearance_high averageness_high body_as_a_project_high resistance_to_cultural_high)
save high_means.dta, replace

//differences between middle and high educated people
// Merge mid and low means, create differences
use mid_means.dta, clear
merge 1:1 fig_order_M using low_means.dta
drop _merge

gen diff_health_ml = health_mid - health_low
gen diff_appearance_ml = appearance_mid - appearance_low
gen diff_averageness_ml = averageness_mid - averageness_low
gen diff_body_as_a_project_ml = body_as_a_project_mid - body_as_a_project_low
gen diff_resistance_to_cultural_ml = resistance_to_cultural_mid - resistance_to_cultural_low

reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "_ml", "middle-low", .)
save diff_edu_ml_long.dta, replace

use low_means.dta
merge 1:1 fig_order_M using high_means.dta
drop _merge

gen diff_health_lh = health_high - health_low
gen diff_appearance_lh = appearance_high - appearance_low
gen diff_averageness_lh = averageness_high - averageness_low
gen diff_body_as_project_lh = body_as_a_project_high - body_as_a_project_low
gen diff_resistance_to_cultural_lh = resistance_to_cultural_high - resistance_to_cultural_low

reshape long diff_, i(fig_order_M) j(concept) string
replace concept = subinstr(concept, "_lh", "low-high", .)
save diff_edu_lh_long.dta, replace

//GRAPH
* Gender
use diff_gender_long.dta, clear
gen group = "Gender"
save diff_gender_long.dta, replace

* Ethnicity
use diff_ethnicity_long.dta, clear
gen group = "Ethnicity"
save diff_ethnicity_long.dta, replace

* Sexual orientation
use diff_orientation_long.dta, clear
gen group = "Sexual Orientation"
save diff_orientation_long.dta, replace

* Age (Old - Young)
use diff_age_oy_long.dta, clear
gen group = "Age Old - Young"
save diff_age_oy_long.dta, replace

* Age (Middle - Young)
use diff_age_my_long.dta, clear
gen group = "Age Middle - Young"
save diff_age_my_long.dta, replace

* Education (Middle - Low)
use diff_edu_ml_long.dta, clear
gen group = "Edu Middle - Low"
save diff_edu_ml_long.dta, replace

* Education (High - Low)
use diff_edu_lh_long.dta, clear
gen group = "Edu High - Low"
save diff_edu_lh_long.dta, replace

use diff_gender_long.dta, clear
append using diff_ethnicity_long.dta
append using diff_orientation_long.dta
append using diff_age_oy_long.dta
append using diff_age_my_long.dta
append using diff_edu_ml_long.dta
append using diff_edu_lh_long.dta

save all_differences_long.dta, replace

gen fig_id = fig_order_M
label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_id fig_lbl

* Plot: group type on color, concept on x-axis, separated by figure
graph bar diff_, over(concept_id, label(angle(45))) over(fig_order_M, label(angle(0))) over(group, label(angle(0))) bar(1, color(navy)) bar(2, color(maroon)) bar(3, color(olive)) bar(4, color(teal)) blabel(bar, format(%4.2f) size(small)) yline(0, lstyle(dash)) ytitle("Difference Score") title("Differences by Group Type and Concept") legend(label(1 "Gender") label(2 "Ethnicity") label(3 "Age") label(4 "Education"))

graph export "/Users/francescapettirosso/Desktop/data/all_diffs_graph.png", replace

use diff_gender_long.dta, clear

graph bar diff_, over(concept_id, label(angle(45))) over(fig_order_M, label(angle(0))) blabel(bar, format(%6.2f) size(small)) ytitle("Mean Difference (Women - Men)") title("Gender Differences Across Female Figures by Concept") bar(1, color(gs10)) legend(off)


use all_differences_long.dta, clear

* Make sure fig_id is labeled properly
label define fig_lbl 3 "Figure 3" 4 "Figure 4" 5 "Figure 5" 6 "Figure 6"
label values fig_id fig_lbl

* Graph command
graph bar diff_, over(concept_id, label(angle(45))) over(group, gap(10)) blabel(bar, format(%6.2f) size(small)) bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) ytitle("Mean Difference (Group Comparison)") legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) by(fig_id, title("Group Differences Across Concepts by Male Figure") note("")) 

graph bar diff_, over(group, gap(10)) over(concept_id, label(angle(45))) blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) by(fig_id, title("Differences by Concept and Group Across Female Figures") note(""))

import excel "/Users/francescapettirosso/Desktop/data/fig3MEN.xlsx", sheet("Figure 3") firstrow clear


encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 3)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

import excel "/Users/francescapettirosso/Desktop/data/figure4MEN.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 4)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

import excel "/Users/francescapettirosso/Desktop/data/figure5MEN.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 5)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

import excel "/Users/francescapettirosso/Desktop/data/figure6MEN.xlsx", sheet("Sheet1") firstrow clear

encode group, gen(group_enc)

graph bar diff_, over(group_enc, label(angle(45) labsize(vsmall))) over(concept_id, label(angle(45))) ascategory blabel(bar, format(%4.2f) size(vsmall)) ytitle("Mean Difference (Group Comparison)") title("Differences by Group and Concept (Figure 6)") bar(1, color(blue)) bar(2, color(red)) bar(3, color(green)) bar(4, color(orange)) bar(5, color(purple)) bar(6, color(brown)) bar(7, color(teal)) legend(order(1 "Gender" 2 "Ethnicity" 3 "Sexual Orientation" 4 "Age Old - Young" 5 "Age Middle - Young" 6 "Edu Middle - Low" 7 "Edu High - Low")) ylabel(-0.20 -0.15 -0.10 -0.05 0 0.05 0.10 0.15 0.20, angle(0))

use "/Users/francescapettirosso/Desktop/data/data20042025.dta", clear
tab q20b_f
gen FigF=.
replace FigF=1 if q20b_f=="Figure 1"
replace FigF=2 if q20b_f=="Figure 2"
replace FigF=3 if q20b_f=="Figure 3"
replace FigF=4 if q20b_f=="Figure 4"
replace FigF=5 if q20b_f=="Figure 5"
replace FigF=6 if q20b_f=="Figure 6"
replace FigF=7 if q20b_f=="Figure 7"
replace FigF=8 if q20b_f=="Figure 8"
replace FigF=9 if q20b_f=="Figure 9"
replace FigF=10 if q20b_f=="Figure 10"
replace FigF=11 if q20b_f=="Figure 11"

gen FigM=.
replace FigM=1 if q20b_m=="Figure 1"
replace FigM=2 if q20b_m=="Figure 2"
replace FigM=3 if q20b_m=="Figure 3"
replace FigM=4 if q20b_m=="Figure 4"
replace FigM=5 if q20b_m=="Figure 5"
replace FigM=6 if q20b_m=="Figure 6"
replace FigM=7 if q20b_m=="Figure 7"
replace FigM=8 if q20b_m=="Figure 8"
replace FigM=9 if q20b_m=="Figure 9"
replace FigM=10 if q20b_m=="Figure 10"
replace FigM=11 if q20b_m=="Figure 11"


gen bin_sexual_or = ""
replace bin_sexual_or = "heterosexual" if sexual_orientation == "Heterosexual" | sexual_orientationr4oe == "Straight" | sexual_orientationr4oe == "Stright" | sexual_orientationr4oe == "straight" | sexual_orientationr4oe == "Straight man" | sexual_orientationr4oe == "Straight only women"

replace bin_sexual_or = "sexual minority" if sexual_orientation == "Bisexual" | sexual_orientation == "Gay or Lesbian " | sexual_orientation == "Gay or Lesbian‚ÄØ" | sexual_orientationr4oe == "Pansexual" | sexual_orientationr4oe == "Asexual"

encode recodeeducation, gen(edu_cat_orig)
recode edu_cat_orig (2=1) (3=2) (1=3), gen(edu_cat)
label define edulbl 1 "Low" 2 "Mid" 3 "High"
label values edu_cat edulbl

gen age_group3=.
replace age_group3=1 if age<35
replace age_group3=2 if age>=35 & age<50
replace age_group3=3 if age>=50 & age<=65

tab edu_cat
label list edulbl

gen eth_cat=""
replace eth_cat="White" if q1r1=="Selected" & q1r2=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Black or African American" if q1r2=="Selected" & q1r1=="Not selected" & q1r3=="Not selected" & q1r4=="Not selected" & q1r5=="Not selected" & q1r6=="Not selected" & q1r7=="Not selected" & q1r8=="Not selected" & q1r77=="Not selected"
replace eth_cat="Other" if q1r1=="Selected" & q1r2=="Selected"
replace eth_cat="Other" if q1r3=="Selected" | q1r4=="Selected" | q1r5=="Selected" | q1r6=="Selected" | q1r7=="Selected" | q1r8=="Selected" | q1r77=="Selected"

encode eth_cat, gen(eth_cat_num) label(eth_lbl)

label define eth_lbl 1 "White" 2 "Black or African American" 3 "Other", replace
label values eth_cat_num eth_lbl

encode bin_sexual_or, gen(so_cat)

destring bmi, gen(bmi_num)
gen bmi_group_num = .
replace bmi_group_num = 1 if bmi_num <= 22
replace bmi_group_num = 2 if bmi_num > 22 & bmi_num < 27
replace bmi_group_num = 3 if bmi_num >= 27
label define bmi_lbl 1 "low bmi" 2 "middle bmi" 3 "high bmi"
label values bmi_group_num bmi_lbl

//M1
regress FigF gender_num i.so_cat i.age_group3 i.edu_cat i.eth_cat_num

//M2
regress FigF gender_num i.so_cat i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num

//M3
regress FigF gender_num i.so_cat i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

//ASSUMPTIONS

//checking missing values
misstable summarize FigF gender_num so_cat age_group3 edu_cat eth_cat_num bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
//2862 observations in total because of missing values in sexual minority
// -> take away sexual minority since many missing values

//M1
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num

//M2
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num

//M3
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num

//multicollinearity
estat vif //OK

//check residuals for normality and homoscedasticity 
predict resid, residuals

//histogram of residuals 
histogram resid, normal //ok

//Q-Q plot for residuals
qnorm resid

//plot residuals vs fitted values 
predict fitted, xb
scatter resid fitted, title("Residuals vs Fitted values")

//Test for heteroscedasticity (Breusch-Pagan / Cook-Weisberg test)
estat hettest //problematic -> use vce(robust)

//M1
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num, vce(robust)

//Test for specification errors 
estat ovtest //ok

//Check for influential observations (Cook's distance)
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num
gen cutoff = 4/_N
list cooksd if cooksd > cutoff
predict cooksd, cooksd
sort cooksd
list cooksd in -10/l //ok

//M2
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num, vce(robust)

//Test for specification errors 
estat ovtest

//Check for influential observations (Cook's distance)
drop cooksd 
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
predict cooksd, cooksd
gen cutoff = 4/_N
list cooksd if cooksd > cutoff
sort cooksd
list cooksd in -10/l

//M3
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num, vce(robust)

//Test for specification errors 
estat ovtest

//Check for influential observations (Cook's distance)
drop cooksd 
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
predict cooksd, cooksd
gen cutoff = 4/_N
list cooksd if cooksd > cutoff
sort cooksd
list cooksd in -10/l

//M4
regress FigM gender_num i.age_group3 i.edu_cat i.eth_cat_num

//multicollinearity
estat vif //OK

//check residuals for normality and homoscedasticity 
predict resid, residuals

//histogram of residuals 
histogram resid, normal //not ok -> use robust

//Q-Q plot for residuals
qnorm resid

//plot residuals vs fitted values 
predict fitted, xb
scatter resid fitted, title("Residuals vs Fitted values")

//Test for heteroscedasticity (Breusch-Pagan / Cook-Weisberg test)
estat hettest //problematic -> use vce(robust)

//M4
regress FigM gender_num i.age_group3 i.edu_cat i.eth_cat_num

//M4
regress FigM gender_num i.age_group3 i.edu_cat i.eth_cat_num, vce(robust)

//Test for specification errors 
estat ovtest //ok

//Check for influential observations (Cook's distance)
drop cooksd
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num
gen cutoff = 4/_N
predict cooksd, cooksd
list cooksd if cooksd > cutoff
sort cooksd
list cooksd in -10/l //ok

//M5
regress FigM gender_num i.so_cat i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num, vce(robust)

//multicollinearity
estat vif

//Test for specification errors 
estat ovtest //ok

//Check for influential observations (Cook's distance)
drop cooksd
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
gen cutoff = 4/_N
predict cooksd, cooksd
list cooksd if cooksd > cutoff
sort cooksd
list cooksd in -10/l //ok

//M6
regress FigM gender_num i.so_cat i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num, vce(robust)

//multicollinearity
estat vif

//Test for specification errors 
estat ovtest //ok

//Check for influential observations (Cook's distance)
drop cooksd
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
gen cutoff = 4/_N
predict cooksd, cooksd
list cooksd if cooksd > cutoff
sort cooksd
list cooksd in -10/l //ok


//REGRESSIONS WITH WEIGHTS
ssc install ipfweight, replace

//Proportion of each category in sample
tab gender_num, matcell(gender_p)
scalar total_gender = gender_p[1,1] + gender_p[2,1]
matrix gender_prop = (gender_p[1,1]/total_gender \ gender_p[2,1]/total_gender)
mat list gender_prop

tab age_group3, matcell(age_p)
scalar total_age = age_p[1,1] + age_p[2,1] + age_p[3,1]
matrix age_prop = (age_p[1,1]/total_age \ age_p[2,1]/total_age \ age_p[3,1]/total_age)
mat list age_prop

tab edu_cat, matcell(edu_p)
scalar total_edu = edu_p[1,1] + edu_p[2,1] + edu_p[3,1]
matrix edu_prop = (edu_p[1,1]/total_edu \ edu_p[2,1]/total_edu \ edu_p[3,1]/total_edu)
mat list edu_prop

tab eth_cat_num, matcell(eth_p)
scalar total_eth = eth_p[1,1] + eth_p[2,1] + eth_p[3,1]
matrix eth_prop = (eth_p[1,1]/total_eth \ eth_p[2,1]/total_eth \ eth_p[3,1]/total_eth)
mat list eth_prop

tab bmi_group_num, matcell(bmi_p)
scalar total_bmi = bmi_p[1,1] + bmi_p[2,1] + bmi_p[3,1]
matrix bmi_prop = (bmi_p[1,1]/total_bmi \ bmi_p[2,1]/total_bmi \ bmi_p[3,1]/total_eth)
mat list bmi_prop

tab so_cat, matcell(so_p)
scalar total_so = so_p[1,1] + so_p[2,1]
matrix so_prop = (so_p[1,1]/total_so \ so_p[2,1]/total_so)
mat list so_prop

ipfweight gender_num age_group3 edu_cat eth_cat_num bmi_group_num so_cat, gen(weight) val(50.07 49.93 36.061 31.695 32.244 12.1 54.3 33.6 52.55 38.26 9.19 19.08 32.49 48.43 87.82 12.18) maxit(10)

//REGRESSIONS FEMALE FIGURES
//M1
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num, vce(robust)

//multicollinearity
estat vif //OK

//check residuals for normality and homoscedasticity 
predict resid, residuals

//histogram of residuals 
histogram resid, normal 

//Q-Q plot for residuals
qnorm resid

//plot residuals vs fitted values 
predict fitted, xb
scatter resid fitted, title("Residuals vs Fitted values")

//Test for heteroscedasticity (Breusch-Pagan / Cook-Weisberg test)
estat hettest //problematic -> use vce(robust)

//Test for specification errors 
estat ovtest //ok

//Check for influential observations (Cook's distance)
regress FigF gender_num i.age_group3 i.edu_cat i.eth_cat_num
gen cutoff = 4/_N
list cooksd if cooksd > cutoff
predict cooksd, cooksd
sort cooksd
list cooksd in -10/l //ok

//Probit regressions
//M1

gen thin_ideal_F=.
replace thin_ideal_F=1 if FigF==1 | FigF==2 | FigF==3 | FigF==4 
replace thin_ideal_F=0 if FigF==5 | FigF==6 | FigF==7 | FigF==8 | FigF==9 | FigF==10 | FigF==11

browse FigF thin_ideal_F q20b_f

svyset _n [pweight=weight]
svy: probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num
margins, dydx(*)

//CHECK ASSUMPTIONS

//Linearity in the Probit Link
linktest //poor predictive power but well specified

//no strongly influential outliers - recheck
probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num
predict pr, pr         
gen pseudo_resid = thin_ideal_F - pr      
list thin_ideal_F pr pseudo_resid if abs(pseudo_resid) > 0.5
//there are many observations with an high pseudo resid

//Goodness of fit
estat gof, group(10) //model fits the data well but poor predictive power

//M2
svyset _n [pweight=weight]
svy: probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
margins, dydx(*)

//Linearity in the Probit Link - to check from here
linktest // good predictive power but maybe model is misspecified

//no strongly influential outliers - recheck
probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num
drop pr
drop pseudo_resid
predict pr, pr         
gen pseudo_resid = thin_ideal_F - pr      
list thin_ideal_F pr pseudo_resid if abs(pseudo_resid) > 0.5
//there are many observations with an high pseudo resid

//Goodness of fit
estat gof, group(10) //model fits the data well

//M3
svyset _n [pweight=weight]
svy: probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
margins, dydx(*)

//CHECK ASSUMPTIONS

//Linearity in the Probit Link
linktest //good predictive power but maybe model is misspecified

//no strongly influential outliers
drop pr
drop pseudo_resid
probit thin_ideal_F gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
predict pr, pr         
gen pseudo_resid = thin_ideal_F - pr      
list thin_ideal_F pr pseudo_resid if abs(pseudo_resid) > 0.5
//there are many observations with an high pseudo resid

//Goodness of fit
estat gof, group(10) //the model has an adequate fit

//M4
svyset _n [pweight=weight]
svy: probit thin_ideal_F i.gender_num##c.appearance_num i.gender_num##c.health_num i.age_group3##c.appearance_num i.age_group3##c.health_num i.edu_cat##c.appearance_num i.edu_cat##c.health_num i.eth_cat_num##c.appearance_num i.eth_cat_num##c.health_num i.bmi_group_num##c.appearance_num i.bmi_group_num##c.health_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num c.appearance_num c.health_num c.averageness_num c.body_as_a_project_num c.resistance_to_cultural_num

margins, dydx(*)

margins gender_num, dydx(appearance_num)
margins gender_num, dydx(health_num)
margins age_group3, dydx(appearance_num)
margins age_group3, dydx(health_num)
margins edu_cat, dydx(appearance_num)
margins edu_cat, dydx(health_num)
margins eth_cat_num, dydx(appearance_num)
margins eth_cat_num, dydx(health_num)
margins bmi_group_num, dydx(appearance_num)
margins bmi_group_num, dydx(health_num)
margins, dydx(averageness_num body_as_a_project_num resistance_to_cultural_num)

//Linearity in the Probit Link
linktest //good predictive power but maybe model is misspecified

//no strongly influential outliers
drop pr
drop pseudo_resid
probit thin_ideal_F i.gender_num##c.appearance_num i.gender_num##c.health_num i.age_group3##c.appearance_num i.age_group3##c.health_num i.edu_cat##c.appearance_num i.edu_cat##c.health_num i.eth_cat_num##c.appearance_num i.eth_cat_num##c.health_num i.bmi_group_num##c.appearance_num i.bmi_group_num##c.health_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num c.appearance_num c.health_num c.averageness_num c.body_as_a_project_num c.resistance_to_cultural_num
predict pr, pr         
gen pseudo_resid = thin_ideal_F - pr      
list thin_ideal_F pr pseudo_resid if abs(pseudo_resid) > 0.5
//there are many observations with an high pseudo resid

//Goodness of fit
estat gof, group(10) //the model fits the data well

//MALE FIGURES
gen thin_ideal_M=.
replace thin_ideal_M=1 if FigM==1 | FigM==2 | FigM==3 | FigM==4 
replace thin_ideal_M=0 if FigM==5 | FigM==6 | FigM==7 | FigM==8 | FigM==9 | FigM==10 | FigM==11

browse FigM thin_ideal_M q20b_m

//M1
svyset _n [pweight=weight]
svy: probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num
margins, dydx(*)

//CHECK ASSUMPTIONS
//Linearity in the Probit Link
linktest //model is OK

//no strongly influential outliers - recheck
drop pr
drop pseudo_resid
probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num
predict pr, pr         
gen pseudo_resid = thin_ideal_M - pr      
list thin_ideal_M pr pseudo_resid if abs(pseudo_resid) > 0.5
browse if abs(pseudo_resid) > 0.5
browse thin_ideal_M gender_num age_group3 edu_cat eth_cat_num if abs(pseudo_resid) > 0.5

//there are many observations with an high pseudo resid

//check model discrimination
lroc //not good discrimination

//Goodness of fit
estat gof, group(10) //the model fits the data well

count if missing(thin_ideal_F)
count if missing(thin_ideal_M)

//M2
svyset _n [pweight=weight]
svy: probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num 
margins, dydx(*) 

//CHECK ASSUMPTIONS
//Linearity in the Probit Link
linktest //model is OK

//no strongly influential outliers - recheck
drop pr
drop pseudo_resid
probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
predict pr, pr         
gen pseudo_resid = thin_ideal_M - pr      
list thin_ideal_M pr pseudo_resid if abs(pseudo_resid) > 0.5
browse if abs(pseudo_resid) > 0.5
browse thin_ideal_M gender_num age_group3 edu_cat eth_cat_num if abs(pseudo_resid) > 0.5

//goodness of fit
estat gof, group(10) //model fits the data well

//M3
svyset _n [pweight=weight]
svy: probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num appearance_num health_num averageness_num body_as_a_project_num resistance_to_cultural_num
margins, dydx(*)

//CHECK ASSUMPTIONS
//Linearity in the Probit Link
linktest //model is OK

//no strongly influential outliers - recheck
drop pr
drop pseudo_resid
probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
predict pr, pr         
gen pseudo_resid = thin_ideal_M - pr      
list thin_ideal_M pr pseudo_resid if abs(pseudo_resid) > 0.5
browse if abs(pseudo_resid) > 0.5
browse thin_ideal_M gender_num age_group3 edu_cat eth_cat_num if abs(pseudo_resid) > 0.5

//goodness of fit
estat gof, group(10) //model fits the data well

//M4
svyset _n [pweight=weight]
svy: probit thin_ideal_M i.gender_num##c.appearance_num i.gender_num##c.health_num i.age_group3##c.appearance_num i.age_group3##c.health_num i.edu_cat##c.appearance_num i.edu_cat##c.health_num i.eth_cat_num##c.appearance_num i.eth_cat_num##c.health_num i.bmi_group_num##c.appearance_num i.bmi_group_num##c.health_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num c.appearance_num c.health_num c.averageness_num c.body_as_a_project_num c.resistance_to_cultural_num
margins, dydx(*)

margins gender_num, dydx(appearance_num)
margins gender_num, dydx(health_num)
margins age_group3, dydx(appearance_num)
margins age_group3, dydx(health_num)
margins edu_cat, dydx(appearance_num)
margins edu_cat, dydx(health_num)
margins eth_cat_num, dydx(appearance_num)
margins eth_cat_num, dydx(health_num)
margins bmi_group_num, dydx(appearance_num)
margins bmi_group_num, dydx(health_num)
margins, dydx(averageness_num body_as_a_project_num resistance_to_cultural_num)


//CHECK ASSUMPTIONS
//Linearity in the Probit Link
linktest //model has good predictive power but maybe misspecified

//no strongly influential outliers - recheck
drop pr
drop pseudo_resid
probit thin_ideal_M gender_num i.age_group3 i.edu_cat i.eth_cat_num i.bmi_group_num
predict pr, pr         
gen pseudo_resid = thin_ideal_M - pr      
list thin_ideal_M pr pseudo_resid if abs(pseudo_resid) > 0.5
browse if abs(pseudo_resid) > 0.5
browse thin_ideal_M gender_num age_group3 edu_cat eth_cat_num if abs(pseudo_resid) > 0.5

//goodness of fit
estat gof, group(10) //model fits the data well







































