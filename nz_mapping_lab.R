library(leaflet)
library(tidyverse)
library(leaflet.extras)

######################################
#NZ Map#
nz_map <- leaflet() %>%
  addTiles() %>%
  setView(lng = 174.8860, lat = -40.9006, zoom = 5)

nz_map

##########################################
#Major Citys with Markers#

nz_pop <- data.frame(
  city = c("Auckland", "Wellington", "Christchurch","Tauranga","Dunedin", "Invercargill"),
  lat = c(-36.8485, -41.2866, -43.5321, -37.6878, -45.8788, -46.4132),
  lng = c(174.7633, 174.7772, 172.6362, 176.1651, 170.5028, 168.3538),
  population = c(1530500, 2099000, 412000, 155000, 130000, 56000)
)


nz_map_pop <- leaflet(nz_pop) %>%
  addProviderTiles(providers$Stadia.AlidadeSmooth) %>%
  setView(lng = 174.8860, lat = -40.9006, zoom = 5) %>%
  addMarkers(~lng, ~lat, popup = ~paste(city, "<br>Population:", population))

nz_map_pop

###############################
#Heat Map#

nz_map_heat <- leaflet(nz_pop) %>%
  addProviderTiles("CartoDB.Positron") %>%  # clean background
  setView(lng = 174.8860, lat = -40.9006, zoom = 5) %>%
  addHeatmap(
    lng = ~lng,
    lat = ~lat,
    intensity = population,
    blur = 20,
    radius = 15,

  )

nz_map_heat
##############################
#Choropleth Map#

library(sf)        
library(ggplot2)   
library(dplyr)     
library(viridis)

#Simple black and white plot#
nz_regions <- st_read("nz_ta.geojson")
ggplot(nz_regions) +
  geom_sf() +
  theme_void()
nz_p

#loading in data#
nz_population <- read.csv("nz_territory_2016_population.csv")
head(nz_population)
names(nz_population) <- c("territory", "population", "pop_change_num", "pop_change_percent")

ss
#merging data#
nz_map_data <- nz_regions %>%
  left_join(nz_population, by = c("TA2016_NAM" = "territory"))  

#basic choropleth
ggplot(nz_map_data) +
  geom_sf(aes(fill = population)) +
  theme_void()






