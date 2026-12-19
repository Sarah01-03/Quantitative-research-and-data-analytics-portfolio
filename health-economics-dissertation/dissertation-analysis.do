// Set working directory //
global wrkdir "C:\Users\lizek\OneDrive\Desktop\Sarah's Dissertation\Dissertation"

// import dataset //
import excel "$wrkdir\Dataset.xlsx", sheet("Sheet1") firstrow

// Declare Time Series//
tsset Year

//Convert all existing variable names to lowercase automatically//
rename *, lower

//Rename to your uppercase short codes //
rename avoidablemortalityrate HO
rename healthexpenditure GHE
rename physicians PHY
rename nursesandmidwives NM
rename gdppercapita GDP
rename population POP
rename smokingrate SM
rename airpollution AP

//Attach full descriptive labels//
label variable HO "Avoidable Mortality Rate (per 100,000)"
label variable GHE "Government Health Expenditure (% of GDP)"
label variable PHY "Physicians (per 1,000 population)"
label variable NM "Nurses and Midwives (per 1,000 population)"
label variable GDP "GDP per capita (constant 2015 US$)"
label variable POP "Population aged 65 and above (% of total population)"
label variable SM "Smoking Rate (% aged 16+)"
label variable AP "Air Pollution (PM2.5 mean annual exposure)"

// Descriptive Statistics//
describe
summarize

// Placing descriptive Statistics output in a  cleaner table from//

tabstat HO GHE PHY NM GDP POP SM AP, statistics(mean sd min max) columns(statistics)

// Correlation Analysis //
pwcorr HO GHE PHY NM GDP POP SM AP, sig obs

// Trend Analysis //

// Graph 1: Core Variables (HO & GHE) //

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line GHE year, yaxis(2) lcolor(crimson) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("Health Expenditure (% of GDP)", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "Health Expenditure (GHE)") rows(1) position(6)) ///
       graphregion(color(white))
	   

// Graph 2: Core Variables (HO, PHY & NM)

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line PHY year, yaxis(2) lcolor(forest_green) lwidth(medium)) ///
       (line NM year, yaxis(2) lcolor(dkorange) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("Staff per 1,000 Population", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "Physicians (PHY)" 3 "Nurses & Midwives (NM)") rows(1) position(6)) ///
       graphregion(color(white))
	   
// Graph 3: Economic Factor (HO & GDP)

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line GDP year, yaxis(2) lcolor(teal) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("GDP per Capita (constant 2015 US$)", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "GDP per Capita (GDP)") rows(1) position(6)) ///
       graphregion(color(white))
	   
// Graph 4: Demographic Factor (HO & POP)

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line POP year, yaxis(2) lcolor(maroon) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("Population Aged 65+ (% of total)", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "Population 65+ (POP)") rows(1) position(6)) ///
       graphregion(color(white))

// Graph 5: Behavioural Factor (HO & SM)

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line SM year, yaxis(2) lcolor(purple) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("Smoking Rate (%)", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "Smoking Rate (SM)") rows(1) position(6)) ///
       graphregion(color(white))
	   
// Graph 6: Environmental Factor (HO & AP)

twoway (line HO year, lcolor(navy) lwidth(medium)) ///
       (line AP year, yaxis(2) lcolor(gs8) lpattern(dash) lwidth(medium)), ///
       xtitle("Year") ///
       ytitle("Avoidable Mortality Rate (per 100,000)", axis(1)) ///
       ytitle("PM2.5 Exposure (micrograms/m³)", axis(2)) ///
       legend(order(1 "Avoidable Mortality (HO)" 2 "Air Pollution (AP)") rows(1) position(6)) ///
       graphregion(color(white))

// Unit Root Tests
dfuller HO

**1st differencing

dfuller d.HO

// For GHE
dfuller GHE
dfuller d.GHE

//For PHY
dfuller PHY
dfuller d.PHY

//For NM
dfuller NM
dfuller d.NM
dfuller d2.NM

// For GDP 
dfuller GDP
dfuller d.GDP


// For POP 
dfuller POP
dfuller d.POP
dfuller d2.POP

// For SM
dfuller SM
dfuller d.SM

//For AP 
dfuller AP
dfuller d.AP

// Regression with roboust standard errors (Model 1 @ levels) - LR

reg HO GHE PHY NM GDP POP SM AP, vce(robust)


// Regression with roboust standard errors (Model 2) - SR

reg d.HO d.GHE d.PHY d2.NM d.GDP d2.POP d.SM d.AP, vce(robust)

// Diagnostic tests

reg HO GHE PHY NM GDP POP SM AP
estat bgodfrey
estat hettest

// Alternative Model Specification //

// Generate logged version of Variables //
gen lnHO = ln(HO)
gen lnGHE = ln(GHE)
gen lnPHY = ln(PHY)
gen lnNM = ln(NM)
gen lnGDP = ln(GDP)
gen lnPOP = ln(POP)
gen lnSM = ln(SM)
gen lnAP = ln(AP)

//Check the logged variables stationarity//
dfuller lnHO

dfuller lnGHE
dfuller lnPHY
dfuller lnNM
dfuller lnGDP
dfuller lnPOP
dfuller lnSM
dfuller lnAP

// Staionary test for the logged variables in model 2//

dfuller d.lnHO
dfuller d.lnGHE
dfuller d.lnPHY
dfuller d2.lnNM
dfuller d.lnGDP
dfuller d2.lnPOP
dfuller d.lnSM
dfuller d.lnAP

// Alternative Specification Regression Estimation
reg d.lnHO d.lnGHE d.lnPHY d2.lnNM d.lnGDP d2.lnPOP d.lnSM d.lnAP, vce(robust)
