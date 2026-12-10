acdata <- read.csv(file='AC_Fit_Data_v2.csv')
acdata$EWB2 <- acdata$EWB^2
acdata$Tout2 <- acdata$Tout^2
acdata$FlowRatio2 <- acdata$FlowRatio^2
acdata$Product <- acdata$EWB*acdata$Tout*acdata$FlowRatio
model1 <- lm(formula=T_cap_net_ratio ~ EWB + EWB2 + Tout + Tout2 + FlowRatio + FlowRatio2 + Product, data=acdata)
model2 <- lm(formula=EIR_net_ratio ~ EWB + EWB2 + Tout + Tout2 + FlowRatio + FlowRatio2 + Product, data=acdata)
model1
summary(model1)
model2
summary(model2)