library(shiny)

ui <- function(req) {
  query <- parseQueryString(req$QUERY_STRING)
  lab <- query$lab
  if (is.null(lab) || lab == "") {
    lab <- "lab1part1.Rmd"
  }
  # Security check: only allow .Rmd files in the repo
  if (!grepl("^[A-Za-z0-9_/-]+\\.Rmd$", lab) || !file.exists(lab)) {
    return(fluidPage(h3("Lab not found:"), p(lab)))
  }
  rmarkdown::run(lab, shiny_args = list(launch.browser = FALSE))
}

shinyApp(ui = ui, server = function(input, output, session) {})
