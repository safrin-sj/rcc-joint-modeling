#R code for univariable linear joint model and nonlinear joint model
#load required libraries
Library(survival)     #load survival function
library(readxl)        #import Excel dataset
library(JM)             #load modeling function
#import datasets
datasurv <- read_excel("datasurv.xlsx")     #import survival dataset
newdata <- read_excel("newdata.xlsx")      #import longitudinal dataset
#convert categorical variables to factors
datasurv$CompositeStage <- factor(datasurv$CompositeStage)
#univariable linear joint model
#composite stage as predictor
cox2=coxph(Surv(year,event)~CompositeStage,
                data=datasurv,x=TRUE)
cox2
lmm2=lme(log(CEAvalue_org)~year+CompositeStage,random=~
           1+year|ID, 
         data=newdata,na.action=na.exclude)
lmm2

joint_model <- jointModel(
  survObject = cox2,
  lmeObject=lmm2,
  timeVar = "year")
joint_model
summary(joint_model)
#univariable nonlinear joint model (splines)
#compositestage with spline
lmm_spline3 <-lme(fixed=log(CEAvalue_org) ~ ns(year, df = 4) + CompositeStage,  random  = ~ year | ID,
                  data    = newdata, na.action = na.exclude) 
summary(lmm_spline3)
joint_model_spline <-jointModel(
  survObject = cox2,
  lmeObject=lmm_spline3,
  timeVar = "year")  
summary(joint_model_spline)
#R code for multivariable linear and nonlinear joint model
#multivariable linear joint model
#code for predicting risk using COX
coxLinear=coxph(Surv(year,event)~AGE+SEX+CompositeStage+
                  Comorbidity+FamilyHistoryOfCancer+MARITAL+RELIGION,
                data=datasurv,x=TRUE)
coxLinear
#code for predicting biomarker trajectory using LMM
lmm_model=lme(log(CEAvalue_org)~year+AGE+SEX+CompositeStage+
                 Comorbidity+FamilyHistoryOfCancer+MARITAL+RELIGION,
                random = ~ 1 + year | ID, 
               data=newdata,na.action=na.exclude)
lmm_model
#code for fitting joint model (linking survival and biomarker trajectory)
joint_model <- jointModel(
  survObject = coxLinear,
  lmeObject=lmm_model,
  timeVar = "year")
summary(joint_model)
#multivariable nonlinear joint model
#code for predicting risk using cox
coxnLinear=coxph(Surv(year,event)~AGE+SEX+CompositeStage+
                  Comorbidity+FamilyHistoryOfCancer+MARITAL+RELIGION,
                data=datasurv,x=TRUE)
coxnLinear
summary(coxnLinear)
#code for predicting biomarker trajectory using cubic spline
lmm_spline <- lme(log(CEAvalue_org)~ ns(year, df = 4) + AGE + SEX + CompositeStage + Comorbidity+FamilyHistoryOfCancer+MARITAL+RELIGION,random=~1+year | ID,
                   data =newdata,
                   na.action = na.exclude)
lmm_spline
joint_model_spline <- jointModel(
  survObject = coxnLinear,
  lmeObject=lmm_spline,
  timeVar = "year")
summary(joint_model_spline)
#Dynamic prediction for linear joint model:
data_clean=newdata
data_clean
patient_id <- 15
patient_data <- data_clean[newdata$ID == patient_id, ]
dyn_pred <- survfitJM(joint_model, newdata = patient_data,idVar="ID",
                      last.time=3,
                      survTimes=seq(3,7,by=0.1))
plot(dyn_pred,
    estimator = "mean",
     include.y = TRUE,
     conf.int = TRUE,
     main = paste("Dynamic Survival Prediction for Patient", patient_id),
     xlab = "Follow-up Time (Years)",
     ylab = "  Survival Probability")
#Dynamic prediction for Nonlinear joint model:
data_clean=na.omit(newdata)
data_clean
patient_id <- 256
patient_data <- data_clean[data_clean$ID == patient_id, ]
dyn_pred <- survfitJM(joint_model_spline, newdata = patient_data,idVar="ID",
                      last.time=3,
                      survTimes=seq(3,7,by=0.1))
plot(dyn_pred,
     estimator = "mean",
     include.y = TRUE,
     conf.int = TRUE,
     main = paste("Dynamic Survival Prediction for Patient", patient_id),xlab = "Follow-up Time (Years)", ylab = "  Survival Probability")

