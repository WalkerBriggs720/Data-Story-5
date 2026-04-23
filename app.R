## Data-Story-5

setwd(dirname(rstudioapi::getActiveDocumentContext()$path))
library(shiny)
library(lubridate)
library(DT)

log_line <- function(newdata, filename = 'app_data.csv'){
  (dt <- Sys.time() %>% round %>% as.character)
  (newline <- c(dt, newdata) %>% paste(collapse=',') %>% paste0('\n'))
  cat(newline, file=filename, append=TRUE)
  print('Data stored!')
}

###########################################################
##########################################################

ui <- fluidPage(
  titlePanel(h4("Wildlife seen in 1 hour sitting in Manigault Park (Briggs)")),
  br(),
  fluidRow(
    # Example input: manual text entry
    column(4, textInput('text',
                        label='Type of Animal',
                        value='type here',
                        width = '95%')),
   
    
    # Example input: toggling between options
    column(4, radioButtons('radio',
                           label='Toggle here',
                           choices = c('Squirrel', 'Dog', 'Bird', 'Flying Insect', 'Crawling Insect'),
                           inline = TRUE,
                           width='95%'))),
  br(),
  br(),
  fluidRow(column(2),
           # Save button!
           column(8, actionButton('save',
                                  h2('Save!'),
                                  width='100%')),
           column(2)),
  br(),
  br(),
  fluidRow(column(3, actionButton('Bird',
                                  h3('Bird'),
                                  width='100%'))),
  
  br(),
  br(),
  fluidRow(column(3, actionButton('Flying Insect',
                                  h3('Flying Insect'),
                                  width='100%'))),
  
  br(),
  br(),
  fluidRow(column(3, actionButton('Crawling Insect',
                                  h3('Crawling Insect'),
                                  width='125%'))),
  
  br(),
  br(),
  fluidRow(column(3, actionButton('Dog',
                                  h3('Dog'),
                                  width='100%'))),
  
  br(),
  br(),
  fluidRow(column(3, actionButton('Squirrel',
                                  h3('Squirrel'),
                                  width='100%')))
)

###########################################################
###########################################################

server <- function(input, output) {
  
  # Save button ================================================================
  observeEvent(input$save, {
    newdata <- c(input$text, input$select, input$radio)
    log_line(newdata)
    showNotification("Save successful!")
  })
  
  ################################################################
  ################################################################
  
  # Bird button 
  observeEvent(input$cardinal, {
    newdata <- c(input$text, input$select, 'Bird')
    log_line(newdata)
    showNotification("Save successful!")
  })
  
}

# Flying Insect button 
observeEvent(input$FlyingInsect, {
  newdata <- c(input$text, input$select, 'Flying Insect')
  log_line(newdata)
  showNotification("Save successful!")
})

# Crawling Insect button 
observeEvent(input$CrawlingInsect, {
  newdata <- c(input$text, input$select, 'Crawling Insect')
  log_line(newdata)
  showNotification("Save successful!")
})

# Dog button 
observeEvent(input$dog, {
  newdata <- c(input$text, input$select, 'Dog')
  log_line(newdata)
  showNotification("Save successful!")
})

# Squirrel button 
observeEvent(input$squirrel, {
  newdata <- c(input$text, input$select, 'Squirrel')
  log_line(newdata)
  showNotification("Save successful!")
})
################################################################################
################################################################################

shinyApp(ui, server)

