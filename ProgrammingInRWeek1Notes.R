#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
#Week 1  
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

help()
help(help)

#in the Documentation after a short description comes the usage section containing 
#the different parameters the help function can have set and their default values
#the arguments section describes in more detail each parameter to set

help(mean)
?mean

#Some common keyboard shortcuts for RStudio
#Ctrl + 1 moves cursor from console to text editor
#Ctrl + 2 moves cursor from text editor to console
#Ctrl + enter Executes the line of code the cursor is on

#Don't save when RStudio asks as you close - your script holds your data not the
#Environment

# The initial number in [] of the output is the

#     1.1     Basic and Advanced Arrhythmic


2+2
72*84
(132+498+274)/23
sqrt(18.5)
sin(72)
sin(72*pi/180)

# Variables
x <- 2
y <-3
x
x+y
x*3
x<-4
x*3

# z
# Error: object 'z' not found
z <- (x+y)*2
z

# Variables can not be declared in advance
# Variables do not have Types but the value itself does

a <- 3
b <- 'hi'

# a*b
# Error in a * b : non-numeric argument to binary operator
# it can be reassigned to any type

b <- 2
a*b

# Variable names can include letters digits and periods for example
# my.var is a variable name not the attribute "var" stored in "my"
# Variable names are CASE SENSITIVE



#     1.2     Sequences and loops

1:10
z <- seq(1,1.4,by = 0.1); z 
x<-1
for( i in 1:3 ) print(x+i)

c(1,5,7,2,19,179)
c(1:5,19,3:8)

x<-c(1,2,6); y<-c(4.2,6.3)
c(x,y)

#     1.3     Plotting


# in its most basic form plot(x,y) where x and y are series of numbers 
# with elements 1 and 1 paired and 2 and 2 paired and so on

x <- c(3,5,7)
y <- c(5,2,5)
plot(x,y)

#a more complex plotting function 
plot(1:100/pi,sin(1:100/pi),type="b",col=c("red","green","blue"),
     pch=1:5, xlab="x [rad]", ylab="sin(x)")

#Breakdown
# plot( 1:100/pi, ......) this is our X value lets run a smaller version to see
1:10/pi
# just 1 to 10 divided by pi which is a constant defined by R - so our X value is
# 100 equidistant points along the X axis

# plot(... sin(1:100/pi), ...) this is our Y value.
# inside the () is the same as the X but we are then taking the sin of that number
# basically we are plotting a sin function!

# plot(...type="b",...) describes what type of plot we are looking for
# "p" = points, "l" = lines, "b" = both lines and points, 
# "c" = empty points and lines, "o" = over plotted points and lines
# "h" = histogram, "n" = no points or lines
plot(x,y, type ='p')
plot(x,y, type ='l')
plot(x,y, type ='b')
plot(x,y, type ='c') #very similar to l but the lines do not quite reach the (x,y)
plot(x,y, type ='o')
plot(x,y, type ='h')
plot(x,y, type ='n')

# plot(...col=c("red","green","blue"),...) this determines the colors of points
# there the colors R G and B will loop for all points (x1,y1)=red, (x2,y2)=green
# (x3,y3)=blue and (x4,y4)=red again
# lines will always be the first color specified here

x <- c(3,5,7)
y <- c(5,2,5)
plot(x,y, type ="b", col = "blue")
plot(x,y, type ="b", col = c("green","red"))

# plot(...pch=1:5,...) the pch value controls the shape of data points with values
# from 0 to 25 
# common pch 15-25 (solid shapes and fillable shapes)
# use the arrow keys in the plots page to see all of the plots from this loop
for (i in 15:25) plot(x,y, type ="b", col = "blue", pch = i)

# Mode can be used to see what type an object is
mode(1)
x<-5.5
mode(x)
mode("abc") #R uses character for a single char or string
x<-"text"
mode(x)
mode(TRUE)
mode(T)
mode(FALSE)
mode(F)
mode(7+5i)
mode(plot)

#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 1.8 R Special Values
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

3^1000
# numbers too large to defined are output as Inf (infinite)
-3^1000
1/0

# NaN is found when the result does not make sense
Inf - Inf
0/0

