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

x<-1
for( i in 1:3 ) print(x+i)

c(1,5,7,2,19,179)

c(1:5,19,3:8)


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
# NA not avaliable a missing value or failed data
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


getwd()
dir()  # or list.files()
setwd("C:/Users/calln/Desktop/Brandeis")
# dir.create()
# source() can be used to open a file

# you can bind function arguments to parameter names so
# that arguments can be passed in any order

#   Variable scoping
# variables defined in a function are local to that function
# local variables will hide global variables of the same name
#
# Inside the Function you can see global variables but any modifications made 
# within the function are not saved on function exit
# use << to save a variable in a function to the global environment

T || never.defined.function() # Lazy Evaluation since you are using or
# and the first value is true the answer will always be true the rest of the
# data is not even read because it is a logical operator
T | never.defined.function() # Can you explain why this does not work?
# a single '|' is a element by element logical operator 
c(T,T,F) & c(T,F,F)
c(T,T,F) && c(T,F,F)



