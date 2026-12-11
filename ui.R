#UI FOR SOILD WASTE SHINY DASHBOARD==============================================================================
#THEME ----------------------------------------------------------------------------------------------------------
TOTA_theme <- create_theme( #Set colours
  adminlte_color(
    light_blue = "#004B55",
    yellow = "#BCB49E",
    orange = "#F6BC1A",
    teal = "#76ACA9",
    fuchsia = "#D11B4A"
  )
)

#FOOTER ---------------------------------------------------------------------------------------------------------
footer_TOTA <- tags$footer( 
  tags$style(HTML("
    @media (max-width: 600px) {
      #footer-logo img {
        min-width: 60px;
      }
      #footer-text p {
        font-size: 12px !important;
      }
      #footer-credit p {
        font-size: 11px !important;
      }
    }
  ")),
  div(
    div(
      tags$img(
        src = "side_bar_logo.png",
        width = "80%",
        style = "display: block; margin: 0 auto;"
      ),
      id = "footer-logo",
      style = "width: 15%; display: flex; align-items: center; justify-content: center;"
    ),
    
    div(
      p("Thompson Okanagan Tourism Association",
        style = "font-weight: bold; margin-bottom: 5px;"
      ),
      
      tags$a(
        "www.totabc.org",
        href = "https://www.totabc.org/",
        target = "_blank",
        style ="color: white;"
      ),
      
      p("2280-D Leckie Road, Kelowna,",
        style = "margin-bottom: 2px;"
      ),
      
      p("British Columbia, V1X 6G6",
        style = "margin-bottom: 0;"
      ),
      
      id = "footer-text",
      style = "width: 60%; color: white; display: flex; flex-direction: column; justify-content: center; padding-left: 5%;"
    ),
    
    div(
      tags$p(
        tags$a(
          "Created by Alexis Samp",
          href = "https://ca.linkedin.com/in/alexis-samp-b89678342",
          target = "_blank",
          style ="color: white;"
        ),
        style = "color: white; width: 100%; font-size: 14px; text-align: center; text-decoration: underline;"
      ),
      id = "footer-credit"
    ),
    style = "width: 100%; background-color: #004B55; display: flex; align-items: center; padding: 20px 5%; box-sizing: border-box; color: white;"
  ),
  style = "position: relative; bottom: 0; left: 0; width: 100%; z-index: 9999;"
)