# NULL means no value
# NA not available a missing value or failed data
NA==1
1+NA
max(c(NA,4,7))
max(c(NA, 4, 7), na.rm=T)
NA | TRUE
NA & TRUE
sort(c(5,3,NA,7))
sort(c(5,3,NA,7),na.last=T)

# NA == NA
is.na(NA)
is.null(NULL)
is.nan(NaN)
is.infinite(Inf)
length(y); length(1); length(NA); length(NULL)

#     2.1     Execution Flow Control

x <-c(3,5)
if ( any(x > 4) ) "apples" else "oranges" # curly braces optional

if ( any(x > 4) ) {                       # multi-line form – must use braces x <x+3 print(x)
} else {
  x <- x*2
  print(x)
}

x <-c(1,2,3)
if ( any(x > 4) ) {                       # multi-line form – must use braces x <x+3 print(x)
} else {
  x <- x*2
  print(x)
}

# If an incomplete command is entered the
# Entry panel will have + instead of >

if(c(T,F)) { } 
# ERROR message:
# In if (c(T, F)) { :
# the condition has length > 1
# instead use and && and or || operators for multiple
if(T&&T) { } 

# To do an If else comparison for multiple values you
# can use the ifelse() function
x<-c(3,5,1,7)
ifelse(x>4,"apples","oranges")

for ( i in 1:3 ) print(paste("iteration",i))
i # stays defined after loop

i <- 1; while(i < 4) { print(i); i <- i+1 }


# 2.2       Functions
my.max <-function ( x, na.rm = F ) { 
  x.max <- 0
  for ( xx in x ) {
    if ( is.na(xx) ) { 
      if ( na.rm ) { 
        next  #Skips argument and continues if NA
      } else { 
        return(NA) # NA will always be largest no need to continue
      }
    }
    if(xx > x.max) {
      x.max <- xx
    }
  }
  x.max # return value = value of the last command
}

my.max(c(45,1,508,12,496,14))
my.max(c(45,1,508,NA,12,496,14))
my.max(c(45,1,508,NA,12,496,14), na.rm = TRUE)

w <- rnorm(5); w # creates a random sample of a specified size
# from a normal distribution

# you can bind function arguments to parameter names so
# that arguments can be passed in any order

#   Variable scoping
# variables defined in a function are local to that function
# local variables will hide global variables of the same name
#
# Inside the Function you can see global variables but any modifications made 
# within the function are not saved on function exit
# use << to save a variable in a function to the global environment


T | never.defined.function() # Can you explain why this does not work?
# a single '|' is a element by element logical operator 
c(T,T,F) & c(T,F,F)
c(T,T,F) && c(T,F,F)
T || never.defined.function() # Lazy Evaluation since you are using or
# and the first value is true the answer will always be true the rest of the
# data is not even read because it is a logical operator

f <- function(x,y=some.function(),z=some.var) { 
  if ( x == 0 ) print("DONE") 
  if ( x == 1 ) print(y) 
  if ( x == 2 ) print(z) }
f(0) # Lazy Evaluation in a function
# f(1)
# Error in some.function() : could not find function "some.function"
# Called from: print(y)
# f(2) 
# Browse[1]>       awaits an input for some.var
some.var <- 3; f(2)

# R is built for vectorized operations and can handle them much faster than looping
# system.time() can be used to see how long a command took to execute
x <- numeric(10000000) # create vector with 10 million elements 
system.time(x[] <- 1) # vector assignment, 1 to each element user system elapsed
system.time(for(i in 1:length(x)) x[i] <- 1)


m <-data.frame(A=c(1,2,3), B=c(4,5,6), C=c(7,8,9), D=c(10,11,12)); m
# MARGIN=1 Rows  MARGIN=2 Columns 
apply(m,MARGIN=1,max) # finding the max of each row
apply(m,MARGIN=2,function(x) { sum(x^2) } ) 
#apply allows us to access and alter arrays and matrices easier and faster than loops

# Vector Accessing
clrs <- c("red","blue","gray","pink","cyan"); clrs
clrs[1]
j<-1; clrs[j] # inside brackets can be complex or functions
clrs[1:3]
k<-c(1,3,5); clrs[k]
k<-c(1,3,1); clrs[k]
clrs[c(-1,-4)] #negative indexes are excluded

