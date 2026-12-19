// Set working directory //

global wrkdir "C:\Users\Sarah\Desktop\EPDA - Masters\ECON 702- Labor Economics\Assessment"

// Open the data set//
use "$wrkdir\assignment_data_econ702.dta", clear

// Question 1 //
describe
summarize


// Question 2 //
***Creation of high performing school district***
gen high_performing_school_district = inlist(school_district, 1,3,4,9,10)
count if high_performing_school_district == 1
count if high_performing_school_district == 0


// Question 4 //
***Testing Randomization Process***

**Gender**
ttest male, by(treated_after_school)
		//0R//
reg treated_after_school male

**Prior math score balance**
ttest math_test_score_pre_treatment, by(treated_after_school)
	    //OR//
reg treated_after_school math_test_score_pre_treatment

**High performing district balance**
ttest high_performing_school_district, by(treated_after_school)
		//OR//
reg treated_after_school high_performing_school_district

reg treated_after_school male math_test_score_pre_treatment high_performing_school_district


// Question 5 //
***Assessing the success of the after-school programme***

**Math test Score**
ttest math_test_score, by(treated_after_school)
		//0R//
reg math_test_score treated_after_school

**Reading test Score**
ttest reading_test_score, by(treated_after_school)
		//0R//
reg reading_test_score treated_after_school

**Adjusted model including baseline control variables**
reg math_test_score treated_after_school male math_test_score_pre_treatment high_performing_school_district

reg reading_test_score treated_after_school male math_test_score_pre_treatment high_performing_school_district


