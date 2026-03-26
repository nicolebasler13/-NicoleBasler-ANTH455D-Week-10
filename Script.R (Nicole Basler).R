if( !("installr" %in% installed.packages()) ){install.packages("installr")}
installr::updateR(TRUE)
# this is just apart of the set up of the assignment to check updates in R.
install.packages("tidyverse")
install.packages("here")
#the packages I will need to complete this report.
library(readr)
SAFI_clean <- read_csv("SAFI_clean.csv")
View(SAFI_clean)
#Just added the file after downloading it off of the website.
getwd()
.rproj
setwd('my/path')
#functions above to organize your data
dir.create("data")
dir.create("data_output")
dir.create("fig_output")
#this is just to create files and also help organize them
download.file(
  "https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/SAFI_clean.csv",
  "data/SAFI_clean.csv", mode = "wb"
)
#another file
#use "CTRL+ENTER" to save so much more time while making code.
# use "CTRL + L" To erase or clean your workspace in the console.
# go back to the cheat sheet in the website to play with more commands later or just to refer what I can use.
#use CRTL + 1" and "CRTL + 2" to navigate inbetween panes.
# the "ESC" command will cancel a demand.
intsalled.packages() # use for navigation for packages
# skip this step because i have already installed both packages previously.
3 + 5
#just math trying it out
12 / 7
area_hectares <- 1.0
# just added a value
# <- assingment operator funct
x <- 3
#made another value
# = or == for other data types
#"ALT + -" makes <- 
#lintr is a good package to check your work
area_hectares <- 1.0    # doesn't print anything
(area_hectares <- 1.0)  # putting parenthesis around the call prints the value of `area_hectares`
area_hectares         # and so does typing the name of the object
2.47 * area_hectares # asginment to a new Value
area_hectares <- 2.5 # the name change
area_acres <- 2.47 * area_hectares # reassignment 
area_hectares <- 50 
area_hectares <- 1.0      # land area in hectares
area_acres <- area_hectares * 2.47  # convert to acres
area_acres        # print land area in acres.
# "CRTL + SHIFT + C" only want to commemnt and also to copy.
r_length <- 2.5
r_width <- 3.2
r_area <- r_length * r_width
# change values
r_length <- 7.0
r_width <- 6.5
# value area not changed
r_area
# starting on functions
# b <-  sqrt(a) practice function
round(3.14159)
#?round use this for confusion
args(round)
?round
round(3.14159, digits = 2)
# use this function by digits
#or use
round(3.14159, 2)
# same exact thing less typing
round(digits = 2, x = 3.1459)
# this is just a different version of the previous function.
# functions similar to round are as.integer
# now I am on Vectors and data types
hh_members <- c(3, 7, 10, 6)
hh_members
# these functions help to create a vector for data
respondent_wall_type <- c("muddaub", "burntbricks", "sunbricks")
respondent_wall_type
# this function is for a different vector created
length(hh_members)
#this function just tells me how many elements are in this vector
length(respondent_wall_type)
# same as the one above
typeof(hh_members)
#This function just shows the type of the object
typeof(respondent_wall_type)
# same as above
str(hh_members)
# this function shows the object structure and the elements of an object. 
#also useful for work with large and complicated objects.
str(respondent_wall_type)
# also ues the "c()" function
# also same function as above.
possessions <- c("bicycle", "radio", "television")
possessions <- c(possessions, "mobile_phone") # add to the end of the vector
possessions <- c("car", possessions) # add to the beginning of the vector
possessions
# These functions are to add more elements to vectors already made. 
# also refer to the 6 main atomic vector types. the basic building blocks
# Challenge below
typeof(character(),numeric())
# I dont know how they did that but R is supposed to convert the as the same type.
# challange continued
num_char <- c(1, 2, 3, "a")
num_logical <- c(1, 2, 3, TRUE)
char_logical <- c("a", "b", "c", TRUE)
tricky <- c(1, 2, 3, "4")
# what happens with this string of code is that r will try to convert the contents of the vectors to find the or any "common denomniator" that will not lose any info.
# challange continued
num_logical <- c(1, 2, 3, TRUE)
char_logical <- c("a", "b", "c", TRUE)
combined_logical <- c(num_logical, char_logical)
# the amount of values that are combined is only one because from the prevouis combined data sets there are no memory of them.
#Subsetting Vectors
respondent_wall_type <- c("muddaub", "burntbricks", "sunbricks")
respondent_wall_type[2]
#this just creates an index of a vector or placement of values in a vector
respondent_wall_type[c(3, 2)]
#this is a repeat making an index with more elements.
more_respondent_wall_type <- respondent_wall_type[c(1, 2, 3, 2, 1, 3)]
more_respondent_wall_type
#this shows just how r thinks and how are is simpler because it is more simlar how humans think rather than computers
# condtional subsetting 
hh_members <- c(3, 7, 10, 6)
hh_members[c(TRUE, FALSE, TRUE, TRUE)]
#this fuction will only pick out elemnets with the same index  while the "FALSE" funct will not.
hh_members > 5    # will return logicals with TRUE for the indices that meet the condition
#This function is only needed when you need to pick out speific values and the comment below explains something similar.
## so we can use this to select only the values above 5
hh_members[hh_members > 5]
#shows the selcected values
hh_members[hh_members < 4 | hh_members > 7]
#only shows specific elements that are needed to be shown
hh_members[hh_members >= 4 & hh_members <= 7]
#this is just a test to calculate numerical equality
possessions <- c("car", "bicycle", "radio", "television", "mobile_phone")
possessions[possessions == "car" | possessions == "bicycle"] # returns both car and bicycle
#this was used to test the equality to multiple values 
# the function %in% will allow to test any of the elements in a search vector.(only on the right hand side)
possessions %in% c("car", "bicycle")
#the output is the same length of the search vector that will appear in the target vector
possessions[possessions %in% c("car", "bicycle", "motorcycle", "truck", "boat", "bus")]
#same as above
#Missing data 
rooms <- c(2, 1, 1, NA, 7)
mean(rooms)
#this just shows an example of missing data in a vector or a data set
# use the na.rm=TRUE argument to calculate a result while ignoring any missing values.
max(rooms)
#shows the missing values more
mean(rooms, na.rm = TRUE)
#use of the na.rm = TRUE function to ignore NA Values in a data set.
max(rooms, na.rm = TRUE)
#
## Extract those elements which are not missing values.
## The ! character is also called the NOT operator
rooms[!is.na(rooms)]
#
## Count the number of missing values.
## The output of is.na() is a logical vector (TRUE/FALSE equivalent to 1/0) so the sum() function here is effectively counting
sum(is.na(rooms))
#
## Returns the object with incomplete cases removed. The returned object is an atomic vector of type `"numeric"` (or `"double"`).
na.omit(rooms)
#same thing as previous function
# note I might want to become more familiar with the functions Is.na(), na.omit(), and complete.cases() 
?is.na
?na.omit
?complete.cases
## Extract those elements which are complete cases. The returned object is an atomic vector of type `"numeric"` (or `"double"`).
rooms[complete.cases(rooms)]
#complete cases example
## Count the number of missing values.
## The output of is.na() is a logical vector (TRUE/FALSE equivalent to 1/0) so the sum() function here is effectively counting
sum(is.na(rooms))
#is na example
## Returns the object with incomplete cases removed. The returned object is an atomic vector of type `"numeric"` (or `"double"`).
na.omit(rooms)
#na omit example
#Challenge
rooms <- c(1, 2, 1, 1, NA, 3, 1, 3, 2, 1, 1, 8, 3, 1, NA, 1)
rooms_no_na <- rooms[!is.na(rooms)]
rooms_no_na <- na.omit(rooms)
#same funct done in diffrent ways of coding
median(rooms, na.rm = TRUE)
#caluctaed the mean without the NA Values
rooms_above_2 <- rooms_no_na[rooms_no_na > 2]
length(rooms_above_2)
#counted a certia values and how manny times it had popped up in the data set.
#Starting with data
# refer to the website to understand the subset that I will be using.
#(data/SAFI_clean.csv)
#use read.csv function to load data
library(tidyverse) #use just to load packages.
#filter() and  lag() functions are resurrects in R but modified in the tidy package dyplr version
# conflicted :: conflict_scout() shows us any functions that are conflicted 
# conflict_prefer("function", "package_perfected") allows to choose the default function we want from now on.
# stats::filter() will call the function at any time directly from the package that is wanted.
# the setwd() function is depending on the way you might order your files on my computer
# just pulling the packages now to get started.
library(tidyverse)
library(here)