z <- integer(0); length(z) # creates an empty vector of integers
clrs[z] # passing in an empty vector selects empty subset
clrs[6] # out of bounds
clrs[c(2,6,3)] ; clrs[c(2,NA,3)]

# vector elements can be named and accessed by that name
y <- 2:6; y
names(y) <- clrs; y   
y[c("blue","pink","green")]


clrs <- c("red","blue","gray","pink","cyan"); clrs
clrs[c(T,F,F,T,F)]   # selects elements at ‘TRUE’ positions
clrs[c(T,F,F,T,F,T)] # last T out of bounds: returns NA
clrs[c(T,F,F,T,F,F)]
clrs[c(T,F,F,T,NA)]  # NA is logical
clrs[c(T,F)] # if indexing vector is short, it is recycled!

x <- c(12,-3,7,-5,6)
x[x>0] # selects only positive elements from x!
clrs[[2]] # for vectors, it’s the same as clrs[2]
# clrs[[c(2,3)]] # cannot use multiple indexes at once with [[ ]] ! 
# Error in clrs[[c(2, 3)]] : incorrect number of subscripts

clrs[c(1,3)] <- c("scarlet", "black"); clrs # elements are assigned element by element
# the order of indices should be the same order of new values 
x<-c(3:8,NA); x
x > 5 # checks each element of x
x[x>5] <- -1; x # NOTE: recycling of right hand side occurred here

x<-c(3:8,NA); x
x+1:7
x+1:4
#Warning message:
#In x + 1:4 :
#  longer object length is not a multiple of shorter object length
exp(x)

xx <- c(-2:2,NA); xx 
xx > 0  # element by element return bool
any(xx > 0)  # if any is true return true
all(xx > 0)  # if all elements are true return true
any(xx > 2)  # is at least one number greater than 2
sum(xx > 0) # the sum of numbers above 0 but since NA present we dont know for sure
sum(xx > 0, na.rm=TRUE) # number of positive elementss in xx, ignoring NA
is.element(0,xx)        # is 0 present among elements of xx?
is.element(c(2,10),xx)  # are 2 and 10 present among elements of xx?
match(c(0,-2,10),xx)    # at what positions do 0, -2, 10 occur in xx?

yy <- c(3,-3,5,-5,4,4)     # create a vector
sort(yy)                   # sort vector
order(yy)                  # find sorting order for the argument
yy[order(yy)]              # sorting=reshuffling a vector into its sorting order
rev(yy[order(yy)])         # revert the order of the argument
yy[order(yy,decreasing=T)] # reshuffle using decreasing sorting order
sort(yy,decreasing=T)      # same thing, but shorter: just decreasing sort
(xx > -1) & (xx < 2)       # Important! &, not &&! xx from previous snippet
xx[(xx > -1) & (xx < 2) ]

# 3.5     Matrices
# Can only hold data of one type

m <- matrix(1:12, nrow=4, byrow = T); m 
y <- -1:2
m.new <- m + y; m.new
mode(m)
class(m)

#accessing 

m.new[,2]    # all rows; column 2
m.new[c(1,3),]   # rows 1,3; all columns
m.new
m.new[-c(1,3),]  # discard rows 1,3; select all columns
m.new[-c(2,4),-c(2,4)] 
t(m)
dim(m) 
length(m)
rownames(m) # no row names currently assigned
rownames(m) <- c('a','b','c','d') # assign names to rows of a matrix
colnames(m) <- c('x','y','w')     # assign names to columns
rownames(m)
m


# 3.6     Lists
# can have an arbitrary number of elements of any R object
a <- list()
a[[1]] <- "first el"
a[[2]] <- 2
a[[5]] <- 1:3
a

b <- list(name="some name",
          num.id=1234,
          some.array=c(5,6,7),
          a.mat=matrix(1:2,nrow=2,ncol=3),
          another.list=list(a="a",b=1))
