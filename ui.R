library(shiny)
library(shinydashboard)

project.ui <- fluidPage(
  titlePanel("Chronic Kidney Disease Predictor"),
  sidebarLayout(
    sidebarPanel(
      h4("Input medical data:"),
      numericInput("Age..yrs.", "Age", value = 50, min = 10, max = 100),
      selectInput("Hypertension..yes", "Hypertension", choices = c("YES" = 1, "NO" = 0)),
      selectInput("Diabetes.Mellitus..yes", "Diabetes", choices = c("NO" = 0, "YES" = 1)),
      numericInput("Serum.Creatinine..mgs.dL", "Creatinine", value = 1.5, min = 1, max = 10),
      numericInput("Blood.Pressure..mm.Hg.", "Diastolic blood pressure",value = 90, min = 80, max = 120),
      numericInput("Specific.Gravity", "Urine specific gravity", value = 1.010, min = 1.005, max = 1.030),
      numericInput("Albumin", "Serum albumin", value = 2 , min = 0, max = 5.5),
      numericInput("Sugar","Blood sugar level", value = 2, min = 0, max = 5 ),
      numericInput("Blood.Glucose.Random..mgs.dL.", "Random blood sugar", value = 200, min = 150, max = 500),
      numericInput("Blood.Urea..mgs.dL.", "Urea", value = 40, min = 6, max = 300),
      numericInput("Sodium..mEq.L.", "Sodium", value = 120, min = 135, max = 200),
      numericInput("Potassium..mEq.L.", "Potassium",value = 5.1, min = 3.5 , max = 6.5),
      numericInput("Hemoglobin..gms.", "Hemoglobin",value = 13, min = 12 , max = 18),
      numericInput("Packed.Cell.Volume", "Packed cell volume (PCV)", value = 33, min = 16 , max = 55),
      numericInput("White.Blood.Cells..cells.cmm.", "White Blood Cells (WBC)", value = 13000 , min = 4000 , max = 18000),
      numericInput("Red.Blood.Cells..millions.cmm.", "Red blood cells (RBC)", value = 3.9, min = 4, max = 6.5),
      selectInput("Red.Blood.Cells..normal", " Normal red blood cells", choices = c("YES" = 1, "NO" = 0)),
      selectInput("Pus.Cells..normal", "Normal pus cells", choices = c("NO" = 0, "YES" = 1)),
      selectInput("Pus.Cell.Clumps..present",  " Presence of pus cell clumps", choices = c("NO" = 0, "YES" = 1)),
      selectInput("Bacteria..present", "Presence of Bacteria", choices = c("YES" = 1, "NO" = 0)),
      selectInput("Coronary.Artery.Disease..yes", "Coronary artery disease", choices = c("YES" = 1, "NO" = 0)),
      selectInput("Appetite..poor", "Poor appetite", choices = c("NO" = 0, "YES" = 1)),
      selectInput("Pedal.Edema..yes", "Pedal edema", choices = c("YES" = 1, "NO" = 0)),
      selectInput("Anemia..yes", "Anemia", choices = c("NO" = 0, "YES" = 1)),
      actionButton("run_button", "Predict")
    ),
    mainPanel(
      h4("Predicted Results:"),
      textOutput("prediction_result"),
    )
  )
)