interviews <- read_csv(
  here("data", "SAFI_clean.csv"), 
  na = "NULL")
#This is just for pulling up the file that I need to do this assignment.
interviews
## Try also
## view(interviews)
## head(interviews)
#this function just pulls up the code to make a table in your console
class(interviews)
#this just pulls up classes to explain what the data set is.
#Inspecting data frames
#Subsetting data frames
## first element in the first column of the tibble
interviews[1, 1]
#This just shows a table of the first collums of a speifc variable.
## first element in the 6th column of the tibble 
interviews[1, 6]
#this just shows more of a piece of data from the varible to show what sort of wall that is there too.
## first column of the tibble (as a vector)
interviews[[1]]
## first column of the tibble
interviews[1]
## first three elements in the 7th column of the tibble
interviews[1:3, 7]
## the 3rd row of the tibble
interviews[3, ]#
## equivalent to head_interviews <- head(interviews)
head_interviews <- interviews[1:6, ]
#this just creates a smaller table out of the data set
interviews[, -1]          # The whole tibble, except the first column
#this just takes out unnecessary columns in your data set.
interviews[-c(7:131), ]   # Equivalent to head(interviews)
interviews["village"]       # Result is a tibble

interviews[, "village"]     # Result is a tibble

interviews[["village"]]     # Result is a vector