b
b[2]       # returns a "slice" from the original list, a sub-list of a single value
class(b[2]) 
b[[2]] 
class(b[[2]]) 
b$num.id
b$numid # no value in the list called numid
b[["num.id"]] 
z <-"num.id"; b[[z]]

# Data Frames

m1 <- cbind(age=c(23,43,32),sex=c("M","F","M")) ; m1
class(m1)
mode(m1)

m2 <- data.frame(age=c(23,43,32),sex=I(c("M","F","M"))) ; m2 
class(m2)
mode(m2)
m2$age       # we can use list operator ‘$’ to access dataframe columns
mode(m2$age)
mode(m2$sex)
m2[1:2,]             # matrix-like access: extract 1st and 2nd rows, all columns
class(m2[1:2,])
m2[,1]; mode(m2[,1]) # select single column using matrix-like access
m2[1,3] <- T         # assign a value into a new column
m2
dim(m2) # rows and cols
length(m2)
attach(m2); age # Promotes each column into accessible variable of same name
age

# 3.8       Factors
# store values as well as being aware of the full set of allowed values
# internally represented as numbers (think enums?)
# Factors can be ordered

s <-c("M","F","M") 
f <-as.factor(s); f # Uses all unique values in s as levels (will miss anything not present)
as.numeric(s)
# Warning message:
# NAs introduced by coercion 
as.numeric(f)
levels(f)
as.character(f)
f[3]<-"Z"; f
# Warning message:
# In `[<-.factor`(`*tmp*`, 3, value = "Z") :
#   invalid factor level, NA generated

#The ‘AsIs’ I() operator protects a vector of character values from
# automatic conversion into a factor.


#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
# 4   Packages and Datasets 
#~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

if (!require("BiocManager", quietly = TRUE))
     install.packages("BiocManager")
# Alternatively, one can use the source command:
# source("http://www.bioconductor.org/biocLite.R")
BiocManager::install("limma")

library() # shows list of available libraries
library(limma) # import library into current session
HelloToLS <- "hello"
ls() # makes a list of active object names in this session
rm(HelloToLS) # used to delete objects from the session
ls() 

if (!require("BiocManager", quietly = TRUE))
  install.packages("BiocManager")
BiocManager::install("ALL") # this downloads other required packages that ALL
# Depends on as well and automatically resolves it
# once run one time ALL is on the computer and can be immediately loaded into R

library(ALL) 
data(ALL) #Acute Lympoblastic Leukemia

dim(pData(ALL))      # 128 samples (patients), 21 characteristics for each
colnames(pData(ALL)) # what data are available for each patient?
dim(exprs(ALL))      # expression of 12625 genes (rows) measured in 128 patients (columns)
pData(ALL)[1:3,1:5]  # let’s take a peek at small part of pData table
exprs(ALL)[1:5,1:3]  # expression data; rows=genes, columns=patients
# when loading data always good to take a look to ensure it was transferred correctly

class(ALL) # all is an object of class ExpressionSet
class(pData(ALL)) # pData returns data frame with clinical info
class(pData(ALL)[,1]) # 1st column of clinical info is a char vector
class(pData(ALL)[,"age"]) # column named “age” is a numeric vector
class(pData(ALL)$sex) # data frames (and lists) allow access with ‘$’
unlist(lapply(pData(ALL)[,1:12],class)) # apply class to each element
table(pData(ALL)[,"sex"])
varMetadata(ALL) # show list of all variables

# Loading and Saving data

getwd()
setwd("C:/Users/calln/Desktop/Brandeis/RBIF_111") 

?write.table
?read.table

write.table(pData(ALL)[1:5,1:5], "ALLtmp.txt", quote=F, sep="\t", col.names=T, row.names=F)
all.tmp <- read.table("ALLtmp.txt",sep="\t", header=T)
all.tmp

colnames(pData(ALL))[1:5]              # column names in the original data
colnames(all.tmp)                      # column names in the table we read back: ok
unlist(lapply(pData(ALL)[1:5], class)) # column data types, original
sapply(all.tmp,class)                  # column data types, read back
# Note the changes in type of cod, sex, and BT
# you can define column classes in read.table with the colClasses Argument
all.tmp$diagnosis <as.character(all.tmp$diagnosis)