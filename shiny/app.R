library(shiny)
library(dplyr)
library(ggplot2)
library(DT)

marathon <- read.csv("marathon_runs.csv")

ui <- fluidPage(

  titlePanel("Marathon Performance Explorer"),

  sidebarLayout(

    sidebarPanel(
      helpText("Filter the data and explore how age, training, and temperature relate to finish time."),

      selectInput(
        inputId = "gender",
        label = "Gender:",
        choices = c("All", sort(unique(marathon$Gender))),
        selected = "All"
      ),

      sliderInput(
        inputId = "age_range",
        label = "Age range:",
        min = min(marathon$Age),
        max = max(marathon$Age),
        value = c(min(marathon$Age), max(marathon$Age)),
        step = 1
      ),

      sliderInput(
        inputId = "miles_range",
        label = "Weekly training miles:",
        min = min(marathon$WeeklyMiles),
        max = max(marathon$WeeklyMiles),
        value = c(min(marathon$WeeklyMiles), max(marathon$WeeklyMiles)),
        step = 5
      ),

      selectInput(
        inputId = "xvar",
        label = "X-axis variable:",
        choices = c(
          "Age" = "Age",
          "Weekly miles" = "WeeklyMiles",
          "Race temperature (F)" = "RaceTempF"
        ),
        selected = "WeeklyMiles"
      ),

      selectInput(
        inputId = "yvar",
        label = "Y-axis variable:",
        choices = c(
          "Finish time (minutes)" = "FinishTimeMin",
          "Pace (min/mile)" = "PaceMinPerMile"
        ),
        selected = "FinishTimeMin"
      ),

      selectInput(
        inputId = "color_by",
        label = "Color points by:",
        choices = c("None", "Gender", "Corral"),
        selected = "Gender"
      ),

      radioButtons(
        inputId = "plot_type",
        label = "Plot type:",
        choices = c("Scatterplot", "Histogram of finish time", "Boxplot by gender"),
        selected = "Scatterplot"
      )
    ),

    mainPanel(
      tabsetPanel(
        tabPanel("Plot", plotOutput("main_plot")),
        tabPanel("Summary", verbatimTextOutput("summary_text")),
        tabPanel("Data", DTOutput("data_table"))
      )
    )
  )
)

server <- function(input, output, session) {

  filtered_data <- reactive({
    dat <- marathon

    if (input$gender != "All") {
      dat <- dat %>% 
        filter(Gender == input$gender)
    }

    dat <- dat %>% 
      filter(
        Age >= input$age_range[1],
        Age <= input$age_range[2]
      )

    dat <- dat %>% 
      filter(
        WeeklyMiles >= input$miles_range[1],
        WeeklyMiles <= input$miles_range[2]
      )

    dat
  })

  output$main_plot <- renderPlot({
    dat <- filtered_data()   # always use the reactive data

    if (nrow(dat) == 0) {
      plot.new()
      title("No data available with current filters.\nTry widening your age or miles range.")
      return()
    }

    if (input$plot_type == "Scatterplot") {

      p <- ggplot(dat, aes(x = .data[[input$xvar]], y = .data[[input$yvar]])) +
        theme_minimal() +
        labs(x = input$xvar, y = input$yvar)
      if (input$color_by == "None") {
        p + geom_point(color = "#007771", alpha = 0.8)
      } else {
        p + geom_point(aes(color = .data[[input$color_by]]), alpha = 0.8)
      }

    } else if (input$plot_type == "Histogram of finish time") {

      ggplot(dat, aes(x = FinishTimeMin)) +
        geom_histogram(bins = 20) +
        labs(x = "Finish time (minutes)", y = "Count") +
        theme_minimal()

    } else {  # "Boxplot by gender"

      ggplot(dat, aes(x = Gender, y = FinishTimeMin, fill = Gender)) +
        geom_boxplot() +
        labs(x = "Gender", y = "Finish time (minutes)") +
        theme_minimal() +
        theme(legend.position = "none")
    }
  })

  output$summary_text <- renderPrint({
    dat <- filtered_data()

    cat("Number of runners in filtered data:", nrow(dat), "\n\n")
    cat("Summary of finish time (minutes):\n")
    print(summary(dat$FinishTimeMin))
    cat("\nSummary of pace (min/mile):\n")
    print(summary(dat$PaceMinPerMile))
  })

  output$data_table <- renderDT({
    dat <- filtered_data()
    dat
  })
}

shinyApp(ui = ui, server = server)