interviews$village          # Result is a vector
# just makes tibbles.
#Challange
#this one foucpues on one row wich is the first 
interviews_100 <- interviews[100, ]
# Saving `n_rows` to improve readability and reduce duplication
n_rows <- nrow(interviews)
interviews_last <- interviews[n_rows, ]
interviews_middle <- interviews[median(1:n_rows), ]
interviews_head <- interviews[-(7:n_rows), ]
#whats going on in this is taking apart rows and columns to foccous one specific things one may want in your data while cleaning it.
#Factors
respondent_floor_type <- factor(c("earth", "cement", "cement", "earth"))

levels(respondent_floor_type)
nlevels(respondent_floor_type)
respondent_floor_type # current order
respondent_floor_type <- factor(respondent_floor_type, 
                                levels = c("earth", "cement"))

respondent_floor_type # after re-ordering

levels(respondent_floor_type)
respondent_floor_type <- fct_recode(respondent_floor_type, brick = "cement")

## as an alternative, we could change the "cement" level directly using the
## levels() function, but we have to remember that "cement" is the second level
# levels(respondent_floor_type)[2] <- "brick"

levels(respondent_floor_type)

respondent_floor_type

respondent_floor_type_ordered <- factor(respondent_floor_type, 
                                        ordered = TRUE)

respondent_floor_type_ordered # after setting as ordered factor

#Converting Factors

as.character(respondent_floor_type)

year_fct <- factor(c(1990, 1983, 1977, 1998, 1990))

as.numeric(year_fct)                     # Wrong! And there is no warning...

as.numeric(as.character(year_fct))       # Works...

as.numeric(levels(year_fct))[year_fct]   # The recommended way.

#Remaining Factors 

## create a vector from the data frame column "memb_assoc"
memb_assoc <- interviews$memb_assoc

## convert it into a factor
memb_assoc <- as.factor(memb_assoc)

## let's see what it looks like
memb_assoc

## bar plot of the number of interview respondents who were
## members of irrigation association:
plot(memb_assoc)

## Let's recreate the vector from the data frame column "memb_assoc"
memb_assoc <- interviews$memb_assoc

## replace the missing data with "undetermined"
memb_assoc[is.na(memb_assoc)] <- "undetermined"

## convert it into a factor
memb_assoc <- as.factor(memb_assoc)

