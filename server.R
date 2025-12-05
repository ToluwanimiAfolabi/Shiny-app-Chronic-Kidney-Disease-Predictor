library(shiny)
library(caret)

LR_model <- readRDS("C:/Users/TOLUWANIMI AFOLABI/Downloads/KidneyDiseasePredictor/LR_model.rds")

project.server <- function(input, output) {
  project_data <- reactive({
    data.frame(
      age = input$Age..yrs.,
      htn = input$Hypertension..yes,
      dm = input$Diabetes.Mellitus..yes,
      sc = input$Serum.Creatinine..mgs.dL.,
      bp = input$Blood.Pressure..mm.Hg,
      sg = input$Specific.Gravity,
      albumin = input$Albumin,
      sugar = input$Sugar,
      bgr = input$Blood.Glucose.Random..mgs.dL.,
      bu = input$Blood.Urea..mgs.dL.,
      na = input$Sodium..mEq.L.,
      k = input$Potassium..mEq.L.,
      h = input$Hemoglobin..gms.,
      pcv = input$Packed.Cell.Volume,
      wbc = input$White.Blood.Cells..cells.cmm.,
      rbc = input$Red.Blood.Cells..millions.cmm.,
      rbcn = input$Red.Blood.Cells..normal,
      puscells = input$Pus.Cells..normal,
      puscellclumps = input$Pus.Cell.Clumps..present,
      bacteria = input$Bacteria..present,
      chd = input$Coronary.Artery.Disease..yes,
      appetite = input$Appetite..poor,
      pedalanemia = input$Pedal.Edema..yes,
      anemia = input$Anemia..yes,
    )
  })
  
  ckdpredict <- reactive({
    predict(LR_model, newdata = project_data())
  })
  
  output$prediction_output <- renderPrint({
    paste("Predicted Outcome:", ckdpredict()[1])
  })
}

      
      
      
      
      