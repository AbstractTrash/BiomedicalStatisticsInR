

getwd() # get current directory
setwd("C:/Users/calln/Desktop/Brandeis") # change to where to make a library
dir.create("RLibrary") # create a folder for the library
dir() # confirm folder
setwd("C:/Users/calln/Desktop/Brandeis/RLibrary") # enter folder made

oldPath<-.libPaths()
newPath <- oldPath[1]
.libPaths(newPath)
.libPaths()
install.packages("usethis")
library(usethis)

edit_r_environ()