## let's see what it looks like
memb_assoc

## bar plot of the number of interview respondents who were
## members of irrigation association:
plot(memb_assoc)

#Challange
## Rename levels.
memb_assoc <- fct_recode(memb_assoc, No = "no",
                         Undetermined = "undetermined", Yes = "yes")
## Reorder levels. Note we need to use the new level names.
memb_assoc <- factor(memb_assoc, levels = c("No", "Yes", "Undetermined"))
plot(memb_assoc)

#Formatting dates
str(interviews)

library(lubridate)

dates <- interviews$interview_date
str(dates)

interviews$day <- day(dates)
interviews$month <- month(dates)
interviews$year <- year(dates)
interviews

char_dates <- c("7/31/2012", "8/9/2014", "4/30/2016")
str(char_dates)

as_date(char_dates, format = "%m/%d/%Y")

as_date(char_dates, format = "%m/%d/%y")

as_date(char_dates, format = "%d/%m/%y")

mdy(char_dates)

#Data Wrangling with Dyplr
# Learning in dyplr
## load the tidyverse
library(tidyverse)
library(here)

interviews <- read_csv(here("data", "SAFI_clean.csv"), na = "NULL")

## inspect the data
interviews

## preview the data
# view(interviews)
# to select columns throughout the dataframe
select(interviews, village, no_membrs, months_lack_food)
# to do the same thing with subsetting
interviews[c("village","no_membrs","months_lack_food")]
# to select a series of connected columns
select(interviews, village:respondent_wall_type)

# filters observations where village name is "Chirodzo"
filter(interviews, village == "Chirodzo")


# filters observations with "and" operator (comma)
# output dataframe satisfies ALL specified conditions
filter(interviews, village == "Chirodzo",
       rooms > 1,
       no_meals > 2)

# filters observations with "&" logical operator
# output dataframe satisfies ALL specified conditions
filter(interviews, village == "Chirodzo" &
         rooms > 1 &
         no_meals > 2)

# filters observations with "|" logical operator
# output dataframe satisfies AT LEAST ONE of the specified conditions
filter(interviews, village == "Chirodzo" | village == "Ruaca")

#Pipes

interviews2 <- filter(interviews, village == "Chirodzo")
interviews_ch <- select(interviews2, village:respondent_wall_type)

interviews_ch <- select(filter(interviews, village == "Chirodzo"),
                        village:respondent_wall_type)


# the following example is run using magrittr pipe but the output will be same with the native pipe
interviews %>%
  filter(village == "Chirodzo") %>%
  select(village:respondent_wall_type)

#interviews |>
#   filter(village == "Chirodzo") |>
#   select(village:respondent_wall_type)

interviews_ch <- interviews %>%
  filter(village == "Chirodzo") %>%
  select(village:respondent_wall_type)

interviews_ch

#Challenge
interviews %>%
  filter(memb_assoc == "yes") %>%
  select(affect_conflicts, liv_count, no_meals)

#Mutate

interviews %>%
  mutate(people_per_room = no_membrs / rooms)

interviews %>%
  filter(!is.na(memb_assoc)) %>%
  mutate(people_per_room = no_membrs / rooms)


#Challenge
interviews_total_meals <- interviews %>%
  mutate(total_meals = no_membrs * no_meals) %>%
  filter(total_meals > 20) %>%
  select(village, total_meals)
#Split-apply-combine data analysis and the summarize() function

#summarize function

interviews %>%
  group_by(village) %>%
  summarize(mean_no_membrs = mean(no_membrs))

interviews %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs))

interviews %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs)) %>%
  ungroup()

interviews %>%
  filter(!is.na(memb_assoc)) %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs))

interviews %>%
  filter(!is.na(memb_assoc)) %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs),
            min_membrs = min(no_membrs))

interviews %>%
  filter(!is.na(memb_assoc)) %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs),
            min_membrs = min(no_membrs)) %>%
  arrange(min_membrs)

interviews %>%
  filter(!is.na(memb_assoc)) %>%
  group_by(village, memb_assoc) %>%
  summarize(mean_no_membrs = mean(no_membrs),
            min_membrs = min(no_membrs)) %>%
  arrange(desc(min_membrs))

