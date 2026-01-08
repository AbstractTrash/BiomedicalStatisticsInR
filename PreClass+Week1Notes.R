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


#     1.1     Basic and Advanced Arrhythmic


2+2
72*84
(132+498+274)/23
sqrt(18.5)
sin(72)
sin(72*pi/180)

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