#HEADER -----------------------------------------------------------------------------------------------------------
ui <- dashboardPage(
  dashboardHeader(
    title = "Solid Waste Dashboard",
    tags$li(
      class = "dropdown",
      tags$a(
        href = "https://tota-insto-hub.share.connect.posit.cloud/",
        icon("globe"),
        " TOTA INSTO HUB",
        style = "
        color: white;
        font-size: 18px;
        padding: 15px;
        text-decoration: underline;",
      )
    )             
  ),
#SIDE BAR / NAV ---------------------------------------------------------------------------------------------------
  dashboardSidebar(
    sidebarMenu(
      id = "tabs",
      menuItem("Overview", tabName = "overview", icon = icon("readme")),
      menuItem("Disposal Rates", tabName = "disposal_rates", icon = icon("trash-can")),
      menuItem("Organic Waste", tabName = "organic", icon = icon("carrot")),
      menuItem("Back to Hub", tabName = NULL, icon = icon("globe"), href = "https://tota-insto-hub.share.connect.posit.cloud/", newtab = FALSE)
    ),
    
    tags$img(
      src = "side_bar_logo.png",
      width = "85%",
      style = "display: block; margin: 0 auto; padding-top: 40px;"
    ),
    
    tags$img(
      src = "UN_side_bar_logo.png",
      width = "85%",
      style = "display: block; margin: 0 auto; padding-top: 40px;"
    )
  ),

#OVERVIEW TAB----------------------------------------------------------------------------------------------------
  dashboardBody(
    tags$style(HTML("
          @media (min-width: 601px) and (max-width: 1100px) {
            .tablet .col-sm-4 {
              width: 100% !important;
              max-width: 100% !important;}
              
            .tablet .col-sm-3 {
              width: 100% !important;
              max-width: 100% !important;}
                    
          }")),
    
    use_theme(TOTA_theme),
    
    tabItems(
      
      tabItem(
        tabName = "overview",
        
        tags$img(
          src = "banner.png",
          width = "100%",
          style = "position: relative;"
        ),
        p("Destination BC/Andrew Strain"),
        
        fluidRow(
          width = "100%",
          
          column(
            width = 12,
            h2("About this Dashboard"),
            p("Solid waste management is an important component of destination sustainability. 
              Tourism contributes to waste generation through accommodations, restaurants, retail,
              recreation and other tourism-related activities. The purpose of this dashboard is to 
              support TOTA's soild waste management reporting for the ",
              tags$a(
                href = "https://www.untourism.int/observatories/thompson-okanagan",
                "UN Tourism International Network of Sustainable Tourism Observatories (INSTO)",
                target = "_blank",
                style = "color: #76ACA9; text-decoration: underline;"
              ),
              " and contribute to ongoing efforts to better understand the relationship between
               solid waste and tourism in the Thompson Okanagan Region."),
            br(),
            style = "font-size: 18px;"
          ),
          
          column(
            tags$head(tags$style(
              HTML(
                ".explore-link {
                    display: block;
                    font-size: 18px;
                    font-weight: 600;
                    margin-top: 10px;
                    margin-bottom: 10px;
                    color: #004B55;
                    text-decoration: none;
               }
               .explore-link:hover {
                  text-decoration: underline;
                  cursor: pointer;
               }"
              )
            )),
            
            width = 6,
            h2("What is Solid Waste Management?"),
            
            p("Solid waste management refers to the process of collecting and disposing of garbage, recyclables, and organic materials. 
            Waste generation is influenced not only by population, but also by tourists. Solid waste management is also an environmental service, 
            as it helps safely manage waste that would otherwise pollute the land and water around us. Waste can be managed by landfills, incineration, 
            recycling, or repurposing organic materials. Effective waste management helps reduce the environmental impacts of waste while supporting 
            cleaner and healthier communities."),
            br(),
            
            h2("What Can Be Explored?"),
            
            actionLink(
              "disposal_rates_link",
              strong("Disposal Rates - How much waste is being disposed?"),
              class = "explore-link"
            ),
            p("Explore disposal rates and total waste. View changes over the years and compare to B.C. as a whole."),
            
            actionLink(
              "organic_link",
              strong("Organic Waste - What compost facilities exist and what do they accept?"),
              class = "explore-link"
            ),
            p("View compost production facilities throughout the Thompson Okanagan and the accepted organic materials."),
            br()
          ),
          
          column(
            width = 6,
            tags$img(
              src = "region_map_bg.png",
              width = "70%",
              style = "display: block; margin: 0 auto;"
            ),
            p("The scope of the dashboard is the Thompson Okanagan Tourism Region,", br(), "British Columbia, Canada", style = "text-align: center; font-size: 14px;"),
          ),
          
          tags$style(
            HTML(
              ".explore-link {
                  color: #42817A;
                  font-size: 20px;
                  font-weight: bold;
                  text-decoration: none;
              }

              .explore-link:hover {
                  text-decoration: underline;
              }"
            )
          ),
          style = "width: 100%; padding: 20px; font-size: 18px;"
        )
      ), 

#DISPOSAL RATES TAB ---------------------------------------------------------------------------------------------      
      tabItem(
        tabName = "disposal_rates",
        
        tags$style(HTML("
          @media (max-width: 600px) {
            #MunicipalWasteMap { height: 350px !important; }
            #DisposalRateBarPlot { height: 350px !important; }
            #HistoricalBarPlot { height: 350px !important;}
          }"
        )),
        
        fluidRow(
          box(
            title = "Disposal Rates - How much waste is being disposed?",
            solidHeader = TRUE,
            width = 12,
            p("The data below focuses on municipal solid waste disposal across the Thompson Okanagan Tourism Region, 
              represented by the regional districts that make up the area: Thompson-Nicola, 
              North Okanagan, Central Okanagan, Okanagan-Similkameen, Columbia-Shuswap, Kootenay Boundary, and Fraser-Fort George."),
            p("The regional districts make up an area greater than the Thompson Okangan Tourism Region,
               therefore the amount of waste disposed is overestimated."),
            p(paste0(format(BC_total_recent, big.mark = ","), " tonnes of municipal solid waste was disposed if in B.C.", " in ", max(df_municipal_waste_disposed_TO$Year),
                     ". The Thompson Okanagan Tourism Region disposed of approximately ", format(TO_total_recent, big.mark = ","), " tonnes, contributing ", 
                     round((TO_total_recent/BC_total_recent) * 100, digits = 2), "%"), " to B.C. total waste disposed."),
            style = "font-size: 18px;"
          ),
          
          infoBox(
            title = "",
            width = 6,
            color = "light-blue",
            icon = icon("filter"),
            value = div(
              selectInput(
                "year",
                "Select Year:",
                choices = sort(unique(df_municipal_waste_disposed$Year)),
                selected = max(df_municipal_waste_disposed$Year),
              )
            )
          ),
          
          infoBox(
            title = "Data Freshness",
            width = 6,
            color = "light-blue",
            icon = icon("clock-rotate-left"),
            value = textOutput("data_last_updated_WD"),
            subtitle = "Data is updated annually by the B.C. Ministry of Environment and Parks"
          ),
          
          div(
            class = "tablet",
            valueBoxOutput("TotalWasteRecentYear", width = 3),
            valueBoxOutput("TotalBCtoTO", width = 3),
            valueBoxOutput("YoY", width = 3),
            valueBoxOutput("WastePerCapita", width = 3)
          ),

          box(
            title = "Select a Region",
            solidHeader = TRUE,
            width = 6,
            leafletOutput("MunicipalWasteMap", height = 500)
          ),
          
          box(
            title = "Which Region has the Highest Disposal Rate?",
            subtitle = "Put bar chart here",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("DisposalRateBarPlot", height = 500)
          ),
          
          box(
            title = paste0(
              "Disposal Rates ",
              " (",
              min(df_municipal_waste_disposed_TO$Year, na.rm = TRUE),
              "-",
              max(df_municipal_waste_disposed_TO$Year, na.rm = TRUE),
              ")"
            ),
            
            solidHeader = TRUE,
            width = 12,
            selectInput(
              "region",
              "Select Region:",
              choices = c(
                "All Regions",
                "Central Okanagan",
                "North Okanagan",
                "Okanagan-Similkameen",
                "Thompson-Nicola",
                "Columbia-Shuswap",
                "Kootenay Boundary",
                "Fraser-Fort George"
              ),
              selected = "All Regions",
              width = "250"
            ),
            plotOutput("HistoricalBarPlot", height = 500)
          ),
          
          uiOutput("RegionTableBox"),
          
          box(
            title = "About the Data",
            solidHeader = TRUE,
            width = 6,
            p("This dashboard uses municipal solid waste disposal data published by Environmental Reporting BC. 
              The dataset provides estimated annual municipal solid waste disposal amounts for British Columbia’s 
              regional districts and is reported as both total waste disposed and kilograms per person. Data is 
              provided primarily by regional districts, with population estimates sourced from BC Stats."),
            h4("What is included?"),
            p("The disposal rate includes waste from residential, institutional, commercial, and light industrial 
              sources, as well as construction, renovation, and demolition activities. It does not include hazardous, 
              biomedical, agricultural, heavy industrial waste, motor vehicles or components, contaminated soil, 
              or materials that are reused or recycled."),
            h4("Interpreting the data"),
            p("Differences in disposal rates between regions can be influenced by population density, economic activity,
              tourism, access to recycling, waste-management infrastructure, and other
              regional factors. Historical data should also be interpreted with caution because collection methods have 
              changed over time. The Province notes that data from 2012 onward were collected using the same methodology,
              making this period more appropriate for assessing trends. Where data is unavailable, a verifiable estimate was not available."),
            p("For more details: ",
              tags$a(
                href = "https://www.env.gov.bc.ca/soe/indicators/sustainability/municipal-solid-waste.html",
                tags$button(
                  type = "button",
                  "Environmental Reporting BC"
                )
              )
            ),
          ),
          
          box(
            title = "References",
            solidHeader = TRUE,
            width = 12,
            p("Data source: Province of British Columbia. BC Municipal Solid Waste Disposal Rates. 
              Retrieved from https://catalogue.data.gov.bc.ca/dataset/bc-municipal-solid-waste-disposal-rates "),
            p("Data source: Province of British Columbia. BC Tourism Regions. 
              Retrieved from https://catalogue.data.gov.bc.ca/dataset/bc-tourism-regions"),
            p("Environmental Reporting BC. Municipal Solid Waste Disposal in B.C. State of Environment 
              Reporting, Ministry of Environment and Parks, British Columbia, Canada."),
            
          )
        )
      ),
      
#ORGANIC WASTE TAB ----------------------------------------------------------------------------------------------
      tabItem(
        tabName = "organic",
        
        tags$style(HTML("
          @media (max-width: 600px) {
            #OrganicsAcceptedPlot { height: 350px !important; }
          }"
        )),
        
        fluidRow(
          box(
            title = "Organic Waste - What compost facilities exist and what do they accept?",
            p("This data provides an overview of facilities that receive and manage organic waste across the Thompson Okanagan Tourism Region. 
              This includes facility locations, the organic materials they accept and do not accept, and facility capacities.
              Facilities that accept food, brewery, and winery waste contributes to solid waste management for tourism-related activities such 
              as eating out at restaurants and visiting breweries and wineries."),
            solidHeader = TRUE,
            width = 12,
            style = "font-size: 18px;"
          ),
          
          infoBox(
            title = "Data Freshness",
            width = 6,
            color = "light-blue",
            icon = icon("clock-rotate-left"),
            value = paste0("Last Modified: ", format(df_OW_lastModified$`data$lastModified`, "%B %d, %Y")),
            subtitle = "Updated by the Province of British Columbia."
          ),
          
          infoBox(
            title = "Info",
            width = 6,
            color = "light-blue",
            icon = icon("circle-info"),
            value = p("The eligible organic material catagories are based on the ",
                      tags$a(
                        href = "https://www.bclaws.gov.bc.ca/civix/document/id/complete/statreg/18_2002",
                        "Organic Matter Recycling Regulation (OMRR)",
                        target = "_blank",
                        style ="color: #76ACA9; text-decoration: underline;"
                      ),
                      " defined under Schedule 12, Organic Matter Suitable for Composting. A facility doesn't necessarily accept every material on that list.",
                      style = "font-size: 14px; font-weight: normal;"),
          ),
          
          div(
            class = "tablet",
            valueBoxOutput("NumActive", width = 4),
            valueBoxOutput("PrecentFoodWaste", width = 4),
            valueBoxOutput("PrecentBreweryWaste", width = 4)
          ),

          box(
            title = "Active Compost Facilities",
            solidHeader = TRUE,
            width = 6,
            leafletOutput("OrganicWasteMap", height = 500),
            uiOutput("DynamicTableBox")
          ),
          
          box(
            title = "Number of Facilities Accepting Each Organic Material",
            solidHeader = TRUE,
            width = 6,
            plotlyOutput("OrganicsAcceptedPlot", height = 539),
            subtitle = ""
          ),

          box(
            title = "References",
            solidHeader = TRUE,
            width = 12,
            p("Data source: Province of British Columbia. Organic Matter Recycling Regulation. Retrieved from https://organicsinfo.gov.bc.ca/api/omrr" ),
            p("Organics Info. Province of British Columbia. https://organicsinfo.gov.bc.ca/"),
            p("Organic Matter Recycling Regulation. Environmental Management Act and Public Health Act. https://www.bclaws.gov.bc.ca/civix/document/id/complete/statreg/18_2002")
          )
        )
      )
    ),
    footer_TOTA
  )
)