#Counting 

interviews %>%
  count(village)

interviews %>%
  count(village, sort = TRUE)

#Challenge
interviews %>%
  count(no_meals)

#Challenge Continued
interviews %>%
  group_by(village) %>%
  summarize(
    mean_no_membrs = mean(no_membrs),
    min_no_membrs = min(no_membrs),
    max_no_membrs = max(no_membrs),
    n = n()
  )

#Challenge Continued
# if not already included, add month, year, and day columns
library(lubridate) # load lubricate if not already loaded
interviews %>%
  mutate(month = month(interview_date),
         day = day(interview_date),
         year = year(interview_date)) %>%
  group_by(year, month) %>%
  summarize(max_no_membrs = max(no_membrs))

#Data Wrangling with tidyr

## load the tidyverse
library(tidyverse)
library(here)

interviews <- read_csv(here("data", "SAFI_clean.csv"), na = "NULL")

## inspect the data
interviews

## preview the data
# view(interviews)

#Reshaping with pivot_wider() and pivot_longer()

interviews %>% 
  select(key_ID) %>% 
  distinct() %>%
  nrow()
interviews %>%
  filter(village == "Chirodzo") %>%
  select(key_ID, village, interview_date, instanceID) %>%
  sample_n(size = 10)


#pivoting wider

interviews_items_owned <- interviews %>%

separate_longer_delim(items_owned, delim = ";") %>%

replace_na(list(items_owned = "no_listed_items")) %>%

mutate(items_owned_logical = TRUE) %>%

group_by(key_ID) %>% 
mutate(number_items = if_else(items_owned == "no_listed_items", 0, n())) %>% 

pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE))

interviews_items_owned <- interviews %>%
  separate_longer_delim(items_owned, delim = ";") %>%
  replace_na(list(items_owned = "no_listed_items")) %>%
  group_by(key_ID) %>%
  mutate(items_owned_logical = TRUE,
         number_items = if_else(items_owned == "no_listed_items", 0, n())) %>%
  pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE))

interviews_items_owned %>%
  filter(bicycle) %>%
  group_by(village) %>%
  count(bicycle)

interviews_items_owned %>%
  group_by(village) %>%
  summarize(mean_items = mean(number_items))

#Challenge
months_lack_food <- interviews %>%
  separate_longer_delim(months_lack_food, delim = ";") %>%
  group_by(key_ID) %>%
  mutate(months_lack_food_logical = TRUE,
         number_months_lack_food = if_else(months_lack_food == "none", 0, n())) %>%
  pivot_wider(names_from = months_lack_food,
              values_from = months_lack_food_logical,
              values_fill = list(months_lack_food_logical = FALSE))

#Pivoting longer

interviews_long <- interviews_items_owned %>%
  pivot_longer(cols = bicycle:car,
               names_to = "items_owned",
               values_to = "items_owned_logical")
#Challenge
interviews_long %>%
  filter(items_owned_logical) %>% 
  group_by(village) %>% 
  count(items_owned)

#Applying what we learned to clean our data

## Plotting data ##
interviews_plotting <- interviews %>%
  ## pivot wider by items_owned
  separate_longer_delim(items_owned, delim = ";") %>%
  replace_na(list(items_owned = "no_listed_items")) %>%
  ## Use of grouped mutate to find number of rows
  group_by(key_ID) %>% 
  mutate(items_owned_logical = TRUE,
         number_items = if_else(items_owned == "no_listed_items", 0, n())) %>% 
  pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE)) %>% 
  ## pivot wider by months_lack_food
  separate_longer_delim(months_lack_food, delim = ";") %>%
  mutate(months_lack_food_logical = TRUE,
         number_months_lack_food = if_else(months_lack_food == "none", 0, n())) %>%
  pivot_wider(names_from = months_lack_food,
              values_from = months_lack_food_logical,
              values_fill = list(months_lack_food_logical = FALSE))

#Exporting data

write_csv(interviews_plotting, file = "data_output/interviews_plotting.csv")

