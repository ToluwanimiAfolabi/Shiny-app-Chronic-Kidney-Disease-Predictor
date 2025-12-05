library("ggplot2")
library("lattice")
library("caret")
library("randomForest")
library("e1071")
library("kernlab")
install.packages("caTools")
library(caTools)

CKD_Preprocessed <- read.csv("C:/Users/TOLUWANIMI AFOLABI/Downloads/KidneyDiseasePredictor/CKD_Preprocessed.csv")
str(CKD_Preprocessed)

ckd_notckd <- CKD_Preprocessed

ckd_notckd$Chronic.Kidney.Disease..yes <- as.factor(ckd_notckd$Chronic.Kidney.Disease..yes)
str(ckd_notckd)
levels(ckd_notckd$Chronic.Kidney.Disease..yes) <- c("NOTCKD", "CKD")

set.seed(123)
ckd_notckdSplit <- sample.split(ckd_notckd$Chronic.Kidney.Disease..yes)
ckd_notckdSplit

ckd_notckd.training <- subset(ckd_notckd, ckd_notckdSplit == TRUE)
ckd_notckd.testing <- subset(ckd_notckd, ckd_notckdSplit == FALSE)

dim(ckd_notckd.training)
dim(ckd_notckd.testing)

LR_model <- train(Chronic.Kidney.Disease..yes ~ ., data = ckd_notckd.training , method = "glm", family = "binomial")
LR_model

predict_LR <- predict(LR_model, newdata = ckd_notckd.testing)
confusionMatrix(predict_LR, ckd_notckd.testing$Chronic.Kidney.Disease..yes)

saveRDS(LR_model, file = ("C:/UsersTOLUWANIMI AFOLABI/Downloads/KidneyDiseasePredictor/LR_model.rds"))