#Data Visualisation with ggplot2

library(tidyverse)

interviews_plotting <- read_csv("data_output/interviews_plotting.csv")

#Option1
interviews_plotting <- read_csv("https://raw.githubusercontent.com/datacarpentry/r-socialsci/main/episodes/data/interviews_plotting.csv")

#Option2
## Can be used to load in data from previous lesson!
interviews_plotting <- interviews %>%
  ## pivot wider by items_owned
  separate_longer_delim(items_owned, delim = ";") %>%
  replace_na(list(items_owned = "no_listed_items")) %>%
  ## Use of grouped mutate to find number of rows
  group_by(key_ID) %>% 
  mutate(items_owned_logical = TRUE,
         number_items = if_else(items_owned == "no_listed_items", 0, n())) %>% 
  pivot_wider(names_from = items_owned,
              values_from = items_owned_logical,
              values_fill = list(items_owned_logical = FALSE)) %>% 
  ## pivot wider by months_lack_food
  separate_longer_delim(months_lack_food, delim = ";") %>%
  mutate(months_lack_food_logical = TRUE,
         number_months_lack_food = if_else(months_lack_food == "none", 0, n())) %>%
  pivot_wider(names_from = months_lack_food,
              values_from = months_lack_food_logical,
              values_fill = list(months_lack_food_logical = FALSE))

#Visualization Options in R

#R Base Plots

plot(interviews_plotting$no_membrs, interviews_plotting$liv_count,
     main = "Base R Scatterplot",
     xlab = "Number of Household Members",
     ylab = "Number of Livestock Owned")

#lattice

library(lattice)

xyplot(liv_count ~ no_membrs | village, data = interviews_plotting,
       main = "Lattice Plot: Livestock Count by Household Members",
       xlab = "Number of Household Members",
       ylab = "Number of Livestock Owned")

#Plotting with ggplot2

#<DATA> %>%
#gplot(aes(<MAPPINGS>)) +
# <GEOM_FUNCTION>()

interviews_plotting %>%
  ggplot()

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items))

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_point()

# Assign plot to a variable
interviews_plot <- interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items))

# Draw the plot as a dot plot
interviews_plot +
  geom_point()

#Call out

## This is the correct syntax for adding layers
interviews_plot +
  geom_point()

## This will not add the new layer and will return an error message
interviews_plot
+ geom_point()

#Building your plots iteratively

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_point()


interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_point(alpha = 0.5)

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_jitter()

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_jitter(alpha = 0.5,
              width = 0.2,
              height = 0.2)

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_jitter(alpha = 0.5,
              color = "blue",
              width = 0.2,
              height = 0.2)

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items)) +
  geom_jitter(aes(color = village), alpha = 0.5, width = 0.2, height = 0.2)

#Call out

interviews_plotting %>%
  ggplot(aes(x = no_membrs, y = number_items, color = village)) +
  geom_count()

#Challenge
interviews_plotting %>%
  ggplot(aes(x = village, y = rooms)) +
  geom_jitter(aes(color = respondent_wall_type),
              alpha = 0.5,
              width = 0.2,
              height = 0.2)

#Box plot

interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type, y = rooms)) +
  geom_boxplot()

interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type, y = rooms)) +
  geom_boxplot(alpha = 0) +
  geom_jitter(alpha = 0.5,
              color = "tomato",
              width = 0.2,
              height = 0.2)

#Challenge
interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type, y = rooms)) +
  geom_violin(alpha = 0) +
  geom_jitter(alpha = 0.5, color = "tomato")

#Challenge Continued
interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type, y = liv_count)) +
  geom_boxplot(alpha = 0) +
  geom_jitter(alpha = 0.5, width = 0.2, height = 0.2)

#Challenge Continued
interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type, y = liv_count)) +
  geom_boxplot(alpha = 0) +
  geom_jitter(aes(color = memb_assoc), alpha = 0.5, width = 0.2, height = 0.2)

#Bar Plots

interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type)) +
  geom_bar()

interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type)) +
  geom_bar(aes(fill = village))

interviews_plotting %>%
  ggplot(aes(x = respondent_wall_type)) +
  geom_bar(aes(fill = village), position = "dodge")

percent_wall_type <- interviews_plotting %>%
  filter(respondent_wall_type != "cement") %>%
  count(village, respondent_wall_type) %>%
  group_by(village) %>%
  mutate(percent = (n / sum(n)) * 100) %>%
  ungroup()

percent_wall_type %>%
  ggplot(aes(x = village, y = percent, fill = respondent_wall_type)) +
  geom_bar(stat = "identity", position = "dodge")

#Challenge
percent_memb_assoc <- interviews_plotting %>%
  filter(!is.na(memb_assoc)) %>%
  count(village, memb_assoc) %>%
  group_by(village) %>%
  mutate(percent = (n / sum(n)) * 100) %>%
  ungroup()

percent_memb_assoc %>%
  ggplot(aes(x = village, y = percent, fill = memb_assoc)) +
  geom_bar(stat = "identity", position = "dodge")

#Adding Labels and Titles
#notes
percent_wall_type %>%
  ggplot(aes(x = village, y = percent, fill = respondent_wall_type)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title = "Proportion of wall type by village",
       fill = "Type of Wall in Home",
       x = "Village",
       y = "Percent")

#Faceting

percent_wall_type %>%
  ggplot(aes(x = respondent_wall_type, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title="Proportion of wall type by village",
       x="Wall Type",
       y="Percent") +
  facet_wrap(~ village)

percent_wall_type %>%
  ggplot(aes(x = respondent_wall_type, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  labs(title="Proportion of wall type by village",
       x="Wall Type",
       y="Percent") +
  facet_wrap(~ village) +
  theme_bw() +
  theme(panel.grid = element_blank())

percent_items <- interviews_plotting %>%
  group_by(village) %>%
  summarize(across(bicycle:no_listed_items, ~ sum(.x) / n() * 100)) %>%
  pivot_longer(bicycle:no_listed_items, names_to = "items", values_to = "percent")


percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  theme_bw() +
  theme(panel.grid = element_blank())

#ggplot2 themes

#Customization

percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  labs(title = "Percent of respondents in each village who owned each item",
       x = "Village",
       y = "Percent of Respondents") +
  theme_bw()

percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  labs(title = "Percent of respondents in each village who owned each item",
       x = "Village",
       y = "Percent of Respondents") +
  theme_bw() +
  theme(text = element_text(size = 16))

percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  labs(title = "Percent of respondents in each village \n who owned each item",
       x = "Village",
       y = "Percent of Respondents") +
  theme_bw() +
  theme(axis.text.x = element_text(colour = "grey20", size = 12, angle = 45,
                                   hjust = 0.5, vjust = 0.5),
        axis.text.y = element_text(colour = "grey20", size = 12),
        text = element_text(size = 16))

grey_theme <- theme(axis.text.x = element_text(colour = "grey20", size = 12,
                                               angle = 45, hjust = 0.5,
                                               vjust = 0.5),
                    axis.text.y = element_text(colour = "grey20", size = 12),
                    text = element_text(size = 16),
                    plot.title = element_text(hjust = 0.5))


percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  labs(title = "Percent of respondents in each village \n who owned each item",
       x = "Village",
       y = "Percent of Respondents") +
  grey_theme

#Discussion

my_plot <- percent_items %>%
  ggplot(aes(x = village, y = percent)) +
  geom_bar(stat = "identity", position = "dodge") +
  facet_wrap(~ items) +
  labs(title = "Percent of respondents in each village \n who owned each item",
       x = "Village",
       y = "Percent of Respondents") +
  theme_bw() +
  theme(axis.text.x = element_text(color = "grey20", size = 12, angle = 45,
                                   hjust = 0.5, vjust = 0.5),
        axis.text.y = element_text(color = "grey20", size = 12),
        text = element_text(size = 16),
        plot.title = element_text(hjust = 0.5))

ggsave("fig_output/name_of_file.png", my_plot, width = 15, height = 10)

#look at the optional lessons later they look interesting. 







